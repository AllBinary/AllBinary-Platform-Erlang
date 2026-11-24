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
% package org.allbinary.business.user.commerce.inventory.order
% import java.util.Date
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.BillingAddressData
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.business.user.commerce.money.payment.Payment
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('OrderHistory').
-allbinary_package('org.allbinary.business.user.commerce.inventory.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OrderHistoryInterface
-allbinary_super(['Order']).
-allbinary_implements(['OrderHistoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Order', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, shippingAddress, undefined),
    allbinary_java:init_field(This, billingAddress, undefined),
    allbinary_java:init_field(This, payment, undefined),
    allbinary_java:init_field(This, shipDate, undefined),
    allbinary_java:init_field(This, orderDate, undefined),
    allbinary_java:init_field(This, transDate, undefined),
    allbinary_java:init_field(This, cancelDate, undefined),
    allbinary_java:init_field(This, status, undefined),
    allbinary_java:init_field(This, subTotal, undefined),
    allbinary_java:init_field(This, shippingCost, undefined),
    allbinary_java:init_field(This, taxes, undefined),
    allbinary_java:init_field(This, total, undefined),
    ok.


new(BasketInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, BasketInterface),
    This.

'$init'(This, BasketInterface) ->
        'Order':'$init'(This, BasketInterface),
        init_fields(This).

new(BasketInterface, OrderHistory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, BasketInterface, OrderHistory),
    This.

'$init'(This, BasketInterface, OrderHistory) ->
        'Order':'$init'(This, (get({OrderHistory, '$class'})):getStoreName(OrderHistory), BasketInterface, (get({OrderHistory, '$class'})):getId(OrderHistory), (get({OrderHistory, '$class'})):getShippingMethod(OrderHistory), (get({OrderHistory, '$class'})):getSpecial(OrderHistory), (get({OrderHistory, '$class'})):getPaymentMethod(OrderHistory)),
        init_fields(This),
        put({This, userName}, (get({OrderHistory, '$class'})):getUserName(OrderHistory)),
        put({This, shippingAddress}, (get({OrderHistory, '$class'})):getShippingAddress(OrderHistory)),
        put({This, billingAddress}, (get({OrderHistory, '$class'})):getBillingAddress(OrderHistory)),
        put({This, payment}, (get({OrderHistory, '$class'})):getPaymentInfo(OrderHistory)),
        put({This, shipDate}, (get({OrderHistory, '$class'})):getShipDate(OrderHistory)),
        put({This, orderDate}, (get({OrderHistory, '$class'})):getOrderDate(OrderHistory)),
        put({This, transDate}, (get({OrderHistory, '$class'})):getTransDate(OrderHistory)),
        put({This, cancelDate}, (get({OrderHistory, '$class'})):getCancelDate(OrderHistory)),
        put({This, status}, (get({OrderHistory, '$class'})):getStatus(OrderHistory)),
        put({This, subTotal}, (get({OrderHistory, '$class'})):getSubTotal(OrderHistory)),
        put({This, shippingCost}, (get({OrderHistory, '$class'})):getShippingCost(OrderHistory)),
        put({This, taxes}, (get({OrderHistory, '$class'})):getTaxes(OrderHistory)),
        put({This, total}, (get({OrderHistory, '$class'})):getTotal(OrderHistory)),
        'Order':setUserComments(This, (get({OrderHistory, '$class'})):getUserComments(OrderHistory)),
        'Order':setUserCancelComments(This, (get({OrderHistory, '$class'})):getUserCancelComments(OrderHistory)),
        'Order':setStoreComments(This, (get({OrderHistory, '$class'})):getStoreComments(OrderHistory)),
        'Order':setStoreCancelComments(This, (get({OrderHistory, '$class'})):getStoreCancelComments(OrderHistory))
% unreachable Java constructor overload with the same guards as an earlier clause
.


setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, userName}, Value);
setUserName(This, Argument1) ->
    'Order':setUserName(This, Argument1).

setDefaultShippingAddress(This, ShippingAddress) ->
        put({This, shippingAddress}, ShippingAddress).

setBillingAddress(This, BillingAddress) ->
        put({This, billingAddress}, BillingAddress).

setPaymentInfo(This, Payment) ->
        put({This, payment}, Payment).

setShipDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, shipDate}, Value);
setShipDate(This, Argument1) ->
    'Order':setShipDate(This, Argument1).

setOrderDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, orderDate}, Value);
setOrderDate(This, Argument1) ->
    'Order':setOrderDate(This, Argument1).

setTransDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, transDate}, Value);
setTransDate(This, Argument1) ->
    'Order':setTransDate(This, Argument1).

setCancelDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, cancelDate}, Value);
setCancelDate(This, Argument1) ->
    'Order':setCancelDate(This, Argument1).

setStatus(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, status}, Value);
setStatus(This, Argument1) ->
    'Order':setStatus(This, Argument1).

setSubTotal(This, Value) ->
        put({This, subTotal}, Value).

setShippingCost(This, Value) ->
        put({This, shippingCost}, Value).

setTaxes(This, Value) ->
        put({This, taxes}, Value).

setTotal(This, Value) ->
        put({This, total}, Value).

getUserName(This) ->
        get({This, userName}).

getShippingAddress(This) ->
        get({This, shippingAddress}).

getBillingAddress(This) ->
        get({This, billingAddress}).

getPaymentInfo(This) ->
        get({This, payment}).

getShipDate(This) ->
        get({This, shipDate}).

getOrderDate(This) ->
        get({This, orderDate}).

getTransDate(This) ->
        get({This, transDate}).

getCancelDate(This) ->
        get({This, cancelDate}).

getStatus(This) ->
        get({This, status}).

getSubTotal(This) ->
        get({This, subTotal}).

getShippingCost(This) ->
        get({This, shippingCost}).

getTaxes(This) ->
        get({This, taxes}).

getTotal(This) ->
        get({This, total}).

toHashMap(This) ->
        HashMap = (fun(Target_N71092) -> (get({Target_N71092, '$class'})):createHashMap(Target_N71092) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), get({This, orderDate})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), get({This, shipDate})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), get({This, transDate})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), get({This, cancelDate})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATEFORMATTED')), (fun(Target_N71418) -> (get({Target_N71418, '$class'})):toString(Target_N71418) end)('Date':new((get({get({This, orderDate}), '$class'})):longValue(get({This, orderDate}))))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATEFORMATTED')), (fun(Target_N71518) -> (get({Target_N71518, '$class'})):toString(Target_N71518) end)('Date':new((get({get({This, shipDate}), '$class'})):longValue(get({This, shipDate}))))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATEFORMATTED')), (fun(Target_N71614) -> (get({Target_N71614, '$class'})):toString(Target_N71614) end)('Date':new((get({get({This, transDate}), '$class'})):longValue(get({This, transDate}))))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATEFORMATTED')), (fun(Target_N71710) -> (get({Target_N71710, '$class'})):toString(Target_N71710) end)('Date':new((get({get({This, cancelDate}), '$class'})):longValue(get({This, cancelDate}))))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), get({This, status})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL')), (get({get({This, subTotal}), '$class'})):toString(get({This, subTotal}))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'TOTAL')), (get({get({This, total}), '$class'})):toString(get({This, total}))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST')), (get({get({This, shippingCost}), '$class'})):toString(get({This, shippingCost}))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('OrderHistoryData', 'TAX')), (get({get({This, taxes}), '$class'})):toString(get({This, taxes}))),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({This, '$class'})):toHashMap(This),
        KeySet = (get({HashMap, '$class'})):keySet(HashMap),
        KeyArray = (get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(KeyArray),
        Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('OrderHistoryData', 'ORDERHISTORY'))),
        (get({Node, '$class'})):appendChild(Node, 'Order':toXmlNode(This, Document)),
        BillingAddressNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('BillingAddressData', 'BILLINGADDRESS'))),
        (get({BillingAddressNode, '$class'})):appendChild(BillingAddressNode, (get({get({This, billingAddress}), '$class'})):toXmlNode(get({This, billingAddress}), Document)),
        ShippingAddressNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('ShippingAddressData', 'SHIPPINGADDRESS'))),
        (get({ShippingAddressNode, '$class'})):appendChild(ShippingAddressNode, (get({get({This, shippingAddress}), '$class'})):toXmlNode(get({This, shippingAddress}), Document)),
        (get({Node, '$class'})):appendChild(Node, BillingAddressNode),
        (get({Node, '$class'})):appendChild(Node, ShippingAddressNode),
        (get({Node, '$class'})):appendChild(Node, (get({get({This, payment}), '$class'})):toXmlNode(get({This, payment}), Document)),
        lists:foreach(fun(I) ->
            Name = array:get(I, KeyArray),
            put({local, value}, (get({HashMap, '$class'})):get(HashMap, Name)),
            put({local, value}, (fun(Target_N72862) -> (get({Target_N72862, '$class'})):getNonNull(Target_N72862, get({local, value})) end)('StringUtil':getInstance())),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, get({local, value})))
        end, lists:seq(0, Size - 1)),
        Node.

getPaymentMethod(This) ->
        'Order':getPaymentMethod(This).

