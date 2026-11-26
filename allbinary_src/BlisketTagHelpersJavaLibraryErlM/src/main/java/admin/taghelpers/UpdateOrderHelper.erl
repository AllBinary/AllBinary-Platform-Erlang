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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.BillingAddressData
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UpdateOrderHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, entryId, undefined),
    allbinary_java:init_field(This, orderId, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, shipDate, undefined),
    allbinary_java:init_field(This, orderDate, undefined),
    allbinary_java:init_field(This, transDate, undefined),
    allbinary_java:init_field(This, cancelDate, undefined),
    allbinary_java:init_field(This, status, undefined),
    allbinary_java:init_field(This, paymentMethod, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, expiration, undefined),
    allbinary_java:init_field(This, number, undefined),
    allbinary_java:init_field(This, encryption, undefined),
    allbinary_java:init_field(This, billingName, undefined),
    allbinary_java:init_field(This, billingStreet, undefined),
    allbinary_java:init_field(This, billingCity, undefined),
    allbinary_java:init_field(This, billingState, undefined),
    allbinary_java:init_field(This, billingCode, undefined),
    allbinary_java:init_field(This, billingCountry, undefined),
    allbinary_java:init_field(This, shippingName, undefined),
    allbinary_java:init_field(This, shippingStreet, undefined),
    allbinary_java:init_field(This, shippingCity, undefined),
    allbinary_java:init_field(This, shippingState, undefined),
    allbinary_java:init_field(This, shippingCode, undefined),
    allbinary_java:init_field(This, shippingCountry, undefined),
    allbinary_java:init_field(This, shippingMethodName, undefined),
    allbinary_java:init_field(This, subTotal, undefined),
    allbinary_java:init_field(This, shippingCost, undefined),
    allbinary_java:init_field(This, tax, undefined),
    allbinary_java:init_field(This, total, undefined),
    allbinary_java:init_field(This, special, undefined),
    allbinary_java:init_field(This, userComment, undefined),
    allbinary_java:init_field(This, userCancelComment, undefined),
    allbinary_java:init_field(This, storeComment, undefined),
    allbinary_java:init_field(This, storeCancelComment, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, entryId}, (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):getParameter(Target_N67537, erlang:get({'EntryData':getInstance(), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, orderId}, (fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):getParameter(Target_N67603, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)(erlang:get({This, request}))),
        erlang:put({This, userName}, (fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):getParameter(Target_N67661, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, storeName}, (fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):getParameter(Target_N67719, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)(erlang:get({This, request}))),
        erlang:put({This, shipDate}, (fun(Target_N67785) -> (erlang:get({Target_N67785, '$class'})):getParameter(Target_N67785, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, orderDate}, (fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):getParameter(Target_N67843, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, transDate}, (fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):getParameter(Target_N67901, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, cancelDate}, (fun(Target_N67959) -> (erlang:get({Target_N67959, '$class'})):getParameter(Target_N67959, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, status}, (fun(Target_N68017) -> (erlang:get({Target_N68017, '$class'})):getParameter(Target_N68017, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))) end)(erlang:get({This, request}))),
        erlang:put({This, paymentMethod}, (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):getParameter(Target_N68075, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD'))) end)(erlang:get({This, request}))),
        erlang:put({This, name}, (fun(Target_N68133) -> (erlang:get({Target_N68133, '$class'})):getParameter(Target_N68133, erlang:get(allbinary_java:static_key('PaymentData', 'NAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, type}, (fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):getParameter(Target_N68191, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE'))) end)(erlang:get({This, request}))),
        erlang:put({This, expiration}, (fun(Target_N68249) -> (erlang:get({Target_N68249, '$class'})):getParameter(Target_N68249, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION'))) end)(erlang:get({This, request}))),
        erlang:put({This, number}, (fun(Target_N68307) -> (erlang:get({Target_N68307, '$class'})):getParameter(Target_N68307, erlang:get(allbinary_java:static_key('PaymentData', 'NUMBER'))) end)(erlang:get({This, request}))),
        erlang:put({This, encryption}, (fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):getParameter(Target_N68365, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'})) end)(erlang:get({This, request}))),
        erlang:put({This, billingName}, (fun(Target_N68431) -> (erlang:get({Target_N68431, '$class'})):getParameter(Target_N68431, erlang:get(allbinary_java:static_key('BillingAddressData', 'NAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, billingStreet}, (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):getParameter(Target_N68489, erlang:get(allbinary_java:static_key('BillingAddressData', 'STREET'))) end)(erlang:get({This, request}))),
        erlang:put({This, billingCity}, (fun(Target_N68547) -> (erlang:get({Target_N68547, '$class'})):getParameter(Target_N68547, erlang:get(allbinary_java:static_key('BillingAddressData', 'CITY'))) end)(erlang:get({This, request}))),
        erlang:put({This, billingState}, (fun(Target_N68605) -> (erlang:get({Target_N68605, '$class'})):getParameter(Target_N68605, erlang:get(allbinary_java:static_key('BillingAddressData', 'STATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, billingCode}, (fun(Target_N68663) -> (erlang:get({Target_N68663, '$class'})):getParameter(Target_N68663, erlang:get(allbinary_java:static_key('BillingAddressData', 'CODE'))) end)(erlang:get({This, request}))),
        erlang:put({This, billingCountry}, (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):getParameter(Target_N68721, erlang:get(allbinary_java:static_key('BillingAddressData', 'COUNTRY'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingName}, (fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):getParameter(Target_N68779, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingStreet}, (fun(Target_N68837) -> (erlang:get({Target_N68837, '$class'})):getParameter(Target_N68837, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingCity}, (fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):getParameter(Target_N68895, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingState}, (fun(Target_N68953) -> (erlang:get({Target_N68953, '$class'})):getParameter(Target_N68953, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingCode}, (fun(Target_N69011) -> (erlang:get({Target_N69011, '$class'})):getParameter(Target_N69011, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingCountry}, (fun(Target_N69069) -> (erlang:get({Target_N69069, '$class'})):getParameter(Target_N69069, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingMethodName}, (fun(Target_N69127) -> (erlang:get({Target_N69127, '$class'})):getParameter(Target_N69127, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, subTotal}, (fun(Target_N69185) -> (erlang:get({Target_N69185, '$class'})):getParameter(Target_N69185, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL'))) end)(erlang:get({This, request}))),
        erlang:put({This, shippingCost}, (fun(Target_N69243) -> (erlang:get({Target_N69243, '$class'})):getParameter(Target_N69243, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST'))) end)(erlang:get({This, request}))),
        erlang:put({This, tax}, (fun(Target_N69301) -> (erlang:get({Target_N69301, '$class'})):getParameter(Target_N69301, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX'))) end)(erlang:get({This, request}))),
        erlang:put({This, total}, (fun(Target_N69359) -> (erlang:get({Target_N69359, '$class'})):getParameter(Target_N69359, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOTAL'))) end)(erlang:get({This, request}))),
        erlang:put({This, special}, (fun(Target_N69417) -> (erlang:get({Target_N69417, '$class'})):getParameter(Target_N69417, erlang:get({'EntryData':getInstance(), 'SPECIAL'})) end)(erlang:get({This, request}))),
        erlang:put({This, userComment}, (fun(Target_N69483) -> (erlang:get({Target_N69483, '$class'})):getParameter(Target_N69483, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT'))) end)(erlang:get({This, request}))),
        erlang:put({This, userCancelComment}, (fun(Target_N69541) -> (erlang:get({Target_N69541, '$class'})):getParameter(Target_N69541, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT'))) end)(erlang:get({This, request}))),
        erlang:put({This, storeComment}, (fun(Target_N69599) -> (erlang:get({Target_N69599, '$class'})):getParameter(Target_N69599, erlang:get(allbinary_java:static_key('OrderData', 'STORECOMMENT'))) end)(erlang:get({This, request}))),
        erlang:put({This, storeCancelComment}, (fun(Target_N69657) -> (erlang:get({Target_N69657, '$class'})):getParameter(Target_N69657, erlang:get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT'))) end)(erlang:get({This, request}))).

update(This) ->
        try
        try
            Success = "Successful update",
            OrderHashMap = (fun(Target_N69772) -> (erlang:get({Target_N69772, '$class'})):createHashMap(Target_N69772) end)('StdUtil':getInstance()),
            WhereHashMap = (fun(Target_N69823) -> (erlang:get({Target_N69823, '$class'})):createHashMap(Target_N69823) end)('StdUtil':getInstance()),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get({'EntryData':getInstance(), 'ID'}), erlang:get({This, entryId})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), erlang:get({This, orderId})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), erlang:get({This, shipDate})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), erlang:get({This, orderDate})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), erlang:get({This, transDate})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), erlang:get({This, cancelDate})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), erlang:get({This, status})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'METHOD')), erlang:get({This, paymentMethod})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'NAME')), erlang:get({This, name})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'TYPE')), erlang:get({This, type})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('PaymentData', 'EXPIRATION')), erlang:get({This, expiration})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'NAME')), erlang:get({This, billingName})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'STREET')), erlang:get({This, billingStreet})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'CITY')), erlang:get({This, billingCity})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'STATE')), erlang:get({This, billingState})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'CODE')), erlang:get({This, billingCode})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('BillingAddressData', 'COUNTRY')), erlang:get({This, billingCountry})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME')), erlang:get({This, shippingName})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET')), erlang:get({This, shippingStreet})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY')), erlang:get({This, shippingCity})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE')), erlang:get({This, shippingState})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE')), erlang:get({This, shippingCode})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY')), erlang:get({This, shippingCountry})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME')), erlang:get({This, shippingMethodName})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL')), erlang:get({This, subTotal})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST')), erlang:get({This, shippingCost})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX')), erlang:get({This, tax})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOTAL')), erlang:get({This, total})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get({'EntryData':getInstance(), 'SPECIAL'}), erlang:get({This, special})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT')), erlang:get({This, userComment})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT')), erlang:get({This, userCancelComment})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECOMMENT')), erlang:get({This, storeComment})),
            (erlang:get({OrderHashMap, '$class'})):put(OrderHashMap, erlang:get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT')), erlang:get({This, storeCancelComment})),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), erlang:get({This, orderId})),
            (fun(Target_N71625) -> (erlang:get({Target_N71625, '$class'})):update(Target_N71625, WhereHashMap, OrderHashMap) end)('OrderHistoryEntityFactory':getInstance()),
            case (fun(Target_N71672) -> (erlang:get({Target_N71672, '$class'})):contains(Target_N71672, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71731) -> (erlang:get({Target_N71731, '$class'})):putF(Target_N71731, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update order table",
            case (fun(Target_N71830) -> (erlang:get({Target_N71830, '$class'})):contains(Target_N71830, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71889) -> (erlang:get({Target_N71889, '$class'})):put(Target_N71889, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

