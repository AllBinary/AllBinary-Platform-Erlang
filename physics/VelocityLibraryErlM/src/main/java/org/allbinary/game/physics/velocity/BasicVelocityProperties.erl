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
% package org.allbinary.game.physics.velocity
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.math.vector.AxisMathVectorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.Angle
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps

-module('BasicVelocityProperties').
-allbinary_package('org.allbinary.game.physics.velocity').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasicVelocityInterface
-allbinary_implements(['BasicVelocityInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, velocityXBasicDecimal, undefined),
    allbinary_java:init_field(This, velocityYBasicDecimal, undefined),
    allbinary_java:init_field(This, velocityZBasicDecimal, undefined),
    erlang:put({This, axisMathVectorUtil}, 'AxisMathVectorUtil':getInstance()),
    erlang:put({This, directionUtil}, 'DirectionUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, velocityXBasicDecimal}, 'BasicDecimal':new(0)),
        erlang:put({This, velocityYBasicDecimal}, 'BasicDecimal':new(0)),
        erlang:put({This, velocityZBasicDecimal}, 'BasicDecimal':new(0)).

zero(This) ->
        (fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):setint(Target_N66236, 0) end)(erlang:get({This, velocityXBasicDecimal})),
        (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):setint(Target_N66266, 0) end)(erlang:get({This, velocityYBasicDecimal})),
        (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):setint(Target_N66296, 0) end)(erlang:get({This, velocityZBasicDecimal})).

getVelocityXBasicDecimalP(This) ->
        erlang:get({This, velocityXBasicDecimal}).

getVelocityYBasicDecimalP(This) ->
        erlang:get({This, velocityYBasicDecimal}).

getVelocityZBasicDecimalP(This) ->
        erlang:get({This, velocityZBasicDecimal}).

setVelocityWithBigDecimalAndDirection(This, MagnitudeBasicDecimal, Direction, OtherDirection) ->
        Angle = (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):getAngle(Target_N66592, Direction) end)(erlang:get({This, directionUtil})),
        OtherAngle = (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):getAngle(Target_N66656, OtherDirection) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):setVelocityWithBigDecimal(This, MagnitudeBasicDecimal, Angle, OtherAngle).

setVelocityWithDirection(This, Magnitude, Direction, OtherDirection) when is_integer(Magnitude) ->
        Angle = (fun(Target_N66873) -> (erlang:get({Target_N66873, '$class'})):getAngle(Target_N66873, Direction) end)(erlang:get({This, directionUtil})),
        OtherAngle = (fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):getAngle(Target_N66937, OtherDirection) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):setVelocity(This, Magnitude, Angle, OtherAngle).

addVelocityWithBigDecimalAndDirection(This, MagnitudeBasicDecimal, Direction, OtherDirection) ->
        Angle = (fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):getAngle(Target_N67150, Direction) end)(erlang:get({This, directionUtil})),
        OtherAngle = (fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):getAngle(Target_N67214, OtherDirection) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):addVelocityWithBigDecimal(This, MagnitudeBasicDecimal, Angle, OtherAngle).

addVelocityWithDirection(This, Magnitude, Direction, OtherDirection) when is_integer(Magnitude) ->
        Angle = (fun(Target_N67431) -> (erlang:get({Target_N67431, '$class'})):getAngle(Target_N67431, Direction) end)(erlang:get({This, directionUtil})),
        OtherAngle = (fun(Target_N67495) -> (erlang:get({Target_N67495, '$class'})):getAngle(Target_N67495, OtherDirection) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):addVelocity(This, Magnitude, Angle, OtherAngle).

setVelocityWithBigDecimal(This, MagnitudeBasicDecimal, Angle, OtherAngle) ->
        Magnitude = (erlang:get({MagnitudeBasicDecimal, '$class'})):getUnscaled(MagnitudeBasicDecimal),
        (erlang:get({This, '$class'})):setVelocity(This, Magnitude, Angle, OtherAngle).

addVelocityWithBigDecimal(This, MagnitudeBasicDecimal, Angle, OtherAngle) ->
        Magnitude = (erlang:get({MagnitudeBasicDecimal, '$class'})):getUnscaled(MagnitudeBasicDecimal),
        (erlang:get({This, '$class'})):addVelocity(This, Magnitude, Angle, OtherAngle).

