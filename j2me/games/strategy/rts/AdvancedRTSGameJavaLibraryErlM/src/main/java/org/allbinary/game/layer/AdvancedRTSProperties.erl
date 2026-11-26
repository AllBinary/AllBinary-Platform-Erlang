% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.animation.transition.shake.NoShakeAnimationListener
% import org.allbinary.animation.transition.shake.ShakeAnimationListener
% import org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.media.AllBinaryNoVibration
% import org.allbinary.media.AllBinaryVibration
% import org.allbinary.media.AllBinaryVibrationME

-module('AdvancedRTSProperties').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, shakeListener, undefined),
    allbinary_java:init_field(This, vibration, undefined),
    allbinary_java:init_field(This, duration, 0),
    allbinary_java:init_field(This, waypointBehaviorBase, undefined),
    ok.


createPropertiesSimulated() ->
        'AdvancedRTSProperties':new(erlang:get(allbinary_java:static_key('NoShakeAnimationListener', 'NO_SHAKE_ANIMATION_LISTENER')), erlang:get(allbinary_java:static_key('AllBinaryNoVibration', 'NO_VIBRATION')), 0, 'WaypointBehaviorBase':new()).

createProperties() ->
        'AdvancedRTSProperties':new('ShakeAnimationListenerFactory':getInstance(), 'AllBinaryVibration':getInstance(), ((fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):intValue(Target_N65988) end)((fun(Target_N65995) -> (erlang:get({Target_N65995, '$class'})):getValue(Target_N65995) end)(erlang:get({'GameConfigurationCentral':getInstance(), 'VIBRATION'}))) * 100), 'WaypointBehaviorBase':new()).

new(ShakeListener, Vibration, Duration, WaypointBehaviorBase) when is_integer(Duration) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ShakeListener, Vibration, Duration, WaypointBehaviorBase),
    This.

'$init'(This, ShakeListener, Vibration, Duration, WaypointBehaviorBase) when is_integer(Duration) ->
    init_fields(This),
        erlang:put({This, shakeListener}, ShakeListener),
        erlang:put({This, vibration}, Vibration),
        erlang:put({This, duration}, Duration),
        erlang:put({This, waypointBehaviorBase}, WaypointBehaviorBase).

