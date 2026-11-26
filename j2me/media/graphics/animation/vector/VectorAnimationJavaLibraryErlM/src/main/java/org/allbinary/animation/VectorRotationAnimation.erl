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
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo

-module('VectorRotationAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['VectorBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VectorBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    ok.


new(CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CurrentPoints, BasicColor, AnimationBehavior),
    This.

'$init'(This, CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        'VectorBaseRotationAnimation':'$init'(This, 'AngleInfo':getInstance(trunc((allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), array:size(CurrentPoints))))), CurrentPoints, BasicColor, AnimationBehavior),
        init_fields(This),
        (fun(Target_N65842) -> (erlang:get({Target_N65842, '$class'})):adjustAngle(Target_N65842, (erlang:get({This, '$class'})):getFrame(This)) end)(erlang:get({This, angleInfo})).

setFrameByDirection(This, Direction) ->
        Angle = (fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):getFrameAngle(Target_N66010, Direction) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrame(This, Index) when is_integer(Index) ->
        'VectorBaseRotationAnimation':setFrame(This, Index),
        (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):adjustAngle(Target_N66263, (erlang:get({This, '$class'})):getFrame(This)) end)(erlang:get({This, angleInfo}));
setFrame(This, Argument1) ->
    'VectorBaseRotationAnimation':setFrame(This, Argument1).

adjustFrame(This, NewAngle) when is_integer(NewAngle) ->
        (erlang:get({This, '$class'})):setFrame(This, (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):getFrameForAngle(Target_N66371, NewAngle, trunc((fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):getAngleIncrement(Target_N66402) end)((fun(Target_N66409) -> (erlang:get({Target_N66409, '$class'})):getAngleIncrementInfo(Target_N66409) end)(erlang:get({This, angleInfo}))))) end)(erlang:get({This, frameUtil})));
adjustFrame(This, Argument1) ->
    'VectorBaseRotationAnimation':adjustFrame(This, Argument1).

adjustFrameToAngle(This, NewAngle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({NewAngle, '$class'})):getValue(NewAngle)).