setVelocity(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude) ->
        (erlang:get({This, '$class'})):setVelocityi(This, Magnitude, trunc((erlang:get({Angle, '$class'})):getValue(Angle)), trunc((erlang:get({OtherAngle, '$class'})):getValue(OtherAngle))).

addVelocity(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude) ->
        (erlang:get({This, '$class'})):addVelocityi(This, Magnitude, trunc((erlang:get({Angle, '$class'})):getValue(Angle)), trunc((erlang:get({OtherAngle, '$class'})):getValue(OtherAngle))).

setVelocityi(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude), is_integer(Angle), is_integer(OtherAngle) ->
        XVector = (allbinary_java:divide((fun(Target_N68475) -> (erlang:get({Target_N68475, '$class'})):calculateX(Target_N68475, Magnitude, Angle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N68513) -> (erlang:get({Target_N68513, '$class'})):getScaledFactorValue(Target_N68513) end)(erlang:get({This, velocityXBasicDecimal})))),
        YVector = (allbinary_java:divide((fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):calculateY(Target_N68571, Magnitude, Angle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N68609) -> (erlang:get({Target_N68609, '$class'})):getScaledFactorValue(Target_N68609) end)(erlang:get({This, velocityYBasicDecimal})))),
        ZVector = (allbinary_java:divide((fun(Target_N68667) -> (erlang:get({Target_N68667, '$class'})):calculateZ(Target_N68667, Magnitude, OtherAngle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N68705) -> (erlang:get({Target_N68705, '$class'})):getScaledFactorValue(Target_N68705) end)(erlang:get({This, velocityZBasicDecimal})))),
        (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):setlong(Target_N68741, XVector) end)(erlang:get({This, velocityXBasicDecimal})),
        (fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):setlong(Target_N68779, YVector) end)(erlang:get({This, velocityYBasicDecimal})),
        (fun(Target_N68813) -> (erlang:get({Target_N68813, '$class'})):setlong(Target_N68813, ZVector) end)(erlang:get({This, velocityZBasicDecimal})).

addVelocityi(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude), is_integer(Angle), is_integer(OtherAngle) ->
        XVector = (allbinary_java:divide((fun(Target_N68957) -> (erlang:get({Target_N68957, '$class'})):calculateX(Target_N68957, Magnitude, Angle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N68995) -> (erlang:get({Target_N68995, '$class'})):getScaledFactorValue(Target_N68995) end)(erlang:get({This, velocityXBasicDecimal})))),
        YVector = (allbinary_java:divide((fun(Target_N69053) -> (erlang:get({Target_N69053, '$class'})):calculateY(Target_N69053, Magnitude, Angle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N69091) -> (erlang:get({Target_N69091, '$class'})):getScaledFactorValue(Target_N69091) end)(erlang:get({This, velocityYBasicDecimal})))),
        ZVector = (allbinary_java:divide((fun(Target_N69149) -> (erlang:get({Target_N69149, '$class'})):calculateZ(Target_N69149, Magnitude, OtherAngle) end)(erlang:get({This, axisMathVectorUtil})), (fun(Target_N69187) -> (erlang:get({Target_N69187, '$class'})):getScaledFactorValue(Target_N69187) end)(erlang:get({This, velocityZBasicDecimal})))),
        (fun(Target_N69223) -> (erlang:get({Target_N69223, '$class'})):addlong(Target_N69223, XVector) end)(erlang:get({This, velocityXBasicDecimal})),
        (fun(Target_N69261) -> (erlang:get({Target_N69261, '$class'})):addlong(Target_N69261, YVector) end)(erlang:get({This, velocityYBasicDecimal})),
        (fun(Target_N69295) -> (erlang:get({Target_N69295, '$class'})):addlong(Target_N69295, ZVector) end)(erlang:get({This, velocityZBasicDecimal})).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Velocity "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, velocityXBasicDecimal}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, velocityYBasicDecimal}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Z_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, velocityZBasicDecimal}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

