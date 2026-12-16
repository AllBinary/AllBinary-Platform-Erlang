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
% import org.allbinary.layer.PositionInterface
% import org.allbinary.logic.NullUtil

-module('LineAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
% implements PositionInterface
-allbinary_super(['Animation']).
-allbinary_implements(['ColorCompositeInterface', 'PositionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'newLine_pLineAnimation'}, array:new(2, {default, array:new(2, {default, 0})})),
    erlang:put({This, 'tempLine_pLineAnimation'}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY'})),
    erlang:put({This, 'line_pLineAnimation'}, array:new(2, {default, array:new(2, {default, 0})})),
    ok.


new(BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor),
    This.

'$init'(This, BasicColor) ->
    'Animation':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

init(This, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(0, array:set(0, X, array:get(0, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(0, array:set(1, Y, array:get(0, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(1, array:set(0, X, array:get(1, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(1, array:set(1, Y, array:get(1, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'tempLine_pLineAnimation'}, erlang:get({This, 'line_pLineAnimation'})),
        erlang:put({This, 'line_pLineAnimation'}, erlang:get({This, 'newLine_pLineAnimation'})),
        erlang:put({This, 'newLine_pLineAnimation'}, erlang:get({This, 'tempLine_pLineAnimation'}));
init(This, Argument1, Argument2) ->
    'Animation':init(This, Argument1, Argument2).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(0, array:set(0, array:get(0, array:get(1, erlang:get({This, 'line_pLineAnimation'}))), array:get(0, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(0, array:set(1, array:get(1, array:get(1, erlang:get({This, 'line_pLineAnimation'}))), array:get(0, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(1, array:set(0, X, array:get(1, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'newLine_pLineAnimation'}, array:set(1, array:set(1, Y, array:get(1, erlang:get({This, 'newLine_pLineAnimation'}))), erlang:get({This, 'newLine_pLineAnimation'}))),
        erlang:put({This, 'tempLine_pLineAnimation'}, erlang:get({This, 'line_pLineAnimation'})),
        erlang:put({This, 'line_pLineAnimation'}, erlang:get({This, 'newLine_pLineAnimation'})),
        erlang:put({This, 'newLine_pLineAnimation'}, erlang:get({This, 'tempLine_pLineAnimation'}));
setPosition(This, Argument1, Argument2, Argument3) ->
    'Animation':setPosition(This, Argument1, Argument2, Argument3).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        CurrentLine = erlang:get({This, 'line_pLineAnimation'}),
        (fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):setBasicColorP3(Target_N66797, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawLine(Graphics, array:get(0, array:get(0, CurrentLine)), array:get(1, array:get(0, CurrentLine)), array:get(0, array:get(1, CurrentLine)), array:get(1, array:get(1, CurrentLine)));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

nextFrame(This) ->
        ok.

getBasicColorP(This) ->
        'Animation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'Animation':setBasicColorP(This, BasicColor).

