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
    put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, OffsetX, OffsetY, BasicColor),
    This.

'$init'(This, Width, Height, OffsetX, OffsetY, BasicColor) when is_integer(Width), is_integer(Height), is_integer(OffsetX), is_integer(OffsetY) ->
    'Animation':'$init'(This),
    init_fields(This),
        put({This, width}, Width),
        put({This, height}, Height),
        put({This, offsetX}, OffsetX),
        put({This, offsetY}, OffsetY),
        (get({This, '$class'})):setBasicColorP(This, BasicColor).

nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (get({get({This, basicSetColorUtil}), '$class'})):setBasicColorP3(get({This, basicSetColorUtil}), Graphics, (get({This, '$class'})):getBasicColorP(This), (get({This, '$class'})):getColor(This)),
        (get({Graphics, '$class'})):drawRect(Graphics, (X + get({This, offsetX})), (Y + get({This, offsetY})), get({This, width}), get({This, height}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

setWidth(This, Width) when is_integer(Width) ->
        put({This, width}, Width);
setWidth(This, Argument1) ->
    'Animation':setWidth(This, Argument1).

setHeight(This, Height) when is_integer(Height) ->
        put({This, height}, Height);
setHeight(This, Argument1) ->
    'Animation':setHeight(This, Argument1).

setOffsetX(This, OffsetX) when is_integer(OffsetX) ->
        put({This, offsetX}, OffsetX);
setOffsetX(This, Argument1) ->
    'Animation':setOffsetX(This, Argument1).

setOffsetY(This, OffsetY) when is_integer(OffsetY) ->
        put({This, offsetY}, OffsetY);
setOffsetY(This, Argument1) ->
    'Animation':setOffsetY(This, Argument1).

getBasicColorP(This) ->
        'Animation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'Animation':setBasicColorP(This, BasicColor).

