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
% package org.allbinary.physics.movement
% import org.allbinary.game.layer.AllBinaryGameLayer
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.math.vector.AxisMathVectorUtil
% import org.allbinary.math.AngleFactory

-module('BasicConstantVelocityMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VelocityInterfaceCompositeInterface
-allbinary_super(['Movement']).
-allbinary_implements(['VelocityInterfaceCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Movement', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, velocityProperties, undefined),
    erlang:put({This, speedBasicDecimal}, erlang:get(allbinary_java:static_key('BasicDecimal', 'ZERO_BIGDECIMAL'))),
    erlang:put({This, axisMathVectorUtil}, 'AxisMathVectorUtil':getInstance()),
    ok.


new(BasicDecimal, VelocityProperties) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicDecimal, VelocityProperties),
    This.

'$init'(This, BasicDecimal, VelocityProperties) ->
    'Movement':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setSpeedBasicDecimal(This, BasicDecimal),
        erlang:put({This, velocityProperties}, VelocityProperties).

init(This, SpeedBasicDecimal, Angle, OtherAngle) when is_integer(Angle), is_integer(OtherAngle) ->
        erlang:put({This, speedBasicDecimal}, SpeedBasicDecimal),
        AngleFactory = 'AngleFactory':getInstance(),
        (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):setVelocityWithBigDecimal(Target_N66145, SpeedBasicDecimal, (erlang:get({AngleFactory, '$class'})):getAt(AngleFactory, Angle), (erlang:get({AngleFactory, '$class'})):getAt(AngleFactory, OtherAngle)) end)(erlang:get({This, velocityProperties}));
init(This, Argument1, Argument2, Argument3) ->
    'Movement':init(This, Argument1, Argument2, Argument3).

moveOutsideRadius(This, Layer, Radius, Angle, OtherAngle) when is_integer(Radius), is_integer(Angle), is_integer(OtherAngle) ->
        ScaleFactorValue = (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):getScaledFactorValue(Target_N66323) end)(erlang:get({This, speedBasicDecimal})),
        XVector = trunc((allbinary_java:divide((fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):calculateX(Target_N66375, Radius, Angle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        YVector = trunc((allbinary_java:divide((fun(Target_N66461) -> (erlang:get({Target_N66461, '$class'})):calculateY(Target_N66461, Radius, Angle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        ZVector = trunc((allbinary_java:divide((fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):calculateZ(Target_N66547, Radius, OtherAngle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        (erlang:get({Layer, '$class'})):moveDXYZ(Layer, XVector, YVector, ZVector);
moveOutsideRadius(This, Argument1, Argument2, Argument3, Argument4) ->
    'Movement':moveOutsideRadius(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
process(This, Layer) ->
        (erlang:get({Layer, '$class'})):moveDXYZ(Layer, (fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):getScaled(Target_N66763) end)((fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):getVelocityXBasicDecimalP(Target_N66770) end)(erlang:get({This, velocityProperties}))), (fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):getScaled(Target_N66790) end)((fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):getVelocityYBasicDecimalP(Target_N66797) end)(erlang:get({This, velocityProperties}))), (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):getScaled(Target_N66817) end)((fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):getVelocityZBasicDecimalP(Target_N66824) end)(erlang:get({This, velocityProperties})))).

toString(This) ->
        (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):toString(Target_N66917) end)(erlang:get({This, velocityProperties})).

stop(This) ->
        (fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):zero(Target_N66970) end)(erlang:get({This, velocityProperties})).

getVelocityProperties(This) ->
        erlang:get({This, velocityProperties}).

setVelocityProperties(This, VelocityProperties) ->
        erlang:put({This, velocityProperties}, VelocityProperties).

setSpeedBasicDecimal(This, SpeedBasicDecimal) ->
        erlang:put({This, speedBasicDecimal}, SpeedBasicDecimal).

getSpeedBasicDecimal(This) ->
        erlang:get({This, speedBasicDecimal}).

