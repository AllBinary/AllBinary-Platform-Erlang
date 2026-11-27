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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasketInterface),
    This.

'$init'(This, BasketInterface) ->
        'Order':'$init'(This, BasketInterface),
        init_fields(This).

new(BasketInterface, OrderHistory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasketInterface, OrderHistory),
    This.

'$init'(This, BasketInterface, OrderHistory) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(OrderHistory, 'HashMap')), '$ctor_N67535'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66728} -> apply(?MODULE, AllBinaryCtor_N66728, [This, BasketInterface, OrderHistory]);
        false ->
        'Order':'$init'(This, (erlang:get({OrderHistory, '$class'})):getStoreName(OrderHistory), BasketInterface, (erlang:get({OrderHistory, '$class'})):getId(OrderHistory), (erlang:get({OrderHistory, '$class'})):getShippingMethod(OrderHistory), (erlang:get({OrderHistory, '$class'})):getSpecial(OrderHistory), (erlang:get({OrderHistory, '$class'})):getPaymentMethod(OrderHistory)),
        init_fields(This),
        erlang:put({This, userName}, (erlang:get({OrderHistory, '$class'})):getUserName(OrderHistory)),
        erlang:put({This, shippingAddress}, (erlang:get({OrderHistory, '$class'})):getShippingAddress(OrderHistory)),
        erlang:put({This, billingAddress}, (erlang:get({OrderHistory, '$class'})):getBillingAddress(OrderHistory)),
        erlang:put({This, payment}, (erlang:get({OrderHistory, '$class'})):getPaymentInfo(OrderHistory)),
        erlang:put({This, shipDate}, (erlang:get({OrderHistory, '$class'})):getShipDate(OrderHistory)),
        erlang:put({This, orderDate}, (erlang:get({OrderHistory, '$class'})):getOrderDate(OrderHistory)),
        erlang:put({This, transDate}, (erlang:get({OrderHistory, '$class'})):getTransDate(OrderHistory)),
        erlang:put({This, cancelDate}, (erlang:get({OrderHistory, '$class'})):getCancelDate(OrderHistory)),
        erlang:put({This, status}, (erlang:get({OrderHistory, '$class'})):getStatus(OrderHistory)),
        erlang:put({This, subTotal}, (erlang:get({OrderHistory, '$class'})):getSubTotal(OrderHistory)),
        erlang:put({This, shippingCost}, (erlang:get({OrderHistory, '$class'})):getShippingCost(OrderHistory)),
        erlang:put({This, taxes}, (erlang:get({OrderHistory, '$class'})):getTaxes(OrderHistory)),
        erlang:put({This, total}, (erlang:get({OrderHistory, '$class'})):getTotal(OrderHistory)),
        'Order':setUserComments(This, (erlang:get({OrderHistory, '$class'})):getUserComments(OrderHistory)),
        'Order':setUserCancelComments(This, (erlang:get({OrderHistory, '$class'})):getUserCancelComments(OrderHistory)),
        'Order':setStoreComments(This, (erlang:get({OrderHistory, '$class'})):getStoreComments(OrderHistory)),
        'Order':setStoreCancelComments(This, (erlang:get({OrderHistory, '$class'})):getStoreCancelComments(OrderHistory))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67535'(This, BasketInterface, OrderHistoryHashMap) ->
        'Order':'$init'(This, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})), BasketInterface, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get({'EntryData':getInstance(), 'SPECIAL'})), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD')))),
        init_fields(This),
        erlang:put({This, shippingAddress}, 'StreetAddress':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))))),
        erlang:put({This, billingAddress}, 'StreetAddress':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'NAME'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'STREET'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'CITY'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'STATE'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'CODE'))), (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'COUNTRY'))))),
        erlang:put({This, payment}, 'Payment':new(OrderHistoryHashMap)),
        erlang:put({This, userName}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')))),
        erlang:put({This, orderDate}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')))),
        erlang:put({This, shipDate}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')))),
        erlang:put({This, transDate}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')))),
        erlang:put({This, cancelDate}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')))),
        erlang:put({This, status}, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')))),
        erlang:put({This, subTotal}, 'Money':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL'))))),
        erlang:put({This, total}, 'Money':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOTAL'))))),
        erlang:put({This, shippingCost}, 'Money':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST'))))),
        erlang:put({This, taxes}, 'Money':new((erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX'))))),
        'Order':setUserComments(This, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT')))),
        'Order':setUserCancelComments(This, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT')))),
        'Order':setStoreComments(This, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECOMMENT')))),
        'Order':setStoreCancelComments(This, (erlang:get({OrderHistoryHashMap, '$class'})):get(OrderHistoryHashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT')))).


setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userName}, Value);
setUserName(This, Argument1) ->
    'Order':setUserName(This, Argument1).

setDefaultShippingAddress(This, ShippingAddress) ->
        erlang:put({This, shippingAddress}, ShippingAddress).

setBillingAddress(This, BillingAddress) ->
        erlang:put({This, billingAddress}, BillingAddress).

setPaymentInfo(This, Payment) ->
        erlang:put({This, payment}, Payment).

setShipDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, shipDate}, Value);
setShipDate(This, Argument1) ->
    'Order':setShipDate(This, Argument1).

setOrderDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, orderDate}, Value);
setOrderDate(This, Argument1) ->
    'Order':setOrderDate(This, Argument1).

setTransDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, transDate}, Value);
setTransDate(This, Argument1) ->
    'Order':setTransDate(This, Argument1).

setCancelDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, cancelDate}, Value);
setCancelDate(This, Argument1) ->
    'Order':setCancelDate(This, Argument1).

setStatus(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, status}, Value);
setStatus(This, Argument1) ->
    'Order':setStatus(This, Argument1).

setSubTotal(This, Value) ->
        erlang:put({This, subTotal}, Value).

setShippingCost(This, Value) ->
        erlang:put({This, shippingCost}, Value).

setTaxes(This, Value) ->
        erlang:put({This, taxes}, Value).

setTotal(This, Value) ->
        erlang:put({This, total}, Value).

getUserName(This) ->
        erlang:get({This, userName}).

getShippingAddress(This) ->
        erlang:get({This, shippingAddress}).

getBillingAddress(This) ->
        erlang:get({This, billingAddress}).

getPaymentInfo(This) ->
        erlang:get({This, payment}).

getShipDate(This) ->
        erlang:get({This, shipDate}).

getOrderDate(This) ->
        erlang:get({This, orderDate}).

getTransDate(This) ->
        erlang:get({This, transDate}).

getCancelDate(This) ->
        erlang:get({This, cancelDate}).

getStatus(This) ->
        erlang:get({This, status}).

getSubTotal(This) ->
        erlang:get({This, subTotal}).

getShippingCost(This) ->
        erlang:get({This, shippingCost}).

getTaxes(This) ->
        erlang:get({This, taxes}).

getTotal(This) ->
        erlang:get({This, total}).

toHashMap(This) ->
        HashMap = (fun(Target_N71092) -> (erlang:get({Target_N71092, '$class'})):createHashMap(Target_N71092) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), erlang:get({This, orderDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), erlang:get({This, shipDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), erlang:get({This, transDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), erlang:get({This, cancelDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATEFORMATTED')), (fun(Target_N71418) -> (erlang:get({Target_N71418, '$class'})):toString(Target_N71418) end)('Date':new((fun(Target_N71438) -> (erlang:get({Target_N71438, '$class'})):longValue(Target_N71438) end)(erlang:get({This, orderDate}))))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATEFORMATTED')), (fun(Target_N71518) -> (erlang:get({Target_N71518, '$class'})):toString(Target_N71518) end)('Date':new((fun(Target_N71538) -> (erlang:get({Target_N71538, '$class'})):longValue(Target_N71538) end)(erlang:get({This, shipDate}))))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATEFORMATTED')), (fun(Target_N71614) -> (erlang:get({Target_N71614, '$class'})):toString(Target_N71614) end)('Date':new((fun(Target_N71634) -> (erlang:get({Target_N71634, '$class'})):longValue(Target_N71634) end)(erlang:get({This, transDate}))))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATEFORMATTED')), (fun(Target_N71710) -> (erlang:get({Target_N71710, '$class'})):toString(Target_N71710) end)('Date':new((fun(Target_N71730) -> (erlang:get({Target_N71730, '$class'})):longValue(Target_N71730) end)(erlang:get({This, cancelDate}))))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), erlang:get({This, status})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL')), (fun(Target_N71856) -> (erlang:get({Target_N71856, '$class'})):toString(Target_N71856) end)(erlang:get({This, subTotal}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOTAL')), (fun(Target_N71914) -> (erlang:get({Target_N71914, '$class'})):toString(Target_N71914) end)(erlang:get({This, total}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST')), (fun(Target_N71972) -> (erlang:get({Target_N71972, '$class'})):toString(Target_N71972) end)(erlang:get({This, shippingCost}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX')), (fun(Target_N72030) -> (erlang:get({Target_N72030, '$class'})):toString(Target_N72030) end)(erlang:get({This, taxes}))),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        KeyArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(KeyArray),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERHISTORY'))),
        (erlang:get({Node, '$class'})):appendChild(Node, 'Order':toXmlNode(This, Document)),
        BillingAddressNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BillingAddressData', 'BILLINGADDRESS'))),
        (erlang:get({BillingAddressNode, '$class'})):appendChild(BillingAddressNode, (fun(Target_N72451) -> (erlang:get({Target_N72451, '$class'})):toXmlNode(Target_N72451, Document) end)(erlang:get({This, billingAddress}))),
        ShippingAddressNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ShippingAddressData', 'SHIPPINGADDRESS'))),
        (erlang:get({ShippingAddressNode, '$class'})):appendChild(ShippingAddressNode, (fun(Target_N72566) -> (erlang:get({Target_N72566, '$class'})):toXmlNode(Target_N72566, Document) end)(erlang:get({This, shippingAddress}))),
        (erlang:get({Node, '$class'})):appendChild(Node, BillingAddressNode),
        (erlang:get({Node, '$class'})):appendChild(Node, ShippingAddressNode),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N72681) -> (erlang:get({Target_N72681, '$class'})):toXmlNode(Target_N72681, Document) end)(erlang:get({This, payment}))),
        lists:foreach(fun(I) ->
            Name = array:get(I, KeyArray),
            erlang:put({local, ?MODULE, 'N72086', value}, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            erlang:put({local, ?MODULE, 'N72086', value}, (fun(Target_N72862) -> (erlang:get({Target_N72862, '$class'})):getNonNull(Target_N72862, erlang:get({local, ?MODULE, 'N72086', value})) end)('StringUtil':getInstance())),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, erlang:get({local, ?MODULE, 'N72086', value})))
        end, lists:seq(0, Size - 1)),
        Node.

getPaymentMethod(This) ->
        'Order':getPaymentMethod(This).

