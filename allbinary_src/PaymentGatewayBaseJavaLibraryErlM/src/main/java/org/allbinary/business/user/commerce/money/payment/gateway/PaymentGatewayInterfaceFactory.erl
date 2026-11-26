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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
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
            case (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):contains(Target_N66111, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):putF(Target_N66170, "Getting", This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', (erlang:get({This, '$class'})):getInstance(This, (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):toHashMap(Target_N66234) end)('RequestParams':new(HttpServletRequest)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):contains(Target_N66283, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):put(Target_N66342, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getInstance(HttpServletRequest)", E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):contains(Target_N66111, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):putF(Target_N66170, "Getting", This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', (erlang:get({This, '$class'})):getInstance(This, (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):toHashMap(Target_N66234) end)('RequestParams':new(HttpServletRequest)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):contains(Target_N66283, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):put(Target_N66342, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getInstance(HttpServletRequest)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance__LBasicPaymentType_2(This, PaymentType) ->
        HashMap = (fun(Target_N66505) -> (erlang:get({Target_N66505, '$class'})):createHashMap(Target_N66505) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):toString(Target_N66565) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (erlang:get({PaymentType, '$class'})):getName(PaymentType)),
        (erlang:get({This, '$class'})):getInstance(This, HashMap).

% throws Exception
getInstance__LHashMap_2(This, HashMap) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            GatewayName = (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):toString(Target_N66784) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))),
            PaymentType = (fun(Target_N66846) -> (erlang:get({Target_N66846, '$class'})):get(Target_N66846, GatewayName) end)('BasicPaymentTypeUtil':getInstance()),
            case (fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):contains(Target_N66900, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):putF(Target_N66959, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Getting PaymentGatewayInterface for PaymentType: ", (erlang:get({PaymentType, '$class'})):getName(PaymentType)]), " with: "]), HashMap]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            PaymentGatewayInterfaceFactoryInterface = (erlang:get({PaymentType, '$class'})):getPaymentGatewayInterfaceFactoryInterface(PaymentType),
            throw({'$return', (erlang:get({PaymentGatewayInterfaceFactoryInterface, '$class'})):getInstance(PaymentGatewayInterfaceFactoryInterface, HashMap)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):contains(Target_N67140, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):put(Target_N67199, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



