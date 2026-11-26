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
% package org.allbinary.game.configuration.feature

-module('SensorFeatureFactory').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SensorFeatureFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NO_ORIENTATION'}, 'SensorFeature':new("No Orientation")),
    erlang:put({This, 'ORIENTATION_SENSORS'}, 'SensorFeature':new("Orientation Sensors")),
    erlang:put({This, 'SIMULATED_ORIENTATION_SENSORS'}, 'SensorFeature':new("Simulated Orientation Sensors")),
    erlang:put({This, 'YAW'}, 'SensorFeature':new("Yaw")),
    erlang:put({This, 'YAW_MINUS_RIGHT_PLUS_LEFT'}, 'SensorFeature':new("Yaw -Right +Left")),
    erlang:put({This, 'YAW_MINUS_LEFT_PLUS_RIGHT'}, 'SensorFeature':new("Yaw -Left +Right ")),
    erlang:put({This, 'PITCH'}, 'SensorFeature':new("Pitch")),
    erlang:put({This, 'ROLL'}, 'SensorFeature':new("Roll")),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SensorFeatureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

