// lib_inner.swf exports: [link_inner] (1 frame), onlyInner (2), everywhere (3)
// lib_outer.swf exports: [link_outer] (1 frame), onlyOuter (4), everywhere (5), outerAndImporter (8)
// test.swf exports:      onlyImporter (6), everywhere (7), outerAndImporter (9)
// test.swf imports "[link_outer]" from lib_outer.swf,
// which imports "[link_inner]" from lib_inner.swf.

var names = ["onlyInner", "onlyOuter", "onlyImporter", "everywhere", "outerAndImporter"];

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

trace("// From a symbol attached from lib_outer.swf");
attachAll("fromOuter", attach(_root, "onlyOuter"));
trace("");

trace("// From a symbol attached from lib_inner.swf");
attachAll("fromInner", attach(_root, "onlyInner"));

fscommand("quit");
