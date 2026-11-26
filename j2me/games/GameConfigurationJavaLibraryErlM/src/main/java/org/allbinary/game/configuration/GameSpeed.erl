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
% package org.allbinary.game.configuration

-module('GameSpeed').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameSpeed':new()),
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


getSpeed(This) ->
        SpeedGameConfiguration = erlang:get({'GameConfigurationCentral':getInstance(), 'SPEED'}),
        ((((fun(Target_N65703) -> (erlang:get({Target_N65703, '$class'})):intValue(Target_N65703) end)((erlang:get({SpeedGameConfiguration, '$class'})):getMaxValue(SpeedGameConfiguration)) - (fun(Target_N65727) -> (erlang:get({Target_N65727, '$class'})):intValue(Target_N65727) end)((erlang:get({SpeedGameConfiguration, '$class'})):getValue(SpeedGameConfiguration))) + 1)).

getDelay(This) ->
        SpeedGameConfiguration = erlang:get({'GameConfigurationCentral':getInstance(), 'SPEED'}),
        (19 * (((fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):intValue(Target_N65858) end)((erlang:get({SpeedGameConfiguration, '$class'})):getMaxValue(SpeedGameConfiguration)) - (fun(Target_N65882) -> (erlang:get({Target_N65882, '$class'})):intValue(Target_N65882) end)((erlang:get({SpeedGameConfiguration, '$class'})):getValue(SpeedGameConfiguration))))).

getInstance() ->
        erlang:get(allbinary_java:static_key('GameSpeed', instance)).

