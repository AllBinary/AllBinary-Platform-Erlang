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
% import org.allbinary.graphics.Rectangle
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
        'TouchButton':new(TouchButtonInput, (fun(Target_N65981) -> (erlang:get({Target_N65981, '$class'})):getInstance(Target_N65981, 0) end)((fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):get(Target_N65988, erlang:get({TouchButtonResource, 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):getInstance(Target_N66039, 0) end)((fun(Target_N66046) -> (erlang:get({Target_N66046, '$class'})):get(Target_N66046, erlang:get({TouchButtonResource, 'HINT'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), RawRectangle, CellPosition, XBorder, YBorder);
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
        (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):putF(Target_N66984, (fun(Target_N67004) -> (erlang:get({Target_N67004, '$class'})):toString(Target_N67004) end)((fun(Target_N67011) -> (erlang:get({Target_N67011, '$class'})):append(Target_N67011, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):append(Target_N67018, "Created: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

paintHint(This, Graphics) ->
        (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):paintXY(Target_N67285, Graphics, erlang:get({This, animationX}), erlang:get({This, hintAnimationY})) end)(erlang:get({This, hintAnimationInterface})).

paint(This, Graphics) ->
        (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):paintXY(Target_N67386, Graphics, erlang:get({This, animationX}), erlang:get({This, animationY})) end)(erlang:get({This, animationInterface})).

updateRectangle(This) ->
        try
            PointFactory = 'PointFactory':getInstance(),
            X = ((fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):getWidth(Target_N67575) end)(erlang:get({This, rawRectangle})) * (fun(Target_N67594) -> (erlang:get({Target_N67594, '$class'})):getColumn(Target_N67594) end)(erlang:get({This, cellPositionP}))),
            Y = ((fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):getHeight(Target_N67648) end)(erlang:get({This, rawRectangle})) * (fun(Target_N67667) -> (erlang:get({Target_N67667, '$class'})):getRow(Target_N67667) end)(erlang:get({This, cellPositionP}))),
            erlang:put({This, rectangleP}, 'Rectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, (X + erlang:get({This, xBorder})), (Y + erlang:get({This, yBorder}))), (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):getWidth(Target_N67797) end)(erlang:get({This, rawRectangle})), (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):getHeight(Target_N67816) end)(erlang:get({This, rawRectangle})))),
            Point = (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):getPoint(Target_N67857) end)(erlang:get({This, rectangleP})),
            erlang:put({This, animationX}, (erlang:get({Point, '$class'})):getX(Point)),
            erlang:put({This, animationY}, (erlang:get({Point, '$class'})):getY(Point)),
            erlang:put({This, hintAnimationY}, (erlang:get({This, animationY}) - 32))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):put(Target_N68019, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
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

