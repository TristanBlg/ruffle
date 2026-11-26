// lib_a.swf exports:  [link_a] (1 frame), onlyA (2), shared (3), own (4), Mixed_Case (5)
// lib_b.swf exports:  [link_b] (1 frame), shared (6), onlyB (7), importerAndB (9)
// test.swf exports:   own (8), importerOnly (10), importerAndB (11)
// test.swf imports "[link_a]" from lib_a.swf and "shared" from lib_b.swf.

var names = ["[link_a]", "onlyA", "Mixed_Case", "mixed_case", "shared", "own", "[link_b]", "onlyB", "importerOnly", "importerAndB", "missing"];

function describe(clip) {
    if (clip == undefined) {
        return "undefined";
    }
    return clip._totalframes + " frames";
}

function attach(target, name) {
    var depth = target.getNextHighestDepth();
    return target.attachMovie(name, "clip" + depth, depth);
}

function attachAll(label, target) {
    for (var i = 0; i < names.length; i++) {
        trace(label + ".attachMovie(\"" + names[i] + "\"): " + describe(attach(target, names[i])));
    }
}

trace("// From the root of the importer");
attachAll("_root", _root);
trace("");

trace("// From a clip created by the importer");
var child = _root.createEmptyMovieClip("child", _root.getNextHighestDepth());
attachAll("child", child);
trace("");

trace("// From a symbol attached from lib_a.swf");
var fromLibrary = attach(_root, "onlyA");
attachAll("fromLibrary", fromLibrary);
trace("");

trace("// From a symbol attached from lib_b.swf");
var fromLibraryB = attach(_root, "onlyB");
attachAll("fromLibraryB", fromLibraryB);
trace("");

trace("// Object.registerClass on a symbol only exported by a library");
function Registered() {
}
Object.registerClass("onlyA", Registered);
trace("instanceof Registered: " + (attach(_root, "onlyA") instanceof Registered));
Object.registerClass("onlyA", null);

fscommand("quit");
