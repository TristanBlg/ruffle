// lib.swf exports:  [link], librarySprite, libraryBitmap (8x4), sharedBitmap (8x4)
// test.swf exports: importerBitmap (16x4), sharedBitmap (16x4)
// test.swf imports "[link]" from lib.swf.
// Like attachMovie, BitmapData.loadBitmap sees the exports of the import tree.

function loadBitmapSize(name) {
    var bitmap = flash.display.BitmapData.loadBitmap(name);
    return bitmap == undefined ? "undefined" : bitmap.width + "x" + bitmap.height;
}

trace("loadBitmap(\"importerBitmap\"): " + loadBitmapSize("importerBitmap"));
trace("loadBitmap(\"libraryBitmap\"): " + loadBitmapSize("libraryBitmap"));
trace("loadBitmap(\"LIBRARYBITMAP\"): " + loadBitmapSize("LIBRARYBITMAP"));
trace("loadBitmap(\"sharedBitmap\"): " + loadBitmapSize("sharedBitmap"));
trace("loadBitmap(\"librarySprite\"): " + loadBitmapSize("librarySprite"));
trace("loadBitmap(\"missing\"): " + loadBitmapSize("missing"));

fscommand("quit");
