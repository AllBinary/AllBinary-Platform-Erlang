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
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.http.HttpSession
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.inventory.basket.Basket
% import org.allbinary.business.user.commerce.inventory.order.Order
% import org.allbinary.business.user.commerce.inventory.order.OrderInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleB
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.globals.GLOBALS2

-module('WeblisketSession').
-allbinary_package('org.allbinary.logic.communication.http.request.session').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WeblisketSessionInterface
-allbinary_implements(['WeblisketSessionInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, session, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(PageContext, 'HttpServletRequest')), '$ctor_N66371'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66264} -> apply(?MODULE, AllBinaryCtor_N66264, [This, HashMap, PageContext]);
        false ->
        '$init'(This, HashMap, (erlang:get({PageContext, '$class'})):getRequest(PageContext))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66371'(This, HashMap, HttpServletRequest) ->
    init_fields(This),
        PropertiesHashMap = HashMap,
        Request = HttpServletRequest,
        erlang:put({This, session}, (erlang:get({Request, '$class'})):getSession(Request, true)),
        case ((erlang:get({This, '$class'})):getStoreName(This) =:= undefined) of
            true ->
            (erlang:get({This, '$class'})):setStoreName(This, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})));
            false -> ok
        end.


getId(This) ->
        (fun(Target_N66661) -> (erlang:get({Target_N66661, '$class'})):getId(Target_N66661) end)(erlang:get({This, session})).

setPassword(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
        (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):setAttribute(Target_N66718, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD')), Password) end)(erlang:get({This, session})).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        (fun(Target_N66813) -> (erlang:get({Target_N66813, '$class'})):setAttribute(Target_N66813, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName) end)(erlang:get({This, session})).

setPaymentMethod(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66908) -> (erlang:get({Target_N66908, '$class'})):setAttribute(Target_N66908, (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):toString(Target_N66928) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), Value) end)(erlang:get({This, session})).

setAuthenticated(This) ->
        (fun(Target_N67011) -> (erlang:get({Target_N67011, '$class'})):setAttribute(Target_N67011, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED')), erlang:get({'BooleanFactory':getInstance(), 'TRUE_STRING'})) end)(erlang:get({This, session})).

setRole(This, ARole) ->
        (fun(Target_N67102) -> (erlang:get({Target_N67102, '$class'})):setAttribute(Target_N67102, (fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):toString(Target_N67122) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), ARole) end)(erlang:get({This, session})).

setAttempts(This, Value) ->
        (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):setAttribute(Target_N67205, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'ATTEMPTS')), Value) end)(erlang:get({This, session})).

setTimeout(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N67300) -> (erlang:get({Target_N67300, '$class'})):setAttribute(Target_N67300, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT')), Value) end)(erlang:get({This, session})).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):setAttribute(Target_N67395, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), Value) end)(erlang:get({This, session})).

getWebAppPath(This) ->
        (fun(Target_N67501) -> (erlang:get({Target_N67501, '$class'})):getAttribute(Target_N67501, erlang:get(allbinary_java:static_key('GLOBALS2', 'WEBAPPPATH'))) end)(erlang:get({This, session})).

getUserName(This) ->
        (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):getAttribute(Target_N67585, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, session})).

getPassword(This) ->
        (fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):getAttribute(Target_N67669, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))) end)(erlang:get({This, session})).

getPaymentMethod(This) ->
        (fun(Target_N67753) -> (erlang:get({Target_N67753, '$class'})):getAttribute(Target_N67753, (fun(Target_N67773) -> (erlang:get({Target_N67773, '$class'})):toString(Target_N67773) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))) end)(erlang:get({This, session})).

getAuthentication(This) ->
        (fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):getAttribute(Target_N67845, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED'))) end)(erlang:get({This, session})).

getAttempts(This) ->
        (fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):getAttribute(Target_N67929, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'ATTEMPTS'))) end)(erlang:get({This, session})).

