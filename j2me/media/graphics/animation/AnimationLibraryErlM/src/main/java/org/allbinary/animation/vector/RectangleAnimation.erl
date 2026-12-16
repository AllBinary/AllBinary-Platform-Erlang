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

-module('RectangleAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
-allbinary_super(['Animation']).
-allbinary_implements(['ColorCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'width_pRectangleAnimation', 0),
    allbinary_java:init_field(This, 'height_pRectangleAnimation', 0),
    ok.


new(Width, Height, BasicColor) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, BasicColor),
    This.

'$init'(This, Width, Height, BasicColor) when is_integer(Width), is_integer(Height) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, 'width_pRectangleAnimation'}, Width),
        erlang:put({This, 'height_pRectangleAnimation'}, Height),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):setBasicColorP3(Target_N65960, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, X, Y, erlang:get({This, 'width_pRectangleAnimation'}), erlang:get({This, 'height_pRectangleAnimation'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, 'width_pRectangleAnimation'}, Width);
setWidth(This, Argument1) ->
    'Animation':setWidth(This, Argument1).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, 'height_pRectangleAnimation'}, Height);
setHeight(This, Argument1) ->
    'Animation':setHeight(This, Argument1).

getBasicColorP(This) ->
        'Animation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'Animation':setBasicColorP(This, BasicColor).

