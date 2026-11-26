% Generated Code Do Not Modify
% package org.allbinary.graphics
% import android.graphics.Bitmap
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
        (fun(Target_N65773) -> (erlang:get({Target_N65773, '$class'})):getPixels(Target_N65773, Pixels, Offset, Stride, X, Y, Width, Height) end)(erlang:get({This, bitmap}));
getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

setPixels(This, Pixels, Offset, Stride, X, Y, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Offset), is_integer(Stride), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (fun(Target_N65979) -> (erlang:get({Target_N65979, '$class'})):setPixels(Target_N65979, Pixels, Offset, Stride, X, Y, Width, Height) end)(erlang:get({This, bitmap}));
setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

getWidth(This) ->
        (fun(Target_N66185) -> (erlang:get({Target_N66185, '$class'})):getWidth(Target_N66185) end)(erlang:get({This, bitmap})).

getHeight(This) ->
        (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):getHeight(Target_N66245) end)(erlang:get({This, bitmap})).

recycle(This) ->
        (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):recycle(Target_N66305) end)(erlang:get({This, bitmap})).

