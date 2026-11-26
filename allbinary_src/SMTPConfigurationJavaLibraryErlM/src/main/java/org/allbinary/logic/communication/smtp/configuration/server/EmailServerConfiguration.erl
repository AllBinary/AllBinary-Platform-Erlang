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
% package org.allbinary.logic.communication.smtp.configuration.server
% import java.util.HashMap
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EmailServerConfiguration').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.server').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements EmailServerConfigurationInterface
-allbinary_implements(['EmailServerConfigurationInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, accountName, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, smtpServer, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):contains(Target_N65960, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):putF(Target_N66069, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setSmtpServer(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        case (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):contains(Target_N66197, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):putF(Target_N66306, erlang:get({CommonStrings, 'START'}), This, "EmailServerConfiguration(HashMap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setAccountName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'ACCOUNT')))),
        (erlang:get({This, '$class'})):setPassword(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'PASSWORD')))),
        (erlang:get({This, '$class'})):setSmtpServer(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'SERVER')))),
        (erlang:get({This, '$class'})):log(This).

new(Account, Password, Server) when (is_list(Account) orelse Account =:= undefined), (is_list(Password) orelse Password =:= undefined), (is_list(Server) orelse Server =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Account, Password, Server),
    This.

'$init'(This, Account, Password, Server) when (is_list(Account) orelse Account =:= undefined), (is_list(Password) orelse Password =:= undefined), (is_list(Server) orelse Server =:= undefined) ->
    init_fields(This),
        case (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):contains(Target_N66610, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):putF(Target_N66719, erlang:get({CommonStrings, 'START'}), This, "EmailServerConfiguration(HashMap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setAccountName(This, Account),
        (erlang:get({This, '$class'})):setPassword(This, Password),
        (erlang:get({This, '$class'})):setSmtpServer(This, Server),
        (erlang:get({This, '$class'})):log(This).

setSmtpServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, smtpServer}, Value).

getSmtpServer(This) ->
        erlang:get({This, smtpServer}).

getAccountName(This) ->
        erlang:get({This, accountName}).

setAccountName(This, AccountName) when (is_list(AccountName) orelse AccountName =:= undefined) ->
        erlang:put({This, accountName}, AccountName).

getPassword(This) ->
        erlang:get({This, password}).

setPassword(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
        erlang:put({This, password}, Password).

log(This) ->
        case (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):contains(Target_N67294, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67353) -> (erlang:get({Target_N67353, '$class'})):putF(Target_N67353, (erlang:get({This, '$class'})):toString(This), This, "EmailServerConfiguration") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

toString(This) ->
        allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Email Server Configuration:\n", "Smtp Server: \n"]), (erlang:get({This, '$class'})):getSmtpServer(This)]), "\nAccount Name: "]), (erlang:get({This, '$class'})):getAccountName(This)]), "\nPassword: "]), (erlang:get({This, '$class'})):getPassword(This)]).