getTimeout(This) ->
        (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):getAttribute(Target_N68013, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT'))) end)(erlang:get({This, session})).

getStoreName(This) ->
        (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):getAttribute(Target_N68097, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)(erlang:get({This, session})).

% throws Exception
getRole(This) ->
        try
        UserRole = (fun(Target_N68197) -> (erlang:get({Target_N68197, '$class'})):getAttribute(Target_N68197, (fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):toString(Target_N68217) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)(erlang:get({This, session})),
        case (UserRole =/= undefined) of
            true ->
            throw({'$return', 'UserRoleB':getRole((fun(Target_N68330) -> (erlang:get({Target_N68330, '$class'})):getRole(Target_N68330) end)((erlang:get({UserRole, '$class'})):getBasicUserRole(UserRole)))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getOrder(This) ->
        try
        StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({This, '$class'})):getStoreName(This)),
        BasketName = (erlang:get({StoreFrontInterface, '$class'})):getBasketName(StoreFrontInterface),
        case (not (fun(Target_N68508) -> (erlang:get({Target_N68508, '$class'})):isEmpty(Target_N68508, BasketName) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({local, ?MODULE, 'N68393', orderInterface}, (fun(Target_N68593) -> (erlang:get({Target_N68593, '$class'})):getAttribute(Target_N68593, BasketName) end)(erlang:get({This, session}))),
            case (erlang:get({local, ?MODULE, 'N68393', orderInterface}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68393', orderInterface}, 'Order':new('Basket':new()));
                false -> ok
            end,
            (fun(Target_N68734) -> (erlang:get({Target_N68734, '$class'})):setAttribute(Target_N68734, BasketName, erlang:get({local, ?MODULE, 'N68393', orderInterface})) end)(erlang:get({This, session})),
            throw({'$return', erlang:get({local, ?MODULE, 'N68393', orderInterface})});
            false ->
            erlang:error({'Exception', "Basket Name Not Found"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setAuthenticated(This, Value) when is_boolean(Value) ->
        (fun(Target_N68836) -> (erlang:get({Target_N68836, '$class'})):setAttribute(Target_N68836, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED')), erlang:get({'BooleanFactory':getInstance(), 'FALSE_STRING'})) end)(erlang:get({This, session})).

clear(This) ->
        (fun(Target_N68947) -> (erlang:get({Target_N68947, '$class'})):removeAttribute(Target_N68947, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'AUTHENTICATED'))) end)(erlang:get({This, session})),
        (fun(Target_N68989) -> (erlang:get({Target_N68989, '$class'})):removeAttribute(Target_N68989, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'TIMEOUT'))) end)(erlang:get({This, session})),
        (fun(Target_N69031) -> (erlang:get({Target_N69031, '$class'})):removeAttribute(Target_N69031, (fun(Target_N69051) -> (erlang:get({Target_N69051, '$class'})):toString(Target_N69051) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)(erlang:get({This, session})),
        (fun(Target_N69081) -> (erlang:get({Target_N69081, '$class'})):removeAttribute(Target_N69081, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, session})).

getCreationTime(This) ->
        (fun(Target_N69148) -> (erlang:get({Target_N69148, '$class'})):getCreationTime(Target_N69148) end)(erlang:get({This, session})).

getLastAccessedTime(This) ->
        (fun(Target_N69201) -> (erlang:get({Target_N69201, '$class'})):getLastAccessedTime(Target_N69201) end)(erlang:get({This, session})).

removeBasket(This) ->
        StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({This, '$class'})):getStoreName(This)),
        BasketName = (erlang:get({StoreFrontInterface, '$class'})):getBasketName(StoreFrontInterface),
        case (not (fun(Target_N69354) -> (erlang:get({Target_N69354, '$class'})):isEmpty(Target_N69354, BasketName) end)('StringValidationUtil':getInstance())) of
            true ->
            (fun(Target_N69398) -> (erlang:get({Target_N69398, '$class'})):removeAttribute(Target_N69398, BasketName) end)(erlang:get({This, session}));
            false -> ok
        end.

