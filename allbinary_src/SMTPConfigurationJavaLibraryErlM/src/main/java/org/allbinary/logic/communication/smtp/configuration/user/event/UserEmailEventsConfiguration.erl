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
% import org.allbinary.business.user.UserInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserEmailEventsConfiguration').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.user.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserEmailEventsConfigurationInterface
-allbinary_implements(['UserEmailEventsConfigurationInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, emailEventHashMap, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, emailEventHashMap}, (fun(Target_N66209) -> (erlang:get({Target_N66209, '$class'})):createHashMap(Target_N66209) end)('StdUtil':getInstance())),
        case (fun(Target_N66238) -> (erlang:get({Target_N66238, '$class'})):contains(Target_N66238, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):putF(Target_N66297, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, " Constructor") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getEventConfigurationHashMap(This) ->
        erlang:get({This, emailEventHashMap}).

addUserEmailEventConfiguration(This, UserEmailEventConfigurationInterface) ->
        case (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):contains(Target_N66422, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):putF(Target_N66481, allbinary_java:string_concat(["Adding: ", (erlang:get({UserEmailEventConfigurationInterface, '$class'})):log(UserEmailEventConfigurationInterface)]), This, "addUserEmailEventConfiguration") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):put(Target_N66542, (erlang:get({UserEmailEventConfigurationInterface, '$class'})):getName(UserEmailEventConfigurationInterface), UserEmailEventConfigurationInterface) end)(erlang:get({This, emailEventHashMap})).

% throws Exception
getEventListener(This, AbeClientInformation, UserEmailEventNameData, UserInterface) ->
        UserEmailEventConfigurationInterface = (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):get(Target_N66655, (erlang:get({UserEmailEventNameData, '$class'})):toString(UserEmailEventNameData)) end)(erlang:get({This, emailEventHashMap})),
        'UserEmailEventListenerFactory':getInstance(AbeClientInformation, UserEmailEventConfigurationInterface, UserInterface).

