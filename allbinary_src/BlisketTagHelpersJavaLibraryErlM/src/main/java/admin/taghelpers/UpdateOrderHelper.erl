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
    put({This, logUtil}, 'LogUtil':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, entryId}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'ID'}))),
        put({This, orderId}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'ID')))),
        put({This, userName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('UserData', 'USERNAME')))),
        put({This, storeName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'StoreFrontData':getInstance(), 'NAME'}))),
        put({This, shipDate}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')))),
        put({This, orderDate}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')))),
        put({This, transDate}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')))),
        put({This, cancelDate}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')))),
        put({This, status}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'STATUS')))),
        put({This, paymentMethod}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PaymentData', 'METHOD')))),
        put({This, name}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PaymentData', 'NAME')))),
        put({This, type}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PaymentData', 'TYPE')))),
        put({This, expiration}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PaymentData', 'EXPIRATION')))),
        put({This, number}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('PaymentData', 'NUMBER')))),
        put({This, encryption}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'ENCRYPTION'}))),
        put({This, billingName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'NAME')))),
        put({This, billingStreet}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'STREET')))),
        put({This, billingCity}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'CITY')))),
        put({This, billingState}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'STATE')))),
        put({This, billingCode}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'CODE')))),
        put({This, billingCountry}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BillingAddressData', 'COUNTRY')))),
        put({This, shippingName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'NAME')))),
        put({This, shippingStreet}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'STREET')))),
        put({This, shippingCity}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'CITY')))),
        put({This, shippingState}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'STATE')))),
        put({This, shippingCode}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'CODE')))),
        put({This, shippingCountry}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY')))),
        put({This, shippingMethodName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('ShippingMethodData', 'NAME')))),
        put({This, subTotal}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL')))),
        put({This, shippingCost}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST')))),
        put({This, tax}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TAX')))),
        put({This, total}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TOTAL')))),
        put({This, special}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'EntryData':getInstance(), 'SPECIAL'}))),
        put({This, userComment}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT')))),
        put({This, userCancelComment}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT')))),
        put({This, storeComment}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'STORECOMMENT')))),
        put({This, storeCancelComment}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT')))).

update(This) ->
        try
        try
            Success = "Successful update",
            OrderHashMap = (fun(Target_N69772) -> (get({Target_N69772, '$class'})):createHashMap(Target_N69772) end)('StdUtil':getInstance()),
            WhereHashMap = (fun(Target_N69823) -> (get({Target_N69823, '$class'})):createHashMap(Target_N69823) end)('StdUtil':getInstance()),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get({'EntryData':getInstance(), 'ID'}), get({This, entryId})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderData', 'ID')), get({This, orderId})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('UserData', 'USERNAME')), get({This, userName})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get({'StoreFrontData':getInstance(), 'NAME'}), get({This, storeName})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE')), get({This, shipDate})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE')), get({This, orderDate})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE')), get({This, transDate})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE')), get({This, cancelDate})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), get({This, status})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('PaymentData', 'METHOD')), get({This, paymentMethod})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('PaymentData', 'NAME')), get({This, name})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('PaymentData', 'TYPE')), get({This, type})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('PaymentData', 'EXPIRATION')), get({This, expiration})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'NAME')), get({This, billingName})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'STREET')), get({This, billingStreet})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'CITY')), get({This, billingCity})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'STATE')), get({This, billingState})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'CODE')), get({This, billingCode})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('BillingAddressData', 'COUNTRY')), get({This, billingCountry})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'NAME')), get({This, shippingName})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'STREET')), get({This, shippingStreet})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'CITY')), get({This, shippingCity})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'STATE')), get({This, shippingState})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'CODE')), get({This, shippingCode})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY')), get({This, shippingCountry})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('ShippingMethodData', 'NAME')), get({This, shippingMethodName})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'SUBTOTAL')), get({This, subTotal})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPINGCOST')), get({This, shippingCost})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'TAX')), get({This, tax})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderHistoryData', 'TOTAL')), get({This, total})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get({'EntryData':getInstance(), 'SPECIAL'}), get({This, special})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderData', 'CUSTOMERCOMMENT')), get({This, userComment})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderData', 'CUSTOMERCANCELCOMMENT')), get({This, userCancelComment})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderData', 'STORECOMMENT')), get({This, storeComment})),
            (get({OrderHashMap, '$class'})):put(OrderHashMap, get(allbinary_java:static_key('OrderData', 'STORECANCELCOMMENT')), get({This, storeCancelComment})),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('OrderData', 'ID')), get({This, orderId})),
            (fun(Target_N71625) -> (get({Target_N71625, '$class'})):update(Target_N71625, WhereHashMap, OrderHashMap) end)('OrderHistoryEntityFactory':getInstance()),
            case (fun(Target_N71672) -> (get({Target_N71672, '$class'})):contains(Target_N71672, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update order table",
            case (fun(Target_N71830) -> (get({Target_N71830, '$class'})):contains(Target_N71830, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

