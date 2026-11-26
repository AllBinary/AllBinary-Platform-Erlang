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
    erlang:put({?MODULE, 'EXTENSION'}, ".jsp"),
    erlang:put({?MODULE, 'NAME'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({?MODULE, 'FORWARDMAKEPAYMENT'}, "MakePayment.jsp"),
    erlang:put({?MODULE, 'PAYMENTOPTIONS'}, allbinary_java:string_concat(["PaymentOptions", erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))])),
    erlang:put({?MODULE, 'STARTCHECKOUT'}, allbinary_java:string_concat(["StartCheckout", erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))])),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, PaymentMethod),
    This.

'$init'(This, Location, PaymentMethod) when (is_list(Location) orelse Location =:= undefined), (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    init_fields(This),
        PaymentMethodString = allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'NAME')), PaymentMethod]),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Location),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "MakePayment"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'MAKEPAYMENT'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Checkout"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'CHECKOUT'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Shipping"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'SHIPPING'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ShippingAddress"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'SHIPPINGADDRESS'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ShippingAddressAction"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'SHIPPINGADDRESSACTION'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "BillingAddress"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'BILLINGADDRESS'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Payment"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'PAYMENT'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Authorize"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'AUTHORIZE'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PaymentMethodString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "PaymentFinish"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PaymentGatewayPageData', 'EXTENSION'))),
        erlang:put({This, 'FINISH'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

