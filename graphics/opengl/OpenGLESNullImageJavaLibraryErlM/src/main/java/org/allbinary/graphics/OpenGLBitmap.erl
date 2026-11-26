% Generated Code Do Not Modify
% package org.allbinary.graphics
% import org.allbinary.platform.graphics.PlatformBitmapBase

-module('OpenGLBitmap').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlatformBitmapBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlatformBitmapBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, bitmap, undefined),
    ok.


new(Bitmap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Bitmap),
    This.

'$init'(This, Bitmap) ->
    'PlatformBitmapBase':'$init'(This),
    init_fields(This),
        erlang:put({This, bitmap}, Bitmap).

getPixels(This, Pixels, Offset, Stride, X, Y, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Offset), is_integer(Stride), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        ok;
getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

setPixels(This, Pixels, Offset, Stride, X, Y, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Offset), is_integer(Stride), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        ok;
setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

recycle(This) ->
        ok.

