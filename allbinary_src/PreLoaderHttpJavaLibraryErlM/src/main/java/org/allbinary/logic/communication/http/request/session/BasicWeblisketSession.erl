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
% package org.allbinary.logic.communication.http.request.session
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.http.HttpSession
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.role.BasicUserRole
% import org.allbinary.business.user.role.BasicUserRoleData
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.globals.GLOBALS2

-module('BasicWeblisketSession').
-allbinary_package('org.allbinary.logic.communication.http.request.session').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, session, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    ok.


new(PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PageContext),
    This.

'$init'(This, PageContext) ->
    init_fields(This),
        erlang:put({This, pageContext}, PageContext),
        Request = (erlang:get({PageContext, '$class'})):getRequest(PageContext),
        erlang:put({This, session}, (erlang:get({Request, '$class'})):getSession(Request, true)).

setRole(This, ARole) ->
        (fun(Target_N66174) -> (erlang:get({Target_N66174, '$class'})):setAttribute(Target_N66174, (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):toString(Target_N66194) end)(erlang:get(allbinary_java:static_key('BasicUserRoleData', 'NAME'))), ARole) end)(erlang:get({This, session})).

getRole(This) ->
        (fun(Target_N66280) -> (erlang:get({Target_N66280, '$class'})):getAttribute(Target_N66280, (fun(Target_N66300) -> (erlang:get({Target_N66300, '$class'})):toString(Target_N66300) end)(erlang:get(allbinary_java:static_key('BasicUserRoleData', 'NAME')))) end)(erlang:get({This, session})).

setPassword(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
        (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):setAttribute(Target_N66369, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD')), Password) end)(erlang:get({This, session})).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):setAttribute(Target_N66464, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName) end)(erlang:get({This, session})).

setPaymentMethod(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):setAttribute(Target_N66559, (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):toString(Target_N66579) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), Value) end)(erlang:get({This, session})).

setAuthenticated(This) ->
        (fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):setAttribute(Target_N66662, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED')), erlang:get({'BooleanFactory':getInstance(), 'TRUE_STRING'})) end)(erlang:get({This, session})).

setAttempts(This, Value) ->
        (fun(Target_N66753) -> (erlang:get({Target_N66753, '$class'})):setAttribute(Target_N66753, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'ATTEMPTS')), Value) end)(erlang:get({This, session})).

setTimeout(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):setAttribute(Target_N66848, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT')), Value) end)(erlang:get({This, session})).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):setAttribute(Target_N66943, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), Value) end)(erlang:get({This, session})).

getWebAppPath(This) ->
        (fun(Target_N67049) -> (erlang:get({Target_N67049, '$class'})):getAttribute(Target_N67049, erlang:get(allbinary_java:static_key('GLOBALS2', 'WEBAPPPATH'))) end)(erlang:get({This, session})).

getUserName(This) ->
        (fun(Target_N67133) -> (erlang:get({Target_N67133, '$class'})):getAttribute(Target_N67133, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, session})).

getPassword(This) ->
        (fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):getAttribute(Target_N67217, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))) end)(erlang:get({This, session})).

getPaymentMethod(This) ->
        (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):getAttribute(Target_N67301, (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):toString(Target_N67321) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))) end)(erlang:get({This, session})).

getAuthentication(This) ->
        (fun(Target_N67393) -> (erlang:get({Target_N67393, '$class'})):getAttribute(Target_N67393, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED'))) end)(erlang:get({This, session})).

getAttempts(This) ->
        (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):getAttribute(Target_N67477, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'ATTEMPTS'))) end)(erlang:get({This, session})).

getTimeout(This) ->
        (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):getAttribute(Target_N67561, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT'))) end)(erlang:get({This, session})).

getStoreName(This) ->
        (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):getAttribute(Target_N67645, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)(erlang:get({This, session})).

setAuthenticated(This, Value) when is_boolean(Value) ->
        (fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):setAttribute(Target_N67734, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED')), erlang:get({'BooleanFactory':getInstance(), 'FALSE_STRING'})) end)(erlang:get({This, session})).

clear(This) ->
        (fun(Target_N67841) -> (erlang:get({Target_N67841, '$class'})):removeAttribute(Target_N67841, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED'))) end)(erlang:get({This, session})),
        (fun(Target_N67883) -> (erlang:get({Target_N67883, '$class'})):removeAttribute(Target_N67883, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT'))) end)(erlang:get({This, session})),
        (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):removeAttribute(Target_N67925, (fun(Target_N67945) -> (erlang:get({Target_N67945, '$class'})):toString(Target_N67945) end)(erlang:get(allbinary_java:static_key('BasicUserRoleData', 'NAME')))) end)(erlang:get({This, session})),
        (fun(Target_N67975) -> (erlang:get({Target_N67975, '$class'})):removeAttribute(Target_N67975, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, session})).

getCreationTime(This) ->
        (fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):getCreationTime(Target_N68042) end)(erlang:get({This, session})).

getLastAccessedTime(This) ->
        LastAccessedTime = (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):getLastAccessedTime(Target_N68103) end)(erlang:get({This, session})),
        LastAccessedTime.

