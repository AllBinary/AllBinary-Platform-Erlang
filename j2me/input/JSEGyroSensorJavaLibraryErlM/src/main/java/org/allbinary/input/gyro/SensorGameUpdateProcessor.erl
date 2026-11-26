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
% package org.allbinary.input.gyro
% import org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener
% import org.allbinary.input.AllBinarySensor
% import org.allbinary.input.NoAllBinarySensor
% import org.allbinary.input.accelerometer.AccelerometerSensorFactory

-module('SensorGameUpdateProcessor').
-allbinary_package('org.allbinary.input.gyro').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, inputSensor, undefined),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


setInputSensor(This, InputSensor) ->
        erlang:put({This, inputSensor}, InputSensor).

getInputSensor(This) ->
        erlang:get({This, inputSensor}).

% throws Exception
process(This, AnyType) ->
        ok.

% throws Exception
sendNotifications(This, AnyType) ->
        ok.

isAnySensor(This) ->
        try
        case (erlang:get({This, inputSensor}) =:= 'NoAllBinarySensor':getInstance()) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setNoSensors(This) ->
        (fun(Target_N66066) -> (erlang:get({Target_N66066, '$class'})):setCompleteMotionGestureInputEventListener(Target_N66066, 'NoCompleteMotionGestureInputEventListener':getInstance()) end)('GyroSensorFactory':getInstance()),
        (fun(Target_N66113) -> (erlang:get({Target_N66113, '$class'})):setCompleteMotionGestureInputEventListener(Target_N66113, 'NoCompleteMotionGestureInputEventListener':getInstance()) end)('AccelerometerSensorFactory':getInstance()),
        (erlang:get({This, '$class'})):setInputSensor(This, 'NoAllBinarySensor':getInstance()).

