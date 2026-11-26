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
% package org.allbinary.business.user.commerce.money.payment.gateway.transaction
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.basket.Basket
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.payment.Payment
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory
% import org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory
% import org.allbinary.data.generator.OrderIdGenerator
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentTransactionInterfaceRequestFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.transaction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PaymentTransactionInterfaceRequestFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PaymentTransactionInterfaceRequestFactory', instance)).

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
getInstance(This, TransformInfoInterface) ->
        try
        try
            HttpTransformInfoInterface = TransformInfoInterface,
            PageContext = (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface),
            HttpServletRequest = (erlang:get({PageContext, '$class'})):getRequest(PageContext),
            Command = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))),
            case ((Command =/= undefined) andalso ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR'))) =:= 0)) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):generateFromTestData(This, TransformInfoInterface)});
                false ->
                PropertiesHashMap = (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface),
                WeblisketSession = 'WeblisketSession':new(PropertiesHashMap, PageContext),
                StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)),
                Order = (erlang:get({WeblisketSession, '$class'})):getOrder(WeblisketSession),
                OrderId = (erlang:get({Order, '$class'})):getId(Order),
                OrderHistoryEntityInterface = 'OrderHistoryEntityFactory':getInstance(),
                OrderReview = (erlang:get({OrderHistoryEntityInterface, '$class'})):getOrder(OrderHistoryEntityInterface, OrderId),
                OrderPaymentInfo = (erlang:get({OrderReview, '$class'})):getPaymentInfo(OrderReview),
                (erlang:get({OrderPaymentInfo, '$class'})):setTransactionType(OrderPaymentInfo, (fun(Target_N67625) -> (erlang:get({Target_N67625, '$class'})):toString(Target_N67625) end)(erlang:get({'TransactionTypeFactory':getInstance(), 'SALE'}))),
                (erlang:get({OrderPaymentInfo, '$class'})):setTenderType(OrderPaymentInfo, (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):toString(Target_N67680) end)(erlang:get({'TenderTypeFactory':getInstance(), 'CREDITCARD'}))),
                (erlang:get({OrderReview, '$class'})):setPaymentInfo(OrderReview, OrderPaymentInfo),
                case (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):contains(Target_N67749, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67808) -> (erlang:get({Target_N67808, '$class'})):putF(Target_N67808, (erlang:get({OrderReview, '$class'})):getId(OrderReview), This, "getPaymentTransactionInterface()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                PaymentTransactionInterface = (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):getInstance(Target_N67868, OrderReview) end)('PaymentTransactionInterfaceFactory':getInstance()),
                throw({'$return', PaymentTransactionInterface})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):contains(Target_N67990, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68049) -> (erlang:get({Target_N68049, '$class'})):put(Target_N68049, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getPaymentTransactionInterface()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
generateFromTestData(This, TransformInfoInterface) ->
        try
        try
            HttpTransformInfoInterface = TransformInfoInterface,
            PropertiesHashMap = (erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface),
            PageContext = (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface),
            WeblisketSession = 'WeblisketSession':new(PropertiesHashMap, PageContext),
            StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)),
            HttpServletRequest = (erlang:get({PageContext, '$class'})):getRequest(PageContext),
            erlang:put({local, ?MODULE, 'N68196', gatewayName}, (erlang:get({WeblisketSession, '$class'})):getPaymentMethod(WeblisketSession)),
            case (fun(Target_N68578) -> (erlang:get({Target_N68578, '$class'})):isEmpty(Target_N68578, erlang:get({local, ?MODULE, 'N68196', gatewayName})) end)('StringValidationUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N68196', gatewayName}, (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, (fun(Target_N68650) -> (erlang:get({Target_N68650, '$class'})):toString(Target_N68650) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME')))));
                false -> ok
            end,
            TransactionType = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, erlang:get(allbinary_java:static_key('PaymentData', 'TRANSACTIONTYPE'))),
            TenderType = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, erlang:get(allbinary_java:static_key('PaymentData', 'TENDERTYPE'))),
            Payment = 'Payment':new(),
            (erlang:get({Payment, '$class'})):setTransactionType(Payment, TransactionType),
            (erlang:get({Payment, '$class'})):setTenderType(Payment, TenderType),
            OrderReview = 'OrderHistory':new('Basket':new()),
            (erlang:get({OrderReview, '$class'})):setStoreName(OrderReview, (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
            (erlang:get({OrderReview, '$class'})):setPaymentMethod(OrderReview, erlang:get({local, ?MODULE, 'N68196', gatewayName})),
            (erlang:get({OrderReview, '$class'})):setUserName(OrderReview, "testing"),
            erlang:put({local, ?MODULE, 'N68196', orderId}, (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "orderNumber")),
            case ((erlang:get({local, ?MODULE, 'N68196', orderId}) =:= undefined) orelse ((fun(Target_N69134) -> (erlang:get({Target_N69134, '$class'})):compareTo(Target_N69134, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({local, ?MODULE, 'N68196', orderId})) =:= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N68196', orderId}, (fun(Target_N69241) -> (erlang:get({Target_N69241, '$class'})):getNext(Target_N69241) end)('OrderIdGenerator':new())),
                (erlang:get({OrderReview, '$class'})):setId(OrderReview, erlang:get({local, ?MODULE, 'N68196', orderId})),
                Account = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "account"),
                ExpirationDate = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "expirationDate"),
                CheckNumber = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "checkNumber"),
                DriversLicense = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "driversLicense"),
                MagneticInkCheckReader = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "magneticInkCheckReader"),
                Aba = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "aba"),
                AccountType = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "accountType"),
                Name = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "name"),
                (erlang:get({Payment, '$class'})):setName(Payment, Name),
                (erlang:get({Payment, '$class'})):setNumber(Payment, Account),
                (erlang:get({Payment, '$class'})):setExpiration(Payment, ExpirationDate),
                (erlang:get({Payment, '$class'})):setCheckNumber(Payment, CheckNumber),
                (erlang:get({Payment, '$class'})):setDriversLicense(Payment, DriversLicense),
                (erlang:get({Payment, '$class'})):setMagneticInkCheckReader(Payment, MagneticInkCheckReader),
                (erlang:get({Payment, '$class'})):setAba(Payment, Aba),
                (erlang:get({Payment, '$class'})):setAccountType(Payment, AccountType),
                Street = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "street"),
                City = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "city"),
                State = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "state"),
                Zip = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "zip"),
                StreetAddress = 'StreetAddress':new(),
                (erlang:get({StreetAddress, '$class'})):setName(StreetAddress, Name),
                (erlang:get({StreetAddress, '$class'})):setStreet(StreetAddress, Street),
                (erlang:get({StreetAddress, '$class'})):setCity(StreetAddress, City),
                (erlang:get({StreetAddress, '$class'})):setState(StreetAddress, State),
                (erlang:get({StreetAddress, '$class'})):setCode(StreetAddress, Zip),
                Email = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "email"),
                Amount = (erlang:get({HttpServletRequest, '$class'})):getParameter(HttpServletRequest, "amount"),
                (erlang:get({OrderReview, '$class'})):setTotal(OrderReview, 'Money':new(Amount)),
                (erlang:get({OrderReview, '$class'})):setBillingAddress(OrderReview, StreetAddress);
                false ->
                (erlang:get({OrderReview, '$class'})):setId(OrderReview, erlang:get({local, ?MODULE, 'N68196', orderId}))
            end,
            (erlang:get({OrderReview, '$class'})):setPaymentInfo(OrderReview, Payment),
            PaymentTransactionInterface = (fun(Target_N70566) -> (erlang:get({Target_N70566, '$class'})):getInstance(Target_N70566, OrderReview) end)('PaymentTransactionInterfaceFactory':getInstance()),
            throw({'$return', PaymentTransactionInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70644) -> (erlang:get({Target_N70644, '$class'})):contains(Target_N70644, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70703) -> (erlang:get({Target_N70703, '$class'})):put(Target_N70703, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generatePaymentTransactionInterfaceFromTestData()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

