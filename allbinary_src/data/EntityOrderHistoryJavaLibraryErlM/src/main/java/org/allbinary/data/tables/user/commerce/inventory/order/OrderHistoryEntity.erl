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
% package org.allbinary.data.tables.user.commerce.inventory.order
% import java.util.Calendar
% import java.util.HashMap
% import java.util.Random
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.HistoryDbInitInfo
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.BillingAddressData
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.basket.Basket
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.inventory.order.Order
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.money.payment.PaymentInterface
% import org.allbinary.business.user.commerce.money.tax.TaxFactory
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.business.user.commerce.shipping.ShippingMethods
% import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface
% import org.allbinary.data.generator.OrderHistoryIdGenerator
% import org.allbinary.data.tables.TableDataFactory
% import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity
% import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity
% import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHistoryEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OrderHistoryEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['OrderHistoryEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "orderhistory"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'HistoryDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, UserName, Order) when (is_list(UserName) orelse UserName =:= undefined) ->
        Vector = 'BasicArrayListD':new(),
        try
            PaymentInterface = (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):getDefault(Target_N67424, UserName) end)('PaymentEntity':new()),
            BillingAddress = (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):getDefault(Target_N67489) end)('BillingAddressesEntity':new(UserName)),
            ShippingAddress = (fun(Target_N67554) -> (erlang:get({Target_N67554, '$class'})):getDefault(Target_N67554) end)('ShippingAddressesEntity':new(UserName)),
            AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
            StoreFrontInterface = 'StoreFrontFactory':getInstance((erlang:get({Order, '$class'})):getStoreName(Order)),
            ShippingInterface = (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):getShippingInterface(Target_N67738, (erlang:get({Order, '$class'})):getShippingMethod(Order)) end)('ShippingMethods':new(AbeClientInformation, StoreFrontInterface)),
            ShippingCost = (erlang:get({ShippingInterface, '$class'})):getCost(ShippingInterface, Order),
            BasketInterface = (erlang:get({Order, '$class'})):getBasket(Order),
            SubTotal = (erlang:get({BasketInterface, '$class'})):getSubTotal(BasketInterface),
            TaxRate = (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):getTaxRate(Target_N67991, ShippingAddress, StoreFrontInterface) end)((fun(Target_N67998) -> (erlang:get({Target_N67998, '$class'})):getInstance(Target_N67998, AbeClientInformation, StoreFrontInterface) end)('TaxFactory':getInstance())),
            Tax = 'Money':new(),
            Total = 'Money':new(),
            (erlang:get({Total, '$class'})):add(Total, (erlang:get({ShippingCost, '$class'})):toString(ShippingCost)),
            (erlang:get({Total, '$class'})):add(Total, (erlang:get({SubTotal, '$class'})):toString(SubTotal)),
            (erlang:get({Tax, '$class'})):add(Tax, (erlang:get({Total, '$class'})):toString(Total)),
            (erlang:get({Tax, '$class'})):multiply(Tax, TaxRate),
            (erlang:get({Total, '$class'})):add(Total, (erlang:get({Tax, '$class'})):toString(Tax)),
            Empty = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):getNext(Target_N68434) end)('OrderHistoryIdGenerator':new())),
            ZERO = erlang:get({'TableDataFactory':getInstance(), 'ZERO_STRING'}),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getId(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, UserName),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getStoreName(Order)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68695) -> (erlang:get({Target_N68695, '$class'})):toString(Target_N68695) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (erlang:get({Vector, '$class'})):add(Vector, ZERO),
            (erlang:get({Vector, '$class'})):add(Vector, Time),
            (erlang:get({Vector, '$class'})):add(Vector, ZERO),
            (erlang:get({Vector, '$class'})):add(Vector, ZERO),
            (erlang:get({Vector, '$class'})):add(Vector, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING'))),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getPaymentMethod(Order)),
            case (PaymentInterface =/= undefined) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getName(PaymentInterface)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getType(PaymentInterface)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({PaymentInterface, '$class'})):getExpiration(PaymentInterface)),
                Random = (fun(Target_N69268) -> (erlang:get({Target_N69268, '$class'})):nextInt(Target_N69268, erlang:get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
                (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N69339) -> (erlang:get({Target_N69339, '$class'})):encrypt(Target_N69339, (erlang:get({PaymentInterface, '$class'})):getNumber(PaymentInterface)) end)('SuperCrypt':new(Random))),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Random, '$class'})):toString(Random));
                false ->
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, ZERO)
            end,
            case (BillingAddress =/= undefined) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getName(BillingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getStreet(BillingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getCity(BillingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getState(BillingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getCode(BillingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({BillingAddress, '$class'})):getCountry(BillingAddress));
                false ->
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty)
            end,
            case (ShippingAddress =/= undefined) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getName(ShippingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getStreet(ShippingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getCity(ShippingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getState(ShippingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getCode(ShippingAddress)),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingAddress, '$class'})):getCountry(ShippingAddress));
                false ->
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty),
                (erlang:get({Vector, '$class'})):add(Vector, Empty)
            end,
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getShippingMethod(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({SubTotal, '$class'})):toString(SubTotal)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({ShippingCost, '$class'})):toString(ShippingCost)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Tax, '$class'})):toString(Tax)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Total, '$class'})):toString(Total)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getSpecial(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getUserComments(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getUserCancelComments(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getStoreComments(Order)),
            (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Order, '$class'})):getStoreCancelComments(Order)),
            (erlang:get({This, '$class'})):insert(This, Vector),
            case (fun(Target_N70776) -> (erlang:get({Target_N70776, '$class'})):contains(Target_N70776, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70835) -> (erlang:get({Target_N70835, '$class'})):putF(Target_N70835, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70906) -> (erlang:get({Target_N70906, '$class'})):contains(Target_N70906, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70965) -> (erlang:get({Target_N70965, '$class'})):put(Target_N70965, allbinary_java:string_concat(["Command Failed: ", Vector]), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
insert(This, Argument1, Argument2) ->
    'AbSqlBean':insert(This, Argument1, Argument2).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N71148) -> (erlang:get({Target_N71148, '$class'})):contains(Target_N71148, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71207) -> (erlang:get({Target_N71207, '$class'})):putF(Target_N71207, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71278) -> (erlang:get({Target_N71278, '$class'})):contains(Target_N71278, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71337) -> (erlang:get({Target_N71337, '$class'})):put(Target_N71337, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

setStatus(This, OrderId, Status) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(Status) orelse Status =:= undefined) ->
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N71543) -> (erlang:get({Target_N71543, '$class'})):toString(Target_N71543) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            UpdateHashMap = (fun(Target_N71611) -> (erlang:get({Target_N71611, '$class'})):createHashMap(Target_N71611) end)('StdUtil':getInstance()),
            (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
            case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED'))) =:= 0) of
                true ->
                (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), Time);
                false ->
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED'))) =:= 0) of
                true ->
                (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), Time);
                false -> ok
            end
            end,
            'AbSqlBean':updateWhere(This, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderId, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71967) -> (erlang:get({Target_N71967, '$class'})):contains(Target_N71967, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72026) -> (erlang:get({Target_N72026, '$class'})):put(Target_N72026, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "setStatus", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
setStatus(This, Argument1, Argument2) ->
    'AbSqlBean':setStatus(This, Argument1, Argument2).

setPaymentMethod(This, OrderId, PaymentMethod) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N72245) -> (erlang:get({Target_N72245, '$class'})):toString(Target_N72245) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            UpdateHashMap = (fun(Target_N72313) -> (erlang:get({Target_N72313, '$class'})):createHashMap(Target_N72313) end)('StdUtil':getInstance()),
            (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD')), PaymentMethod),
            (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), Time),
            'AbSqlBean':updateWhere(This, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderId, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72512) -> (erlang:get({Target_N72512, '$class'})):contains(Target_N72512, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72571) -> (erlang:get({Target_N72571, '$class'})):put(Target_N72571, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "setPaymentMethod", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
setPaymentMethod(This, Argument1, Argument2) ->
    'AbSqlBean':setPaymentMethod(This, Argument1, Argument2).

% throws Exception
getStoreOrders(This, StoreFrontInterface) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N72765) -> (erlang:get({Target_N72765, '$class'})):createHashMap(Target_N72765) end)('StdUtil':getInstance()),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        OrderHashMapVector = 'AbSqlBean':getRows(This, WhereHashMap),
        Size = (erlang:get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(I) ->
            OrderReviewHashMap = (erlang:get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, I),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (erlang:get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector.

% throws Exception
getOrders(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N73316) -> (erlang:get({Target_N73316, '$class'})):createHashMap(Target_N73316) end)('StdUtil':getInstance()),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
        OrderHashMapVector = 'AbSqlBean':getRows(This, WhereHashMap),
        Size = (erlang:get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (erlang:get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (erlang:get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1) ->
    'AbSqlBean':getOrders(This, Argument1).

% throws Exception
getOrders(This, Status, FromDate, ToDate) when (is_list(Status) orelse Status =:= undefined), (is_list(FromDate) orelse FromDate =:= undefined), (is_list(ToDate) orelse ToDate =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N73854) -> (erlang:get({Target_N73854, '$class'})):createHashMap(Target_N73854) end)('StdUtil':getInstance()),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
        OrderHashMapVector = 'AbSqlBean':getRowsWhereBetween(This, WhereHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), FromDate, ToDate),
        Size = (erlang:get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (erlang:get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (erlang:get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':getOrders(This, Argument1, Argument2, Argument3).

% throws Exception
getOrders(This, FromDate, ToDate) when (is_list(FromDate) orelse FromDate =:= undefined), (is_list(ToDate) orelse ToDate =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        OrderHashMapVector = 'AbSqlBean':getRowsWhereBetween(This, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), FromDate, ToDate),
        Size = (erlang:get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (erlang:get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (erlang:get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1, Argument2) ->
    'AbSqlBean':getOrders(This, Argument1, Argument2).

% throws Exception
getOrder(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        try
        WhereHashMap = (fun(Target_N74900) -> (erlang:get({Target_N74900, '$class'})):createHashMap(Target_N74900) end)('StdUtil':getInstance()),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), Id),
        OrderReviewHashMap = 'AbSqlBean':getRow(This, WhereHashMap),
        case (OrderReviewHashMap =/= undefined) of
            true ->
            OrderHistory = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            throw({'$return', OrderHistory});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getOrder(This, Argument1) ->
    'AbSqlBean':getOrder(This, Argument1).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "CREATE TABLE "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " ("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'ID'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ENCRYPTION'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'STREET'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'CITY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'STATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'CODE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BillingAddressData', 'COUNTRY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOTAL'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'SPECIAL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'STORECOMMENT'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "PRIMARY KEY("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ") )"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

% throws Exception
update(This, WhereHashMap, OrderHashMap) ->
        try
            (erlang:get({This, '$class'})):updateWhere(This, WhereHashMap, OrderHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

