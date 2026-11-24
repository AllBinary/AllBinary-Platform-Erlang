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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "orderhistory"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'HistoryDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

insert(This, UserName, Order) when (is_list(UserName) orelse UserName =:= undefined) ->
        Vector = 'BasicArrayListD':new(),
        try
            PaymentInterface = (fun(Target_N67424) -> (get({Target_N67424, '$class'})):getDefault(Target_N67424, UserName) end)('PaymentEntity':new()),
            BillingAddress = (fun(Target_N67489) -> (get({Target_N67489, '$class'})):getDefault(Target_N67489) end)('BillingAddressesEntity':new(UserName)),
            ShippingAddress = (fun(Target_N67554) -> (get({Target_N67554, '$class'})):getDefault(Target_N67554) end)('ShippingAddressesEntity':new(UserName)),
            AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
            StoreFrontInterface = 'StoreFrontFactory':getInstance((get({Order, '$class'})):getStoreName(Order)),
            ShippingInterface = (fun(Target_N67738) -> (get({Target_N67738, '$class'})):getShippingInterface(Target_N67738, (get({Order, '$class'})):getShippingMethod(Order)) end)('ShippingMethods':new(AbeClientInformation, StoreFrontInterface)),
            ShippingCost = (get({ShippingInterface, '$class'})):getCost(ShippingInterface, Order),
            BasketInterface = (get({Order, '$class'})):getBasket(Order),
            SubTotal = (get({BasketInterface, '$class'})):getSubTotal(BasketInterface),
            TaxRate = (fun(Target_N67991) -> (get({Target_N67991, '$class'})):getTaxRate(Target_N67991, ShippingAddress, StoreFrontInterface) end)((fun(Target_N67998) -> (get({Target_N67998, '$class'})):getInstance(Target_N67998, AbeClientInformation, StoreFrontInterface) end)('TaxFactory':getInstance())),
            Tax = 'Money':new(),
            Total = 'Money':new(),
            (get({Total, '$class'})):add(Total, (get({ShippingCost, '$class'})):toString(ShippingCost)),
            (get({Total, '$class'})):add(Total, (get({SubTotal, '$class'})):toString(SubTotal)),
            (get({Tax, '$class'})):add(Tax, (get({Total, '$class'})):toString(Total)),
            (get({Tax, '$class'})):multiply(Tax, TaxRate),
            (get({Total, '$class'})):add(Total, (get({Tax, '$class'})):toString(Tax)),
            Empty = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            (get({Vector, '$class'})):add(Vector, (fun(Target_N68434) -> (get({Target_N68434, '$class'})):getNext(Target_N68434) end)('OrderHistoryIdGenerator':new())),
            ZERO = get({'TableDataFactory':getInstance(), 'ZERO_STRING'}),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getId(Order)),
            (get({Vector, '$class'})):add(Vector, UserName),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getStoreName(Order)),
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N68695) -> (get({Target_N68695, '$class'})):toString(Target_N68695) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            (get({Vector, '$class'})):add(Vector, ZERO),
            (get({Vector, '$class'})):add(Vector, Time),
            (get({Vector, '$class'})):add(Vector, ZERO),
            (get({Vector, '$class'})):add(Vector, ZERO),
            (get({Vector, '$class'})):add(Vector, get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING'))),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getPaymentMethod(Order)),
            case (PaymentInterface =/= undefined) of
                true ->
                (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getName(PaymentInterface)),
                (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getType(PaymentInterface)),
                (get({Vector, '$class'})):add(Vector, (get({PaymentInterface, '$class'})):getExpiration(PaymentInterface)),
                Random = (fun(Target_N69268) -> (get({Target_N69268, '$class'})):nextInt(Target_N69268, get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
                (get({Vector, '$class'})):add(Vector, (fun(Target_N69339) -> (get({Target_N69339, '$class'})):encrypt(Target_N69339, (get({PaymentInterface, '$class'})):getNumber(PaymentInterface)) end)('SuperCrypt':new(Random))),
                (get({Vector, '$class'})):add(Vector, (get({Random, '$class'})):toString(Random));
                false ->
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, ZERO)
            end,
            case (BillingAddress =/= undefined) of
                true ->
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getName(BillingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getStreet(BillingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getCity(BillingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getState(BillingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getCode(BillingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({BillingAddress, '$class'})):getCountry(BillingAddress));
                false ->
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty)
            end,
            case (ShippingAddress =/= undefined) of
                true ->
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getName(ShippingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getStreet(ShippingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getCity(ShippingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getState(ShippingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getCode(ShippingAddress)),
                (get({Vector, '$class'})):add(Vector, (get({ShippingAddress, '$class'})):getCountry(ShippingAddress));
                false ->
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty),
                (get({Vector, '$class'})):add(Vector, Empty)
            end,
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getShippingMethod(Order)),
            (get({Vector, '$class'})):add(Vector, (get({SubTotal, '$class'})):toString(SubTotal)),
            (get({Vector, '$class'})):add(Vector, (get({ShippingCost, '$class'})):toString(ShippingCost)),
            (get({Vector, '$class'})):add(Vector, (get({Tax, '$class'})):toString(Tax)),
            (get({Vector, '$class'})):add(Vector, (get({Total, '$class'})):toString(Total)),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getSpecial(Order)),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getUserComments(Order)),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getUserCancelComments(Order)),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getStoreComments(Order)),
            (get({Vector, '$class'})):add(Vector, (get({Order, '$class'})):getStoreCancelComments(Order)),
            (get({This, '$class'})):insert(This, Vector),
            case (fun(Target_N70776) -> (get({Target_N70776, '$class'})):contains(Target_N70776, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70906) -> (get({Target_N70906, '$class'})):contains(Target_N70906, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat(["Command Failed: ", Vector]), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end;
insert(This, Argument1, Argument2) ->
    'AbSqlBean':insert(This, Argument1, Argument2).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N71148) -> (get({Target_N71148, '$class'})):contains(Target_N71148, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71278) -> (get({Target_N71278, '$class'})):contains(Target_N71278, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

setStatus(This, OrderId, Status) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(Status) orelse Status =:= undefined) ->
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N71543) -> (get({Target_N71543, '$class'})):toString(Target_N71543) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            UpdateHashMap = (fun(Target_N71611) -> (get({Target_N71611, '$class'})):createHashMap(Target_N71611) end)('StdUtil':getInstance()),
            (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
            case ((get({Status, '$class'})):compareTo(Status, get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED'))) =:= 0) of
                true ->
                (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), Time);
                false ->
                case ((get({Status, '$class'})):compareTo(Status, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED'))) =:= 0) of
                true ->
                (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), Time);
                false -> ok
            end
            end,
            'AbSqlBean':updateWhere(This, get(allbinary_java:static_key('OrderData', 'ID')), OrderId, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71967) -> (get({Target_N71967, '$class'})):contains(Target_N71967, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "setStatus", E);
                false -> ok
            end
        end;
setStatus(This, Argument1, Argument2) ->
    'AbSqlBean':setStatus(This, Argument1, Argument2).

setPaymentMethod(This, OrderId, PaymentMethod) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        try
            Calendar = 'JavaCalendar':getInstance(),
            Time = allbinary_java:to_string((fun(Target_N72245) -> (get({Target_N72245, '$class'})):toString(Target_N72245) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
            UpdateHashMap = (fun(Target_N72313) -> (get({Target_N72313, '$class'})):createHashMap(Target_N72313) end)('StdUtil':getInstance()),
            (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('PaymentData', 'METHOD')), PaymentMethod),
            (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), Time),
            'AbSqlBean':updateWhere(This, get(allbinary_java:static_key('OrderData', 'ID')), OrderId, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72512) -> (get({Target_N72512, '$class'})):contains(Target_N72512, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "setPaymentMethod", E);
                false -> ok
            end
        end;
setPaymentMethod(This, Argument1, Argument2) ->
    'AbSqlBean':setPaymentMethod(This, Argument1, Argument2).

% throws Exception
getStoreOrders(This, StoreFrontInterface) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N72765) -> (get({Target_N72765, '$class'})):createHashMap(Target_N72765) end)('StdUtil':getInstance()),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get({'StoreFrontData':getInstance(), 'NAME'}), (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)),
        OrderHashMapVector = 'AbSqlBean':getRows(This, WhereHashMap),
        Size = (get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(I) ->
            OrderReviewHashMap = (get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, I),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector.

% throws Exception
getOrders(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N73316) -> (get({Target_N73316, '$class'})):createHashMap(Target_N73316) end)('StdUtil':getInstance()),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
        OrderHashMapVector = 'AbSqlBean':getRows(This, WhereHashMap),
        Size = (get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1) ->
    'AbSqlBean':getOrders(This, Argument1).

% throws Exception
getOrders(This, Status, FromDate, ToDate) when (is_list(Status) orelse Status =:= undefined), (is_list(FromDate) orelse FromDate =:= undefined), (is_list(ToDate) orelse ToDate =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        WhereHashMap = (fun(Target_N73854) -> (get({Target_N73854, '$class'})):createHashMap(Target_N73854) end)('StdUtil':getInstance()),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
        OrderHashMapVector = 'AbSqlBean':getRowsWhereBetween(This, WhereHashMap, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), FromDate, ToDate),
        Size = (get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':getOrders(This, Argument1, Argument2, Argument3).

% throws Exception
getOrders(This, FromDate, ToDate) when (is_list(FromDate) orelse FromDate =:= undefined), (is_list(ToDate) orelse ToDate =:= undefined) ->
        OrderReviewVector = 'BasicArrayListD':new(),
        OrderHashMapVector = 'AbSqlBean':getRowsWhereBetween(This, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), FromDate, ToDate),
        Size = (get({OrderHashMapVector, '$class'})):size(OrderHashMapVector),
        lists:foreach(fun(Index) ->
            OrderReviewHashMap = (get({OrderHashMapVector, '$class'})):get(OrderHashMapVector, Index),
            OrderReview = 'OrderHistory':new('Basket':new(), OrderReviewHashMap),
            (get({OrderReviewVector, '$class'})):add(OrderReviewVector, OrderReview)
        end, lists:seq(0, Size - 1)),
        OrderReviewVector;
getOrders(This, Argument1, Argument2) ->
    'AbSqlBean':getOrders(This, Argument1, Argument2).

% throws Exception
getOrder(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        try
        WhereHashMap = (fun(Target_N74900) -> (get({Target_N74900, '$class'})):createHashMap(Target_N74900) end)('StdUtil':getInstance()),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('OrderData', 'ID')), Id),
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
        (get({StringBuffer, '$class'})):append(StringBuffer, "CREATE TABLE "),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, tableName})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " ("),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ID'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'ID'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'StoreFrontData':getInstance(), 'NAME'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentData', 'METHOD'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentData', 'TYPE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentData', 'EXPIRATION'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentData', 'NUMBER'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ENCRYPTION'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'STREET'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'CITY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'STATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'CODE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BillingAddressData', 'COUNTRY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'STREET'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'CITY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'STATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'CODE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingMethodData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'TAX'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'TOTAL'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'SPECIAL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'STORECOMMENT'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, "PRIMARY KEY("),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ID'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, ") )"),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

% throws Exception
update(This, WhereHashMap, OrderHashMap) ->
        try
            (get({This, '$class'})):updateWhere(This, WhereHashMap, OrderHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

