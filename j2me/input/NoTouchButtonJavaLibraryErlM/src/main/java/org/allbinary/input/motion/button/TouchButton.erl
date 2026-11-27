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
% package org.allbinary.input.motion.button
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterface
% import org.allbinary.graphics.CellPosition
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('TouchButton').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, touchButtonInput, undefined),
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, rawRectangle, undefined),
    allbinary_java:init_field(This, xBorder, 0),
    allbinary_java:init_field(This, yBorder, 0),
    erlang:put({This, rectangle}, erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    allbinary_java:init_field(This, cellPosition, undefined),
    allbinary_java:init_field(This, animationX, 0),
    allbinary_java:init_field(This, animationY, 0),
    ok.


new(TouchButtonInput, AnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TouchButtonInput, AnimationInterface, RawRectangle, CellPosition, XBorder, YBorder),
    This.

'$init'(This, TouchButtonInput, AnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, touchButtonInput}, TouchButtonInput),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, rawRectangle}, RawRectangle),
        erlang:put({This, cellPosition}, CellPosition),
        erlang:put({This, xBorder}, XBorder),
        erlang:put({This, yBorder}, YBorder),
        (erlang:get({This, '$class'})):updateRectangle(This),
        (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):putF(Target_N66552, (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):toString(Target_N66572) end)((fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):append(Target_N66579, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):append(Target_N66586, "Created: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

paint(This, Graphics) ->
        (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):paintXY(Target_N66777, Graphics, erlang:get({This, animationX}), erlang:get({This, animationY})) end)(erlang:get({This, animationInterface})).

updateRectangle(This) ->
        try
            X = ((fun(Target_N66913) -> (erlang:get({Target_N66913, '$class'})):getWidth(Target_N66913) end)(erlang:get({This, rawRectangle})) * (fun(Target_N66932) -> (erlang:get({Target_N66932, '$class'})):getColumn(Target_N66932) end)(erlang:get({This, cellPosition}))),
            Y = ((fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):getHeight(Target_N66986) end)(erlang:get({This, rawRectangle})) * (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):getRow(Target_N67005) end)(erlang:get({This, cellPosition}))),
            PointFactory = 'PointFactory':getInstance(),
            erlang:put({This, rectangle}, 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, (X + erlang:get({This, xBorder})), (Y + erlang:get({This, yBorder}))), (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):getWidth(Target_N67186) end)(erlang:get({This, rawRectangle})), (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):getHeight(Target_N67205) end)(erlang:get({This, rawRectangle})))),
            Point = (fun(Target_N67246) -> (erlang:get({Target_N67246, '$class'})):getPoint(Target_N67246) end)(erlang:get({This, rectangle})),
            erlang:put({This, animationX}, (erlang:get({Point, '$class'})):getX(Point)),
            erlang:put({This, animationY}, (erlang:get({Point, '$class'})):getY(Point))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67368) -> (erlang:get({Target_N67368, '$class'})):put(Target_N67368, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
        end.

getCellPositionP(This) ->
        erlang:get({This, cellPosition}).

getRectangleP(This) ->
        erlang:get({This, rectangle}).

getTouchButtonInput(This) ->
        erlang:get({This, touchButtonInput}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TouchButton: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, rectangle}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " CellPosition: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, cellPosition}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " xBorder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, xBorder})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " yBorder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, yBorder})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

