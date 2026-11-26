% Generated Code Do Not Modify
% package org.allbinary.animation
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor

-module('FillAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, pixelBuffer, undefined),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    ok.


new(PixelBuffer, Width, Height, AnimationBehavior) when (is_tuple(PixelBuffer) orelse PixelBuffer =:= undefined), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PixelBuffer, Width, Height, AnimationBehavior),
    This.

'$init'(This, PixelBuffer, Width, Height, AnimationBehavior) when (is_tuple(PixelBuffer) orelse PixelBuffer =:= undefined), is_integer(Width), is_integer(Height) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, width}, 100),
        erlang:put({This, height}, 100),
        erlang:put({This, pixelBuffer}, PixelBuffer).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N65945', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):intValue(Target_N66010) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N65945', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N65945', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66195', changed}, false),
        case (((erlang:get({This, '$class'})):getChangeBasicColor(This) =:= undefined) orelse ((fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):intValue(Target_N66260) end)((erlang:get({This, '$class'})):getChangeBasicColor(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N66195', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':changeBasicColor(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66195', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end.

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N66449', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N66449', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':setAlpha(This, Alpha),
        case erlang:get({local, ?MODULE, 'N66449', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'IndexedAnimation':setAlpha(This, Argument1).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        ok;
setScale(This, Argument1, Argument2) ->
    'IndexedAnimation':setScale(This, Argument1, Argument2).

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        ok;
setMaxScale(This, Argument1, Argument2) ->
    'IndexedAnimation':setMaxScale(This, Argument1, Argument2).

updateModifiers(This) ->
        ok.

paint(This, G) ->
        (erlang:get({G, '$class'})):drawRGB(G, erlang:get({This, pixelBuffer}), 0, erlang:get({This, width}), 0, 0, erlang:get({This, width}), erlang:get({This, height}), true).

