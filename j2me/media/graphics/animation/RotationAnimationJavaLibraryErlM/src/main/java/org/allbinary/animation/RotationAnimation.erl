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
% package org.allbinary.animation
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleInfo
% import org.allbinary.math.FrameUtil
% import org.allbinary.util.CircularIndexUtil

-module('RotationAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RotationAnimationInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['RotationAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    erlang:put({This, directionUtil}, 'DirectionUtil':getInstance()),
    allbinary_java:init_field(This, angleInfo, undefined),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    ok.


new(AngleInfo, CircularIndexUtil, AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AngleInfo, CircularIndexUtil, AnimationBehavior),
    This.

'$init'(This, AngleInfo, CircularIndexUtil, AnimationBehavior) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, angleInfo}, AngleInfo),
        erlang:put({This, circularIndexUtil}, CircularIndexUtil).

nextRotationX(This) ->
        ok.

previousRotationX(This) ->
        ok.

nextRotation(This) ->
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):adjustAngle(Target_N66170, (fun(Target_N66190) -> (erlang:get({Target_N66190, '$class'})):next(Target_N66190) end)(erlang:get({This, circularIndexUtil}))) end)(erlang:get({This, angleInfo})).

previousRotation(This) ->
        (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):adjustAngle(Target_N66255, (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):previous(Target_N66275) end)(erlang:get({This, circularIndexUtil}))) end)(erlang:get({This, angleInfo})).

nextRotationZ(This) ->
        ok.

previousRotationZ(This) ->
        ok.

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):setIndex(Target_N66382, Index) end)(erlang:get({This, circularIndexUtil})),
        NewFrame = (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):getIndex(Target_N66435) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):adjustAngle(Target_N66469, NewFrame) end)(erlang:get({This, angleInfo}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

setFrameByDirection(This, Direction) ->
        Angle = (fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):getFrameAngle(Target_N66581, Direction) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

adjustFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({Angle, '$class'})):getValue(Angle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        (erlang:get({This, '$class'})):setFrame(This, (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):getFrameForAngle(Target_N66921, Angle, trunc((fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):getAngleIncrement(Target_N66952) end)((fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):getAngleIncrementInfo(Target_N66959) end)(erlang:get({This, angleInfo}))))) end)(erlang:get({This, frameUtil})));
adjustFrame(This, Argument1) ->
    'IndexedAnimation':adjustFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N67051) -> (erlang:get({Target_N67051, '$class'})):getIndex(Target_N67051) end)(erlang:get({This, circularIndexUtil})).

getSize(This) ->
        (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):getSize(Target_N67111) end)(erlang:get({This, circularIndexUtil})).

getAngleInfoP(This) ->
        erlang:get({This, angleInfo}).

toString(This) ->
        (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):toString(Target_N67227) end)((fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):append(Target_N67234, (fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):toString(Target_N67337) end)(erlang:get({This, angleInfo}))) end)((fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):append(Target_N67241, "angleInfo: ") end)((fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):append(Target_N67248, (fun(Target_N67306) -> (erlang:get({Target_N67306, '$class'})):toString(Target_N67306) end)(erlang:get({This, circularIndexUtil}))) end)((fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):append(Target_N67255, "circularIndexUtil: ") end)((fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):append(Target_N67262, 'IndexedAnimation':toString(This)) end)('StringMaker':new())))))).

