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
% package org.allbinary.logic.communication.smtp.info
% import org.allbinary.business.context.configuration.ContextConfigurationInterface
% import org.allbinary.business.user.modules.admin.configuration.AdminConfiguration
% import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdminEmailInfo').
-allbinary_package('org.allbinary.logic.communication.smtp.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEmailInfo']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEmailInfo', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Subject, TextBody),
    This.

'$init'(This, Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
        'BasicEmailInfo':'$init'(This, Subject, TextBody),
        init_fields(This),
        case (fun(Target_N66009) -> (erlang:get({Target_N66009, '$class'})):contains(Target_N66009, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):putF(Target_N66118, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        AdminConfigurationInterface = 'AdminConfiguration':new(),
        ContextConfigurationInterface = (erlang:get({AdminConfigurationInterface, '$class'})):getContextConfigurationInterface(AdminConfigurationInterface),
        EmailServerConfigurationInterface = (erlang:get({ContextConfigurationInterface, '$class'})):getEmailServerConfigurationInterface(ContextConfigurationInterface),
        (erlang:get({This, '$class'})):setEmailServerConfigurationInterface(This, EmailServerConfigurationInterface).

