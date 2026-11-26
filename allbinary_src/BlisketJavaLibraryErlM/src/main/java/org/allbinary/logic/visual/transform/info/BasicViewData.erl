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
% package org.allbinary.logic.visual.transform.info

-module('BasicViewData').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicViewData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'GENERICDIR'}, "generic/"),
    erlang:put({This, 'USERDIR'}, allbinary_java:string_concat([erlang:get({This, 'GENERICDIR'}), "user/"])),
    erlang:put({This, 'ADDRESSDIR'}, allbinary_java:string_concat([erlang:get({This, 'USERDIR'}), "address/"])),
    erlang:put({This, 'BILLINGADDRESSDIR'}, allbinary_java:string_concat([erlang:get({This, 'ADDRESSDIR'}), "billing/"])),
    erlang:put({This, 'SHIPPINGADDRESSDIR'}, allbinary_java:string_concat([erlang:get({This, 'ADDRESSDIR'}), "shipping/"])),
    erlang:put({This, 'COMMERCEDIR'}, allbinary_java:string_concat([erlang:get({This, 'USERDIR'}), "commerce/"])),
    erlang:put({This, 'INVENTORYDIR'}, allbinary_java:string_concat([erlang:get({This, 'COMMERCEDIR'}), "inventory/"])),
    erlang:put({This, 'BASKETDIR'}, allbinary_java:string_concat([erlang:get({This, 'INVENTORYDIR'}), "basket/"])),
    erlang:put({This, 'ITEMDIR'}, allbinary_java:string_concat([erlang:get({This, 'INVENTORYDIR'}), "item/"])),
    erlang:put({This, 'MONEYDIR'}, allbinary_java:string_concat([erlang:get({This, 'COMMERCEDIR'}), "money/"])),
    erlang:put({This, 'SHIPPINGDIR'}, allbinary_java:string_concat([erlang:get({This, 'COMMERCEDIR'}), "shipping/"])),
    erlang:put({This, 'ORDERDIR'}, allbinary_java:string_concat([erlang:get({This, 'INVENTORYDIR'}), "order/"])),
    erlang:put({This, 'ORDEREMAILDIR'}, allbinary_java:string_concat([erlang:get({This, 'ORDERDIR'}), "email/"])),
    erlang:put({This, 'ORDERHISTORYDIR'}, allbinary_java:string_concat([erlang:get({This, 'ORDERDIR'}), "history/"])),
    erlang:put({This, 'ORDERREVIEWDIR'}, allbinary_java:string_concat([erlang:get({This, 'ORDERDIR'}), "review/"])),
    erlang:put({This, 'PAYMENTDIR'}, allbinary_java:string_concat([erlang:get({This, 'MONEYDIR'}), "payment/"])),
    erlang:put({This, 'GENERATIONDIR'}, allbinary_java:string_concat([erlang:get({This, 'GENERICDIR'}), "generation/"])),
    erlang:put({This, 'PRODUCTSDIR'}, allbinary_java:string_concat([erlang:get({This, 'GENERICDIR'}), "products/"])),
    erlang:put({This, 'IGNOREXMLXSL'}, allbinary_java:string_concat([erlang:get({This, 'GENERICDIR'}), "ignoreXmlView.xsl"])),
    erlang:put({This, 'REVIEWORDERVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'ORDERREVIEWDIR'}), "reviewOrderView.xsl"])),
    erlang:put({This, 'ORDERVIEWXSL'}, erlang:get({This, 'REVIEWORDERVIEWXSL'})),
    erlang:put({This, 'INVENTORYXSL'}, allbinary_java:string_concat([erlang:get({This, 'INVENTORYDIR'}), "inventory.xsl"])),
    erlang:put({This, 'BASKETXSL'}, allbinary_java:string_concat([erlang:get({This, 'BASKETDIR'}), "basket.xsl"])),
    erlang:put({This, 'CHECKOUTBASKETXSL'}, allbinary_java:string_concat([erlang:get({This, 'BASKETDIR'}), "staticBasket.xsl"])),
    erlang:put({This, 'MINIBASKETXSL'}, allbinary_java:string_concat([erlang:get({This, 'BASKETDIR'}), "miniBasket.xsl"])),
    erlang:put({This, 'BILLINGADDRESSCHANGEFORMXSL'}, allbinary_java:string_concat([erlang:get({This, 'BILLINGADDRESSDIR'}), "billingAddressChangeForm.xsl"])),
    erlang:put({This, 'BILLINGADDRESSINPUTFORMXSL'}, allbinary_java:string_concat([erlang:get({This, 'BILLINGADDRESSDIR'}), "billingAddressInputForm.xsl"])),
    erlang:put({This, 'BILLINGADDRESSVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'BILLINGADDRESSDIR'}), "billingAddressView.xsl"])),
    erlang:put({This, 'SHIPPINGADDRESSCHANGEFORMXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressChangeForm.xsl"])),
    erlang:put({This, 'SHIPPINGADDRESSINPUTFORMXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressInputForm.xsl"])),
    erlang:put({This, 'SHIPPINGADDRESSVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressView.xsl"])),
    erlang:put({This, 'NEWTAXADDRESSXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGADDRESSDIR'}), "newTaxAddressView.xsl"])),
    erlang:put({This, 'EDITTAXADDRESSXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGADDRESSDIR'}), "editTaxAddressView.xsl"])),
    erlang:put({This, 'SHIPPINGMETHODSXSL'}, allbinary_java:string_concat([erlang:get({This, 'SHIPPINGDIR'}), "shippingMethods.xsl"])),
    erlang:put({This, 'ORDERCUSTOMEREMAILVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'ORDEREMAILDIR'}), "orderCustomerEmailView.xsl"])),
    erlang:put({This, 'ORDERMANAGEREMAILVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'ORDEREMAILDIR'}), "orderManagerEmailView.xsl"])),
    erlang:put({This, 'EDITCUSTOMERXSL'}, allbinary_java:string_concat([erlang:get({This, 'USERDIR'}), "editCustomerInputForm.xsl"])),
    erlang:put({This, 'ORDERHISTORYXSL'}, allbinary_java:string_concat([erlang:get({This, 'ORDERHISTORYDIR'}), "orderHistory.xsl"])),
    erlang:put({This, 'PAYMENTVIEWXSL'}, allbinary_java:string_concat([erlang:get({This, 'PAYMENTDIR'}), "paymentView.xsl"])),
    erlang:put({This, 'SUMMARYXSL'}, allbinary_java:string_concat([erlang:get({This, 'ITEMDIR'}), "summary/summary.xsl"])),
    erlang:put({This, 'PAYMENTGATEWAYOPTIONSXSL'}, allbinary_java:string_concat([erlang:get({This, 'PAYMENTDIR'}), "paymentGatewayOptions.xsl"])),
    erlang:put({This, 'MAKEPAYMENTVIEWXSL'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'PAYMENTDIR'}), "invoice/"]), "makePayment.xsl"])),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicViewData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

