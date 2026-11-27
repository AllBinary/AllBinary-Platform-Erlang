% Generated Code Do Not Modify
% package org.allbinary.graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.DisposalUtil
% import org.allbinary.platform.graphics.PlatformBitmapBase
% import org.microemu.device.swt.SwtImmutableImage
% import org.microemu.device.swt.SwtMutableImage

-module('OpenGLBitmap').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlatformBitmapBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlatformBitmapBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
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
        erlang:put({This, image}, Bitmap).

getImage(This) ->
        erlang:get({This, image}).

getDepth(This) ->
        try
        case (fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):isMutable(Target_N65907) end)(erlang:get({This, image})) of
            true ->
            MutableImage = erlang:get({This, image}),
            throw({'$return', (erlang:get({MutableImage, '$class'})):getDepth(MutableImage)});
            false ->
            ImmutableImage = erlang:get({This, image}),
            throw({'$return', (erlang:get({ImmutableImage, '$class'})):getDepth(ImmutableImage)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPixels(This, Pixels, Offset, Stride, X, Y, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Offset), is_integer(Stride), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        case (fun(Target_N66124) -> (erlang:get({Target_N66124, '$class'})):isMutable(Target_N66124) end)(erlang:get({This, image})) of
            true ->
            MutableImage = erlang:get({This, image}),
            (erlang:get({MutableImage, '$class'})):getRGB(MutableImage, Pixels, Offset, Stride, X, Y, Width, Height);
            false ->
            ImmutableImage = erlang:get({This, image}),
            (erlang:get({ImmutableImage, '$class'})):getRGB(ImmutableImage, Pixels, Offset, Stride, X, Y, Width, Height)
        end;
getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':getPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

setPixels(This, Pixels, Offset, Stride, X, Y, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Offset), is_integer(Stride), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):setRGB2(Target_N66557, Pixels, Offset, Height, X, Y, Width, Height) end)(erlang:get({This, image}));
setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'PlatformBitmapBase':setPixels(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

getWidth(This) ->
        (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):getWidth(Target_N66763) end)(erlang:get({This, image})).

getHeight(This) ->
        (fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):getHeight(Target_N66823) end)(erlang:get({This, image})).

recycle(This) ->
        (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):disposeImage(Target_N66883, erlang:get({This, image})) end)('DisposalUtil':getInstance()).

