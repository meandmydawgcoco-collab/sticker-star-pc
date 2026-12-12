package io.github.stickerstarpc;

import android.content.res.AssetFileDescriptor;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import android.provider.DocumentsContract.Root;
import android.provider.DocumentsProvider;
import android.webkit.MimeTypeMap;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

/**
 * Shows the app's folder (saves, backups, mods, zakuro.log) in the phone's Files app, under "Play Sticker Star", since
 * Android keeps other apps out of it. Only the system's file picker can reach it, for what the player opens there.
 */
public class FilesProvider extends DocumentsProvider {
    private static final String TOP = "zakuro";
    private static final String[] ROOT = {Root.COLUMN_ROOT_ID, Root.COLUMN_FLAGS, Root.COLUMN_ICON, Root.COLUMN_TITLE, Root.COLUMN_DOCUMENT_ID, Root.COLUMN_MIME_TYPES};
    private static final String[] DOCUMENT = {Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE, Document.COLUMN_FLAGS, Document.COLUMN_SIZE, Document.COLUMN_LAST_MODIFIED};

    @Override
    public boolean onCreate() {
        return true;
    }

    private File shared() throws FileNotFoundException {
        File files = getContext().getExternalFilesDir(null);
        if (files == null) {
            files = getContext().getFilesDir();
        }
        return files;
    }

    /** the file a document's id stands for, its path from the app's folder, never one outside of Zakuro's */
    private File file(String id) throws FileNotFoundException {
        try {
            File top = new File(shared(), TOP).getCanonicalFile();
            File file = new File(shared(), id).getCanonicalFile();
            if (!file.equals(top) && !file.getPath().startsWith(top.getPath() + "/")) {
                throw new FileNotFoundException(id);
            }
            return file;
        } catch (FileNotFoundException error) {
            throw error;
        } catch (IOException error) {
            throw new FileNotFoundException(id);
        }
    }

    private String id(File file) throws FileNotFoundException {
        try {
            return file.getCanonicalPath().substring(shared().getCanonicalPath().length() + 1);
        } catch (IOException error) {
            throw new FileNotFoundException(file.getName());
        }
    }

    @Override
    public Cursor queryRoots(String[] projection) {
        MatrixCursor cursor = new MatrixCursor(projection != null ? projection : ROOT);
        cursor.newRow().add(Root.COLUMN_ROOT_ID, TOP).add(Root.COLUMN_DOCUMENT_ID, TOP).add(Root.COLUMN_TITLE, "Play Sticker Star")
                .add(Root.COLUMN_ICON, R.mipmap.icon).add(Root.COLUMN_MIME_TYPES, "*/*")
                .add(Root.COLUMN_FLAGS, Root.FLAG_SUPPORTS_CREATE | Root.FLAG_LOCAL_ONLY | Root.FLAG_SUPPORTS_IS_CHILD);
        return cursor;
    }

    private void add(MatrixCursor cursor, File file) throws FileNotFoundException {
        boolean folder = file.isDirectory();
        int flags = folder ? Document.FLAG_DIR_SUPPORTS_CREATE : Document.FLAG_SUPPORTS_WRITE;
        if (!id(file).equals(TOP)) {
            flags |= Document.FLAG_SUPPORTS_DELETE;
        }
        cursor.newRow().add(Document.COLUMN_DOCUMENT_ID, id(file)).add(Document.COLUMN_DISPLAY_NAME, file.getName())
                .add(Document.COLUMN_MIME_TYPE, type(file)).add(Document.COLUMN_FLAGS, flags)
                .add(Document.COLUMN_SIZE, folder ? null : file.length()).add(Document.COLUMN_LAST_MODIFIED, file.lastModified());
    }

    private static String type(File file) {
        if (file.isDirectory()) {
            return Document.MIME_TYPE_DIR;
        }
        String name = file.getName();
        if (name.endsWith(".log")) {
            return "text/plain";
        }
        String type = MimeTypeMap.getSingleton().getMimeTypeFromExtension(name.substring(name.lastIndexOf('.') + 1).toLowerCase(java.util.Locale.ROOT));
        return type != null ? type : "application/octet-stream";
    }

    @Override
    public Cursor queryDocument(String id, String[] projection) throws FileNotFoundException {
        MatrixCursor cursor = new MatrixCursor(projection != null ? projection : DOCUMENT);
        add(cursor, file(id));
        return cursor;
    }

    @Override
    public Cursor queryChildDocuments(String parent, String[] projection, String order) throws FileNotFoundException {
        MatrixCursor cursor = new MatrixCursor(projection != null ? projection : DOCUMENT);
        File[] children = file(parent).listFiles();
        if (children != null) {
            for (File child : children) {
                add(cursor, child);
            }
        }
        cursor.setNotificationUri(getContext().getContentResolver(), DocumentsContract.buildChildDocumentsUri("io.github.stickerstarpc.files", parent));
        return cursor;
    }

    @Override
    public boolean isChildDocument(String parent, String id) {
        return id.equals(parent) || id.startsWith(parent + "/");
    }

    @Override
    public ParcelFileDescriptor openDocument(String id, String mode, CancellationSignal signal) throws FileNotFoundException {
        return ParcelFileDescriptor.open(file(id), ParcelFileDescriptor.parseMode(mode));
    }

    @Override
    public AssetFileDescriptor openDocumentThumbnail(String id, android.graphics.Point size, CancellationSignal signal) {
        return null;
    }

    @Override
    public String createDocument(String parent, String type, String name) throws FileNotFoundException {
        File made = file(parent + "/" + name.replace('/', '_'));
        try {
            if (!(Document.MIME_TYPE_DIR.equals(type) ? made.mkdirs() : made.createNewFile())) {
                throw new FileNotFoundException(name + " is there already");
            }
        } catch (IOException error) {
            throw new FileNotFoundException(error.getMessage());
        }
        changed(parent);
        return id(made);
    }

    @Override
    public void deleteDocument(String id) throws FileNotFoundException {
        if (id.equals(TOP) || !delete(file(id))) {
            throw new FileNotFoundException(id);
        }
        changed(id.substring(0, id.lastIndexOf('/')));
    }

    private static boolean delete(File file) {
        File[] children = file.listFiles();
        if (children != null) {
            for (File child : children) {
                delete(child);
            }
        }
        return file.delete();
    }

    private void changed(String parent) {
        getContext().getContentResolver().notifyChange(DocumentsContract.buildChildDocumentsUri("io.github.stickerstarpc.files", parent), null);
    }
}
