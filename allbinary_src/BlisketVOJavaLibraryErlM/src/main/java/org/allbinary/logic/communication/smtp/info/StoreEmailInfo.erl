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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(StoreFrontInterface, Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface, Subject, TextBody),
    This.

'$init'(This, StoreFrontInterface, Subject, TextBody) when (is_list(Subject) orelse Subject =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined) ->
        'BasicEmailInfo':'$init'(This, Subject, TextBody),
        init_fields(This),
        case (fun(Target_N65989) -> (get({Target_N65989, '$class'})):contains(Target_N65989, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({CommonStrings, 'START'}), This, get({CommonStrings, 'CONSTRUCTOR'}));
            false -> ok
        end,
        put({This, storeFrontInterface}, StoreFrontInterface),
        (get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        ContextConfigurationInterface = (get({get({This, storeFrontInterface}), '$class'})):getContextConfigurationInterface(get({This, storeFrontInterface})),
        EmailServerConfigurationInterface = (get({ContextConfigurationInterface, '$class'})):getEmailServerConfigurationInterface(ContextConfigurationInterface),
        (get({This, '$class'})):setEmailServerConfigurationInterface(This, EmailServerConfigurationInterface).

