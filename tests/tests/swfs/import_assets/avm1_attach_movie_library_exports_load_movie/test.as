// lib.swf exports:   [link] (1 frame), onlyLibrary (2)
// child.swf exports: onlyChild (3)
// test.swf exports:  onlyLoader (4)
// test.swf loads child.swf, which imports "[link]" from lib.swf.

var names = ["onlyLibrary", "onlyChild", "onlyLoader"];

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

var holder = _root.createEmptyMovieClip("holder", 1);
holder.loadMovie("child.swf");

_root.onEnterFrame = function() {
    if (!_root.isChildLoaded) {
        return;
    }
    delete _root.onEnterFrame;

    trace("// From the root of the loader");
    attachAll("_root", _root);
    trace("");

    trace("// From the root of the loaded movie");
    attachAll("holder", holder);
    trace("");

    trace("// From a symbol attached from lib.swf by the loaded movie");
    attachAll("fromLibrary", attach(holder, "onlyLibrary"));

    fscommand("quit");
};
