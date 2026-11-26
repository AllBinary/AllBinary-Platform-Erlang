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
% package org.allbinary.android.api5
% import android.app.Activity
% import org.allbinary.input.motion.button.TouchScreenTypeFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.android.api1.ActivityFractureUtilAPI1
% import org.allbinary.input.motion.button.TouchScreenFactory

-module('ActivityFractureUtilAPI5').
-allbinary_package('org.allbinary.android.api5').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ActivityFractureUtilAPI1']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ActivityFractureUtilAPI1', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance5}, 'ActivityFractureUtilAPI5':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'FEATURE_TOUCHSCREEN_MULTITOUCH'}, "android.hardware.touchscreen.multitouch"),
    erlang:put({This, 'FEATURE_TOUCHSCREEN'}, "android.hardware.touchscreen"),
    erlang:put({This, 'FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT'}, "android.hardware.touchscreen.multitouch.distinct"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ActivityFractureUtilAPI1':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ActivityFractureUtilAPI5', instance5)).

process(This, Activity) ->
        TouchScreenFactory = 'TouchScreenFactory':getInstance(),
        TouchScreenTypeFactory = 'TouchScreenTypeFactory':getInstance(),
        (erlang:get({TouchScreenFactory, '$class'})):setTouch(TouchScreenFactory, (erlang:get({This, '$class'})):isTouch(This, Activity)),
        (erlang:get({TouchScreenFactory, '$class'})):setMultiTouch(TouchScreenFactory, (erlang:get({This, '$class'})):isMultiTouch(This, Activity)),
        (erlang:get({TouchScreenFactory, '$class'})):setMultiTouchDistinct(TouchScreenFactory, (erlang:get({This, '$class'})):isMultiTouchDistinct(This, Activity)),
        (erlang:get({TouchScreenTypeFactory, '$class'})):update(TouchScreenTypeFactory, Activity),
        CommonStrings = 'CommonStrings':getInstance(),
        'PreLogUtil':put((erlang:get({TouchScreenFactory, '$class'})):toString(TouchScreenFactory), This, erlang:get({CommonStrings, 'PROCESS'})).

isTouch(This, Activity) ->
        (erlang:get({This, '$class'})):isFeature(This, Activity, erlang:get({This, 'FEATURE_TOUCHSCREEN'})).

isMultiTouch(This, Activity) ->
        (erlang:get({This, '$class'})):isFeature(This, Activity, erlang:get({This, 'FEATURE_TOUCHSCREEN_MULTITOUCH'})).

isMultiTouchDistinct(This, Activity) ->
        (erlang:get({This, '$class'})):isFeature(This, Activity, erlang:get({This, 'FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT'})).

isFeature(This, Activity, Property) when (is_list(Property) orelse Property =:= undefined) ->
        (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):hasSystemFeature(Target_N66730, Property) end)((erlang:get({Activity, '$class'})):getPackageManager(Activity));
isFeature(This, Argument1, Argument2) ->
    'ActivityFractureUtilAPI1':isFeature(This, Argument1, Argument2).

