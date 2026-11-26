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
% package org.allbinary.media
% import android.content.Context
% import android.os.Vibrator
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.game.configuration.GameConfigurationCentral

-module('AllBinaryVibration').
-allbinary_package('org.allbinary.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryVibrationME']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryVibrationME', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'VIBRATION'}, erlang:get(allbinary_java:static_key('AllBinaryNoVibration', 'NO_VIBRATION'))),
    ok.

init_fields(This) ->
    erlang:put({This, vibrator}, (fun(Target_N65761) -> (erlang:get({Target_N65761, '$class'})):getSystemService(Target_N65761, erlang:get(allbinary_java:static_key('Context', 'VIBRATOR_SERVICE'))) end)((fun(Target_N65768) -> (erlang:get({Target_N65768, '$class'})):getContext(Target_N65768) end)('ResourceUtil':getInstance()))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AllBinaryVibrationME':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('AllBinaryVibration', 'VIBRATION')).

init() ->
        case ((fun(Target_N65927) -> (erlang:get({Target_N65927, '$class'})):intValue(Target_N65927) end)((fun(Target_N65934) -> (erlang:get({Target_N65934, '$class'})):getValue(Target_N65934) end)(erlang:get({'GameConfigurationCentral':getInstance(), 'VIBRATION'}))) =:= 0) of
            true ->
            erlang:put(allbinary_java:static_key('AllBinaryVibration', 'VIBRATION'), erlang:get(allbinary_java:static_key('AllBinaryNoVibration', 'NO_VIBRATION')));
            false ->
            erlang:put(allbinary_java:static_key('AllBinaryVibration', 'VIBRATION'), 'AllBinaryVibration':new())
        end.

vibrate(This, Duration, Type, Volume) when is_integer(Duration), is_integer(Type), is_integer(Volume) ->
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):vibrate(Target_N66097, Duration) end)(erlang:get({This, vibrator}));
vibrate(This, Argument1, Argument2, Argument3) ->
    'AllBinaryVibrationME':vibrate(This, Argument1, Argument2, Argument3).

