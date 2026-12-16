%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.animation.vector
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.ColorCompositeInterface

-module('RectangleFilledAdjustedAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
-allbinary_super(['RectangleFilledAnimation']).
-allbinary_implements(['ColorCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RectangleFilledAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'offsetX_pRectangleFilledAdjustedAnimation', 0),
    allbinary_java:init_field(This, 'offsetY_pRectangleFilledAdjustedAnimation', 0),
    ok.


new(Width, Height, OffsetX, OffsetY, BasicColor) when is_integer(Width), is_integer(Height), is_integer(OffsetX), is_integer(OffsetY) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, OffsetX, OffsetY, BasicColor),
    This.

'$init'(This, Width, Height, OffsetX, OffsetY, BasicColor) when is_integer(Width), is_integer(Height), is_integer(OffsetX), is_integer(OffsetY) ->
        'RectangleFilledAnimation':'$init'(This, Width, Height, BasicColor),
        init_fields(This),
        erlang:put({This, 'offsetX_pRectangleFilledAdjustedAnimation'}, OffsetX),
        erlang:put({This, 'offsetY_pRectangleFilledAdjustedAnimation'}, OffsetY),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):setBasicColorP3(Target_N66028, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        'RectangleFilledAnimation':paintXY(This, Graphics, (X + erlang:get({This, 'offsetX_pRectangleFilledAdjustedAnimation'})), (Y + erlang:get({This, 'offsetY_pRectangleFilledAdjustedAnimation'})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RectangleFilledAnimation':paintXY(This, Argument1, Argument2, Argument3).

setOffsetX(This, OffsetX) when is_integer(OffsetX) ->
        erlang:put({This, 'offsetX_pRectangleFilledAdjustedAnimation'}, OffsetX);
setOffsetX(This, Argument1) ->
    'RectangleFilledAnimation':setOffsetX(This, Argument1).

setOffsetY(This, OffsetY) when is_integer(OffsetY) ->
        erlang:put({This, 'offsetY_pRectangleFilledAdjustedAnimation'}, OffsetY);
setOffsetY(This, Argument1) ->
    'RectangleFilledAnimation':setOffsetY(This, Argument1).

getBasicColorP(This) ->
        'RectangleFilledAnimation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'RectangleFilledAnimation':setBasicColorP(This, BasicColor).

