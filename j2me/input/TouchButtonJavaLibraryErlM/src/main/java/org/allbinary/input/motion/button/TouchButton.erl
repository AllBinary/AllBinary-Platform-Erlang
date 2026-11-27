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
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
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
    allbinary_java:init_field(This, hintAnimationInterface, undefined),
    allbinary_java:init_field(This, rawRectangle, undefined),
    allbinary_java:init_field(This, xBorder, 0),
    allbinary_java:init_field(This, yBorder, 0),
    erlang:put({This, rectangleP}, erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    allbinary_java:init_field(This, cellPositionP, undefined),
    allbinary_java:init_field(This, animationX, 0),
    allbinary_java:init_field(This, animationY, 0),
    allbinary_java:init_field(This, hintAnimationY, 0),
    ok.


% throws Exception
createButton(TouchButtonInput, TouchButtonResource, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
        'TouchButton':new(TouchButtonInput, (fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):getInstance(Target_N65982, 0) end)((fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):get(Target_N65989, erlang:get({TouchButtonResource, 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):getInstance(Target_N66040, 0) end)((fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):get(Target_N66047, erlang:get({TouchButtonResource, 'HINT'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), RawRectangle, CellPosition, XBorder, YBorder);
createButton(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'Paintable':createButton(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

new(TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder),
    This.

'$init'(This, TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, touchButtonInput}, TouchButtonInput),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, hintAnimationInterface}, HintAnimationInterface),
        erlang:put({This, rawRectangle}, RawRectangle),
        erlang:put({This, cellPositionP}, CellPosition),
        erlang:put({This, xBorder}, XBorder),
        erlang:put({This, yBorder}, YBorder),
        (erlang:get({This, '$class'})):updateRectangle(This),
        (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):putF(Target_N66988, (fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):toString(Target_N67008) end)((fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):append(Target_N67015, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):append(Target_N67022, "Created: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

paintHint(This, Graphics) ->
        (fun(Target_N67290) -> (erlang:get({Target_N67290, '$class'})):paintXY(Target_N67290, Graphics, erlang:get({This, animationX}), erlang:get({This, hintAnimationY})) end)(erlang:get({This, hintAnimationInterface})).

paint(This, Graphics) ->
        (fun(Target_N67391) -> (erlang:get({Target_N67391, '$class'})):paintXY(Target_N67391, Graphics, erlang:get({This, animationX}), erlang:get({This, animationY})) end)(erlang:get({This, animationInterface})).

updateRectangle(This) ->
        try
            PointFactory = 'PointFactory':getInstance(),
            X = ((fun(Target_N67580) -> (erlang:get({Target_N67580, '$class'})):getWidth(Target_N67580) end)(erlang:get({This, rawRectangle})) * (fun(Target_N67599) -> (erlang:get({Target_N67599, '$class'})):getColumn(Target_N67599) end)(erlang:get({This, cellPositionP}))),
            Y = ((fun(Target_N67653) -> (erlang:get({Target_N67653, '$class'})):getHeight(Target_N67653) end)(erlang:get({This, rawRectangle})) * (fun(Target_N67672) -> (erlang:get({Target_N67672, '$class'})):getRow(Target_N67672) end)(erlang:get({This, cellPositionP}))),
            erlang:put({This, rectangleP}, 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, (X + erlang:get({This, xBorder})), (Y + erlang:get({This, yBorder}))), (fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):getWidth(Target_N67803) end)(erlang:get({This, rawRectangle})), (fun(Target_N67822) -> (erlang:get({Target_N67822, '$class'})):getHeight(Target_N67822) end)(erlang:get({This, rawRectangle})))),
            Point = (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):getPoint(Target_N67863) end)(erlang:get({This, rectangleP})),
            erlang:put({This, animationX}, (erlang:get({Point, '$class'})):getX(Point)),
            erlang:put({This, animationY}, (erlang:get({Point, '$class'})):getY(Point)),
            erlang:put({This, hintAnimationY}, (erlang:get({This, animationY}) - 32))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68025) -> (erlang:get({Target_N68025, '$class'})):put(Target_N68025, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
        end.

getCellPosition(This) ->
        erlang:get({This, cellPositionP}).

getRectangle(This) ->
        erlang:get({This, rectangleP}).

getTouchButtonInput(This) ->
        erlang:get({This, touchButtonInput}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TouchButton: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, (erlang:get({This, '$class'})):getRectangle(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " CellPosition: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, cellPositionP}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " xBorder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, xBorder})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " yBorder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, yBorder})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

