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
% import android.app.Activity
% import android.content.res.Configuration
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.PreLogUtil

-module('TouchScreenTypeFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TouchScreenTypeFactory':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TouchScreenTypeFactory', instance)).

update(This, Activity) ->
        CommonStrings = 'CommonStrings':getInstance(),
        TouchScreenFactory = 'TouchScreenFactory':getInstance(),
        TouchScreenTypesFactory = 'TouchScreenTypesFactory':getInstance(),
        Configuration = (fun(Target_N65970) -> (erlang:get({Target_N65970, '$class'})):getConfiguration(Target_N65970) end)((erlang:get({Activity, '$class'})):getResources(Activity)),
        TouchScreen = erlang:get({Configuration, touchscreen}),
        case (TouchScreen =:= erlang:get(allbinary_java:static_key('Configuration', 'TOUCHSCREEN_FINGER'))) of
            true ->
            (erlang:get({TouchScreenFactory, '$class'})):setTouchScreenType(TouchScreenFactory, erlang:get({TouchScreenTypesFactory, 'FINGER'})),
            case (not (erlang:get({TouchScreenFactory, '$class'})):isTouch(TouchScreenFactory)) of
                true ->
                'PreLogUtil':put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", This, erlang:get({CommonStrings, 'PROCESS'})),
                (erlang:get({TouchScreenFactory, '$class'})):setTouch(TouchScreenFactory, true);
                false -> ok
            end;
            false ->
            case (TouchScreen =:= erlang:get(allbinary_java:static_key('Configuration', 'TOUCHSCREEN_STYLUS'))) of
            true ->
            (erlang:get({TouchScreenFactory, '$class'})):setTouchScreenType(TouchScreenFactory, erlang:get({TouchScreenTypesFactory, 'STYLUS'})),
            case (not (erlang:get({TouchScreenFactory, '$class'})):isTouch(TouchScreenFactory)) of
                true ->
                'PreLogUtil':put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", This, erlang:get({CommonStrings, 'PROCESS'})),
                (erlang:get({TouchScreenFactory, '$class'})):setTouch(TouchScreenFactory, true);
                false -> ok
            end;
            false ->
            case (TouchScreen =:= erlang:get(allbinary_java:static_key('Configuration', 'TOUCHSCREEN_NOTOUCH'))) of
            true ->
            (erlang:get({TouchScreenFactory, '$class'})):setTouchScreenType(TouchScreenFactory, erlang:get({TouchScreenTypesFactory, 'NOTOUCH'}));
            false ->
            case (TouchScreen =:= erlang:get(allbinary_java:static_key('Configuration', 'TOUCHSCREEN_UNDEFINED'))) of
            true ->
            (erlang:get({TouchScreenFactory, '$class'})):setTouchScreenType(TouchScreenFactory, erlang:get({TouchScreenTypesFactory, 'UNDEFINED'}));
            false -> ok
        end
        end
        end
        end.

