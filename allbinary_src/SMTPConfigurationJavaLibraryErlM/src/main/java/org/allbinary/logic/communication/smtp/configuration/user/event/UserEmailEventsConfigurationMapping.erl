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
% package org.allbinary.logic.communication.smtp.configuration.user.event
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.StdUtil

-module('UserEmailEventsConfigurationMapping').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, userEmailEventsConfigurationInterface, undefined),
    ok.


new(UserEmailEventsConfigurationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserEmailEventsConfigurationInterface),
    This.

'$init'(This, UserEmailEventsConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, userEmailEventsConfigurationInterface}, UserEmailEventsConfigurationInterface).

toHashMap(This) ->
        HashMap = (fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):createHashMap(Target_N65858) end)('StdUtil':getInstance()),
        HashMap.

% throws Exception
getKey(This) ->
        erlang:get(allbinary_java:static_key('UserEmailEventsConfigurationData', 'NAME')).

% throws Exception
toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        Vector.

