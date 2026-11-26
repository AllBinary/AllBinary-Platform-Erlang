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
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.ColorCompositeInterface

-module('RectangleAdjustedAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
-allbinary_super(['Animation']).
-allbinary_implements(['ColorCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, offsetX, 0),
    allbinary_java:init_field(This, offsetY, 0),
    ok.


new(Width, Height, OffsetX, OffsetY, BasicColor) when is_integer(Width), is_integer(Height), is_integer(OffsetX), is_integer(OffsetY) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, OffsetX, OffsetY, BasicColor),
    This.

'$init'(This, Width, Height, OffsetX, OffsetY, BasicColor) when is_integer(Width), is_integer(Height), is_integer(OffsetX), is_integer(OffsetY) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, offsetX}, OffsetX),
        erlang:put({This, offsetY}, OffsetY),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66094) -> (erlang:get({Target_N66094, '$class'})):setBasicColorP3(Target_N66094, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, (X + erlang:get({This, offsetX})), (Y + erlang:get({This, offsetY})), erlang:get({This, width}), erlang:get({This, height}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width);
setWidth(This, Argument1) ->
    'Animation':setWidth(This, Argument1).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height);
setHeight(This, Argument1) ->
    'Animation':setHeight(This, Argument1).

setOffsetX(This, OffsetX) when is_integer(OffsetX) ->
        erlang:put({This, offsetX}, OffsetX);
setOffsetX(This, Argument1) ->
    'Animation':setOffsetX(This, Argument1).

setOffsetY(This, OffsetY) when is_integer(OffsetY) ->
        erlang:put({This, offsetY}, OffsetY);
setOffsetY(This, Argument1) ->
    'Animation':setOffsetY(This, Argument1).

getBasicColorP(This) ->
        'Animation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'Animation':setBasicColorP(This, BasicColor).

