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
% import org.allbinary.graphics.GameRectangle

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
        'FullTouchButton':new(TouchButtonInput, (fun(Target_N65782) -> (erlang:get({Target_N65782, '$class'})):getInstance(Target_N65782, 0) end)((fun(Target_N65789) -> (erlang:get({Target_N65789, '$class'})):get(Target_N65789, erlang:get({TouchButtonResource, 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (fun(Target_N65840) -> (erlang:get({Target_N65840, '$class'})):getInstance(Target_N65840, 0) end)((fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):get(Target_N65847, erlang:get({TouchButtonResource, 'HINT'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), RawRectangle, CellPosition, XBorder, YBorder);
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
            X = ((fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):getWidth(Target_N66459) end)(erlang:get({This, rawRectangle})) * (fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):getColumn(Target_N66478) end)(erlang:get({This, cellPositionP}))),
            Y = ((fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):getHeight(Target_N66532) end)(erlang:get({This, rawRectangle})) * (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):getRow(Target_N66551) end)(erlang:get({This, cellPositionP}))),
            erlang:put({This, rectangleP}, 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, X, Y), ((fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):getWidth(Target_N66654) end)(erlang:get({This, rawRectangle})) + ((2 * erlang:get({This, xBorder})))), ((fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):getHeight(Target_N66702) end)(erlang:get({This, rawRectangle})) + ((2 * erlang:get({This, yBorder})))))),
            Point = (fun(Target_N66768) -> (erlang:get({Target_N66768, '$class'})):getPoint(Target_N66768) end)(erlang:get({This, rectangleP})),
            erlang:put({This, animationX}, ((erlang:get({Point, '$class'})):getX(Point) + erlang:get({This, xBorder}))),
            erlang:put({This, animationY}, ((erlang:get({Point, '$class'})):getY(Point) + erlang:get({This, yBorder}))),
            erlang:put({This, hintAnimationY}, ((erlang:get({This, animationY}) - (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):getHeight(Target_N66944) end)(erlang:get({This, rectangleP}))) bsr 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):put(Target_N66986, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
        end.

