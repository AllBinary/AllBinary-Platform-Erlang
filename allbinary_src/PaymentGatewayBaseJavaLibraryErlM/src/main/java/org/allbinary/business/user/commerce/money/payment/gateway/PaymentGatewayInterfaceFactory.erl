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
% package org.allbinary.business.user.commerce.money.payment.gateway
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayInterfaceFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaymentGatewayInterfaceFactoryInterface
-allbinary_implements(['PaymentGatewayInterfaceFactoryInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, HttpServletRequest) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            case (fun(Target_N66111) -> (get({Target_N66111, '$class'})):contains(Target_N66111, get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Getting", This, get({CommonStrings, 'GET_INSTANCE'}));
                false -> ok
            end,
            throw({'$return', (get({This, '$class'})):getInstance(This, (fun(Target_N66234) -> (get({Target_N66234, '$class'})):toHashMap(Target_N66234) end)('RequestParams':new(HttpServletRequest)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66283) -> (get({Target_N66283, '$class'})):contains(Target_N66283, get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "getInstance(HttpServletRequest)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(BasicPaymentType paymentType) has the same guards as an earlier clause

% unreachable Java overload getInstance(HashMap hashMap) has the same guards as an earlier clause
.

% throws Exception
getInstance__LHttpServletRequest_2(This, HttpServletRequest) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            case (fun(Target_N66111) -> (get({Target_N66111, '$class'})):contains(Target_N66111, get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Getting", This, get({CommonStrings, 'GET_INSTANCE'}));
                false -> ok
            end,
            throw({'$return', (get({This, '$class'})):getInstance(This, (fun(Target_N66234) -> (get({Target_N66234, '$class'})):toHashMap(Target_N66234) end)('RequestParams':new(HttpServletRequest)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66283) -> (get({Target_N66283, '$class'})):contains(Target_N66283, get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "getInstance(HttpServletRequest)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance__LBasicPaymentType_2(This, PaymentType) ->
        HashMap = (fun(Target_N66505) -> (get({Target_N66505, '$class'})):createHashMap(Target_N66505) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, (fun(Target_N66565) -> (get({Target_N66565, '$class'})):toString(Target_N66565) end)(get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (get({PaymentType, '$class'})):getName(PaymentType)),
        (get({This, '$class'})):getInstance(This, HashMap).

% throws Exception
getInstance__LHashMap_2(This, HashMap) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            GatewayName = (get({HashMap, '$class'})):get(HashMap, (fun(Target_N66784) -> (get({Target_N66784, '$class'})):toString(Target_N66784) end)(get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))),
            PaymentType = (fun(Target_N66846) -> (get({Target_N66846, '$class'})):get(Target_N66846, GatewayName) end)('BasicPaymentTypeUtil':getInstance()),
            case (fun(Target_N66900) -> (get({Target_N66900, '$class'})):contains(Target_N66900, get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Getting PaymentGatewayInterface for PaymentType: ", (get({PaymentType, '$class'})):getName(PaymentType)]), " with: "]), HashMap]), This, get({CommonStrings, 'GET_INSTANCE'}));
                false -> ok
            end,
            PaymentGatewayInterfaceFactoryInterface = (get({PaymentType, '$class'})):getPaymentGatewayInterfaceFactoryInterface(PaymentType),
            throw({'$return', (get({PaymentGatewayInterfaceFactoryInterface, '$class'})):getInstance(PaymentGatewayInterfaceFactoryInterface, HashMap)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67140) -> (get({Target_N67140, '$class'})):contains(Target_N67140, get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'GET_INSTANCE'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



