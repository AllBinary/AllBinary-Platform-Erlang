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
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreEmailInfo').
-allbinary_package('org.allbinary.logic.communication.smtp.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEmailInfo']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEmailInfo', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(StoreFrontInterface, Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface, Subject, TextBody),
    This.

'$init'(This, StoreFrontInterface, Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
        'BasicEmailInfo':'$init'(This, Subject, TextBody),
        init_fields(This),
        case (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):contains(Target_N65989, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):putF(Target_N66098, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, storeFrontInterface}, StoreFrontInterface),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        ContextConfigurationInterface = (fun(Target_N66300) -> (erlang:get({Target_N66300, '$class'})):getContextConfigurationInterface(Target_N66300) end)(erlang:get({This, storeFrontInterface})),
        EmailServerConfigurationInterface = (erlang:get({ContextConfigurationInterface, '$class'})):getEmailServerConfigurationInterface(ContextConfigurationInterface),
        (erlang:get({This, '$class'})):setEmailServerConfigurationInterface(This, EmailServerConfigurationInterface).

