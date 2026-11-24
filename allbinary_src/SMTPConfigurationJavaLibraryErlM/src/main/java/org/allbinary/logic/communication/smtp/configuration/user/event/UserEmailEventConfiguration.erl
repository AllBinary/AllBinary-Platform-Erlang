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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, eventListenerClassPath, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (get({This, '$class'})):setName(This, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (get({This, '$class'})):setEventListenerClassPath(This, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (fun(Target_N65998) -> (get({Target_N65998, '$class'})):contains(Target_N65998, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "New", This, " Constructor");
            false -> ok
        end.

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        (get({This, '$class'})):setName(This, (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('UserEmailEventConfigurationData', 'NAME')))),
        (get({This, '$class'})):setEventListenerClassPath(This, (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')))),
        case (fun(Target_N66249) -> (get({Target_N66249, '$class'})):contains(Target_N66249, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Log: ", (get({This, '$class'})):log(This)]), This, " Constructor");
            false -> ok
        end.

getName(This) ->
        get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        put({This, name}, Name).

getEventListenerClassPath(This) ->
        get({This, eventListenerClassPath}).

setEventListenerClassPath(This, EventListenerClassPath) when (is_list(EventListenerClassPath) orelse EventListenerClassPath =:= undefined) ->
        put({This, eventListenerClassPath}, EventListenerClassPath).

log(This) ->
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nUser Email Event Log Info:", "\nName: "]), (get({This, '$class'})):getName(This)]), "\nEventListenerClassPath: "]), (get({This, '$class'})):getEventListenerClassPath(This)]).

