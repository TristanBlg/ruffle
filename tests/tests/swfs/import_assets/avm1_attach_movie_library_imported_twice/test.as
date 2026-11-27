// lib.swf exports: [link] (1 frame), imported (2), notImported (3)
// test.swf imports "[link]" and "imported" from lib.swf, with one
// ImportAssets tag each.

var names = ["[link]", "imported", "notImported"];

function describe(clip) {
    if (clip == undefined) {
        return "undefined";
    }
    return clip._totalframes + " frames";
}

for (var i = 0; i < names.length; i++) {
    var clip = _root.attachMovie(names[i], "clip" + i, i);
    trace("attachMovie(\"" + names[i] + "\"): " + describe(clip));
}

fscommand("quit");
