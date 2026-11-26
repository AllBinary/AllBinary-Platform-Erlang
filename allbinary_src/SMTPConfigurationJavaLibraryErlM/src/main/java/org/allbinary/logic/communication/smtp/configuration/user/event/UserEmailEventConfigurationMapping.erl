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

-module('UserEmailEventConfigurationMapping').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, userEmailEventConfigurationInterface, undefined),
    ok.


new(UserEmailEventConfigurationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserEmailEventConfigurationInterface),
    This.

'$init'(This, UserEmailEventConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, userEmailEventConfigurationInterface}, UserEmailEventConfigurationInterface).

toHashMap(This) ->
        HashMap = (fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):createHashMap(Target_N65858) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')), (fun(Target_N65934) -> (erlang:get({Target_N65934, '$class'})):getName(Target_N65934) end)(erlang:get({This, userEmailEventConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')), (fun(Target_N65992) -> (erlang:get({Target_N65992, '$class'})):getEventListenerClassPath(Target_N65992) end)(erlang:get({This, userEmailEventConfigurationInterface}))),
        HashMap.

% throws Exception
getKey(This) ->
        erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')).

% throws Exception
toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):getName(Target_N66176) end)(erlang:get({This, userEmailEventConfigurationInterface}))),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):getEventListenerClassPath(Target_N66218) end)(erlang:get({This, userEmailEventConfigurationInterface}))),
        Vector.

