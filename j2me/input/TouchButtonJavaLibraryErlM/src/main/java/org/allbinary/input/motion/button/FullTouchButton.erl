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
% import org.allbinary.animation.Animation
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.graphics.CellPosition
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.Rectangle

-module('FullTouchButton').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TouchButton']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TouchButton', Function, Arguments).

init_fields(This) ->
    ok.


% throws Exception
createButton(TouchButtonInput, TouchButtonResource, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
        'FullTouchButton':new(TouchButtonInput, (fun(Target_N65781) -> (erlang:get({Target_N65781, '$class'})):getInstance(Target_N65781, 0) end)((fun(Target_N65788) -> (erlang:get({Target_N65788, '$class'})):get(Target_N65788, erlang:get({TouchButtonResource, 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (fun(Target_N65839) -> (erlang:get({Target_N65839, '$class'})):getInstance(Target_N65839, 0) end)((fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):get(Target_N65846, erlang:get({TouchButtonResource, 'HINT'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), RawRectangle, CellPosition, XBorder, YBorder);
createButton(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'TouchButton':createButton(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

new(TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder),
    This.

'$init'(This, TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder) when is_integer(XBorder), is_integer(YBorder) ->
        'TouchButton':'$init'(This, TouchButtonInput, AnimationInterface, HintAnimationInterface, RawRectangle, CellPosition, XBorder, YBorder),
        init_fields(This).

updateRectangle(This) ->
        try
            PointFactory = 'PointFactory':getInstance(),
            X = ((fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):getWidth(Target_N66456) end)(erlang:get({This, rawRectangle})) * (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):getColumn(Target_N66475) end)(erlang:get({This, cellPositionP}))),
            Y = ((fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):getHeight(Target_N66529) end)(erlang:get({This, rawRectangle})) * (fun(Target_N66548) -> (erlang:get({Target_N66548, '$class'})):getRow(Target_N66548) end)(erlang:get({This, cellPositionP}))),
            erlang:put({This, rectangleP}, 'Rectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, X, Y), ((fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getWidth(Target_N66650) end)(erlang:get({This, rawRectangle})) + ((2 * erlang:get({This, xBorder})))), ((fun(Target_N66698) -> (erlang:get({Target_N66698, '$class'})):getHeight(Target_N66698) end)(erlang:get({This, rawRectangle})) + ((2 * erlang:get({This, yBorder})))))),
            Point = (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):getPoint(Target_N66764) end)(erlang:get({This, rectangleP})),
            erlang:put({This, animationX}, ((erlang:get({Point, '$class'})):getX(Point) + erlang:get({This, xBorder}))),
            erlang:put({This, animationY}, ((erlang:get({Point, '$class'})):getY(Point) + erlang:get({This, yBorder}))),
            erlang:put({This, hintAnimationY}, ((erlang:get({This, animationY}) - (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):getHeight(Target_N66940) end)(erlang:get({This, rectangleP}))) bsr 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):put(Target_N66982, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
        end.

