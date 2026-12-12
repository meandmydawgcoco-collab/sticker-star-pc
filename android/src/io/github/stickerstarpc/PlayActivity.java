package io.github.stickerstarpc;

import android.app.NativeActivity;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.provider.OpenableColumns;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/**
 * The app's one screen. Zakuro draws it and runs the game in its own thread (android_main in crates/zakuro-android);
 * this passes on what only an activity gets: fingers, controllers, the Back button and the files the player picks.
 */
public class PlayActivity extends NativeActivity {
    static {
        System.loadLibrary("zakuro_android");
    }

    /** a finger: 0 down, 1 moved, 2 up, 3 taken away */
    static native void touch(int phase, int id, float x, float y);

    /** a key or a controller's button, true when it's one Zakuro has a use for */
    static native boolean key(int code, boolean down);

    /** a controller's sticks, hat and triggers, up positive */
    static native void axes(float lx, float ly, float rx, float ry, float hatX, float hatY, float left, float right);

    /** how a picked file is doing: copied so far, or done with its path, or failed (fraction -1), error null when called off */
    static native void picked(int what, float fraction, String path, String error);

    private int picking;
    private String folder;
    private String name;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        // the window's input comes to the methods below instead of going straight to the native side
        getWindow().takeInputQueue(null);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        if (state != null) {
            picking = state.getInt("picking");
            folder = state.getString("folder");
            name = state.getString("name");
        }
        fullScreen();
    }

    @Override
    protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putInt("picking", picking);
        state.putString("folder", folder);
        state.putString("name", name);
    }

    @Override
    public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) {
            fullScreen();
        }
    }

    @Override
    protected void onDestroy() {
        // Zakuro's thread has one start in it, the next time the app opens it needs a fresh process
        android.os.Process.killProcess(android.os.Process.myPid());
        super.onDestroy();
    }

    @SuppressWarnings("deprecation")
    private void fullScreen() {
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController bars = getWindow().getInsetsController();
            if (bars != null) {
                bars.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                bars.hide(WindowInsets.Type.systemBars());
            }
        } else {
            getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                    | View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                    | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                    | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent event) {
        int index = event.getActionIndex();
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
            case MotionEvent.ACTION_POINTER_DOWN:
                touch(0, event.getPointerId(index), event.getX(index), event.getY(index));
                break;
            case MotionEvent.ACTION_MOVE:
                for (int i = 0; i < event.getPointerCount(); i++) {
                    touch(1, event.getPointerId(i), event.getX(i), event.getY(i));
                }
                break;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_POINTER_UP:
                touch(2, event.getPointerId(index), event.getX(index), event.getY(index));
                break;
            case MotionEvent.ACTION_CANCEL:
                for (int i = 0; i < event.getPointerCount(); i++) {
                    touch(3, event.getPointerId(i), event.getX(i), event.getY(i));
                }
                break;
            default:
                break;
        }
        return true;
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        int code = event.getKeyCode();
        // a controller's B sends Back as well when nothing took its own key, so that one only counts from the phone
        boolean pad = event.isFromSource(InputDevice.SOURCE_GAMEPAD) || event.isFromSource(InputDevice.SOURCE_JOYSTICK);
        if (code == KeyEvent.KEYCODE_BACK && pad) {
            return true;
        }
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        if (event.getAction() != KeyEvent.ACTION_MULTIPLE && (!down || event.getRepeatCount() == 0) && key(code, down)) {
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    @Override
    public boolean dispatchGenericMotionEvent(MotionEvent event) {
        if (event.isFromSource(InputDevice.SOURCE_JOYSTICK) && event.getAction() == MotionEvent.ACTION_MOVE) {
            axes(event.getAxisValue(MotionEvent.AXIS_X), -event.getAxisValue(MotionEvent.AXIS_Y),
                    event.getAxisValue(MotionEvent.AXIS_Z), -event.getAxisValue(MotionEvent.AXIS_RZ),
                    event.getAxisValue(MotionEvent.AXIS_HAT_X), -event.getAxisValue(MotionEvent.AXIS_HAT_Y),
                    Math.max(event.getAxisValue(MotionEvent.AXIS_LTRIGGER), event.getAxisValue(MotionEvent.AXIS_BRAKE)),
                    Math.max(event.getAxisValue(MotionEvent.AXIS_RTRIGGER), event.getAxisValue(MotionEvent.AXIS_GAS)));
            return true;
        }
        return super.dispatchGenericMotionEvent(event);
    }

    /** called from Zakuro's thread */
    public void buzz(int ms) {
        try {
            Vibrator vibrator = (Vibrator) getSystemService(Context.VIBRATOR_SERVICE);
            if (vibrator != null && vibrator.hasVibrator()) {
                vibrator.vibrate(VibrationEffect.createOneShot(Math.max(1, ms), VibrationEffect.DEFAULT_AMPLITUDE));
            }
        } catch (RuntimeException ignored) {
            // it's only a buzz
        }
    }

    /** opens the system's file picker, called from Zakuro's thread; the file goes in folder, as name or under its own when that's empty */
    public void pick(int what, String folder, String name) {
        runOnUiThread(() -> {
            picking = what;
            this.folder = folder;
            this.name = name;
            Intent open = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType(what >= 2 ? "image/*" : "*/*");
            try {
                startActivityForResult(open, 1);
            } catch (RuntimeException error) {
                picked(what, -1, null, "This phone has no file picker: " + error.getMessage());
            }
        });
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != 1 || folder == null) {
            return;
        }
        int what = picking;
        Uri file = result == RESULT_OK && data != null ? data.getData() : null;
        if (file == null) {
            picked(what, -1, null, null);
            return;
        }
        File to = new File(folder);
        String as = name;
        new Thread(() -> copy(what, file, to, as), "copying a picked file").start();
    }

    private void copy(int what, Uri file, File folder, String as) {
        String own = null;
        long size = -1;
        try (Cursor cursor = getContentResolver().query(file, new String[] {OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE}, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) {
                own = cursor.getString(0);
                size = cursor.isNull(1) ? -1 : cursor.getLong(1);
            }
        } catch (RuntimeException ignored) {
            // some apps' files can be read but not asked about
        }
        if (own == null) {
            own = "game.3ds";
        }
        // nothing of another app's name gets to pick a folder
        own = own.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "_");
        String lower = own.toLowerCase(java.util.Locale.ROOT);
        if (what == 0 && !lower.endsWith(".3ds") && !lower.endsWith(".cci") && !lower.endsWith(".cxi") && !lower.endsWith(".cia")) {
            picked(what, -1, null, "That isn't a game's file: it should end in .3ds, .cci, .cxi or .cia.");
            return;
        }
        File to = new File(folder, as == null || as.isEmpty() ? own : as);
        File partial = new File(folder, "copying.part");
        folder.mkdirs();
        if (size > 0 && folder.getUsableSpace() < size) {
            picked(what, -1, null, "There isn't enough free space on this phone to copy it.");
            return;
        }
        picked(what, 0, null, null);
        try (InputStream in = getContentResolver().openInputStream(file); FileOutputStream out = new FileOutputStream(partial)) {
            if (in == null) {
                throw new IOException("the file can't be opened");
            }
            byte[] buffer = new byte[1 << 20];
            long done = 0;
            int last = 0;
            for (int read = in.read(buffer); read >= 0; read = in.read(buffer)) {
                out.write(buffer, 0, read);
                done += read;
                int percent = size > 0 ? (int) (done * 100 / size) : 0;
                if (percent != last && percent < 100) {
                    last = percent;
                    picked(what, percent / 100f, null, null);
                }
            }
            out.getFD().sync();
        } catch (IOException | RuntimeException error) {
            partial.delete();
            picked(what, -1, null, "Copying it failed: " + error.getMessage());
            return;
        }
        to.delete();
        if (partial.renameTo(to)) {
            picked(what, 1, to.getPath(), null);
        } else {
            partial.delete();
            picked(what, -1, null, "Copying it failed: it can't be put in " + folder);
        }
    }
}
