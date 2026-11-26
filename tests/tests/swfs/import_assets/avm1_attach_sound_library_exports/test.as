// lib.swf exports:  [link], librarySprite, librarySound
// test.swf exports: importerSound
// test.swf imports "[link]" from lib.swf.
// Unlike attachMovie, attachSound doesn't see the exports of the import tree.

function canAttachSound(target, name) {
    var sound = new Sound(target);
    sound.attachSound(name);
    return sound.duration != undefined;
}

var fromLibrary = _root.attachMovie("librarySprite", "fromLibrary", 1);
trace("fromLibrary: " + (fromLibrary != undefined));
trace("");

trace("// From the root of the importer");
trace("attachSound(\"importerSound\"): " + canAttachSound(_root, "importerSound"));
trace("attachSound(\"librarySound\"): " + canAttachSound(_root, "librarySound"));
trace("");

trace("// From a symbol attached from lib.swf");
trace("attachSound(\"importerSound\"): " + canAttachSound(fromLibrary, "importerSound"));
trace("attachSound(\"librarySound\"): " + canAttachSound(fromLibrary, "librarySound"));

fscommand("quit");
