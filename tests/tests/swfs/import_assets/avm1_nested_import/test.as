// test.swf imports "outerSymbol" (2 frames) from lib_outer.swf.
// lib_outer.swf imports "innerSymbol" from lib_inner.swf, then exports "outerSymbol".

var outer = _root.attachMovie("outerSymbol", "outer", 1);
trace("attachMovie(\"outerSymbol\"): " + (outer == undefined ? "undefined" : outer._totalframes + " frames"));

fscommand("quit");
