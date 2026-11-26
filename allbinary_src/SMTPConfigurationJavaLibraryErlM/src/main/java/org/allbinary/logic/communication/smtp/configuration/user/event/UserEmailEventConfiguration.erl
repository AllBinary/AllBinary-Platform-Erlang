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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailEventConfiguration').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserEmailEventConfigurationInterface
-allbinary_implements(['UserEmailEventConfigurationInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, eventListenerClassPath, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (erlang:get({This, '$class'})):setEventListenerClassPath(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):contains(Target_N65998, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):putF(Target_N66057, "New", This, " Constructor") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')))),
        (erlang:get({This, '$class'})):setEventListenerClassPath(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')))),
        case (fun(Target_N66249) -> (erlang:get({Target_N66249, '$class'})):contains(Target_N66249, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):putF(Target_N66308, allbinary_java:string_concat(["Log: ", (erlang:get({This, '$class'})):log(This)]), This, " Constructor") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getEventListenerClassPath(This) ->
        erlang:get({This, eventListenerClassPath}).

setEventListenerClassPath(This, EventListenerClassPath) when (is_list(EventListenerClassPath) orelse EventListenerClassPath =:= undefined) ->
        erlang:put({This, eventListenerClassPath}, EventListenerClassPath).

log(This) ->
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nUser Email Event Log Info:", "\nName: "]), (erlang:get({This, '$class'})):getName(This)]), "\nEventListenerClassPath: "]), (erlang:get({This, '$class'})):getEventListenerClassPath(This)]).

