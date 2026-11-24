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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('PaymentGatewayPageData').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'EXTENSION'}, ".jsp"),
    put({?MODULE, 'NAME'}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({?MODULE, 'FORWARDMAKEPAYMENT'}, "MakePayment.jsp"),
    put({?MODULE, 'PAYMENTOPTIONS'}, allbinary_java:string_concat(["PaymentOptions", get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))])),
    put({?MODULE, 'STARTCHECKOUT'}, allbinary_java:string_concat(["StartCheckout", get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))])),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'MAKEPAYMENT', undefined),
    allbinary_java:init_field(This, 'CHECKOUT', undefined),
    allbinary_java:init_field(This, 'SHIPPING', undefined),
    allbinary_java:init_field(This, 'SHIPPINGADDRESS', undefined),
    allbinary_java:init_field(This, 'SHIPPINGADDRESSACTION', undefined),
    allbinary_java:init_field(This, 'BILLINGADDRESS', undefined),
    allbinary_java:init_field(This, 'PAYMENT', undefined),
    allbinary_java:init_field(This, 'AUTHORIZE', undefined),
    allbinary_java:init_field(This, 'FINISH', undefined),
    ok.


new(Location, PaymentMethod) when (is_list(Location) orelse Location =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Location, PaymentMethod),
    This.

'$init'(This, Location, PaymentMethod) when (is_list(Location) orelse Location =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    init_fields(This),
        PaymentMethodString = allbinary_java:string_concat([get(allbinary_java:static_key('PaymentGatewayPageData', 'NAME')), PaymentMethod]),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, Location),
        (get({StringBuffer, '$class'})):append(StringBuffer, "MakePayment"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'MAKEPAYMENT'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Checkout"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'CHECKOUT'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Shipping"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'SHIPPING'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "ShippingAddress"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'SHIPPINGADDRESS'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "ShippingAddressAction"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'SHIPPINGADDRESSACTION'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "BillingAddress"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'BILLINGADDRESS'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Payment"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'PAYMENT'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Authorize"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'AUTHORIZE'}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
        (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
        (get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (get({StringBuffer, '$class'})):append(StringBuffer, "PaymentFinish"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        put({This, 'FINISH'}, (get({StringBuffer, '$class'})):toString(StringBuffer)).

