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
    put({?MODULE, instance}, 'BasicViewData':new()),
    ok.

init_fields(This) ->
    put({This, 'GENERICDIR'}, "generic/"),
    put({This, 'USERDIR'}, allbinary_java:string_concat([get({This, 'GENERICDIR'}), "user/"])),
    put({This, 'ADDRESSDIR'}, allbinary_java:string_concat([get({This, 'USERDIR'}), "address/"])),
    put({This, 'BILLINGADDRESSDIR'}, allbinary_java:string_concat([get({This, 'ADDRESSDIR'}), "billing/"])),
    put({This, 'SHIPPINGADDRESSDIR'}, allbinary_java:string_concat([get({This, 'ADDRESSDIR'}), "shipping/"])),
    put({This, 'COMMERCEDIR'}, allbinary_java:string_concat([get({This, 'USERDIR'}), "commerce/"])),
    put({This, 'INVENTORYDIR'}, allbinary_java:string_concat([get({This, 'COMMERCEDIR'}), "inventory/"])),
    put({This, 'BASKETDIR'}, allbinary_java:string_concat([get({This, 'INVENTORYDIR'}), "basket/"])),
    put({This, 'ITEMDIR'}, allbinary_java:string_concat([get({This, 'INVENTORYDIR'}), "item/"])),
    put({This, 'MONEYDIR'}, allbinary_java:string_concat([get({This, 'COMMERCEDIR'}), "money/"])),
    put({This, 'SHIPPINGDIR'}, allbinary_java:string_concat([get({This, 'COMMERCEDIR'}), "shipping/"])),
    put({This, 'ORDERDIR'}, allbinary_java:string_concat([get({This, 'INVENTORYDIR'}), "order/"])),
    put({This, 'ORDEREMAILDIR'}, allbinary_java:string_concat([get({This, 'ORDERDIR'}), "email/"])),
    put({This, 'ORDERHISTORYDIR'}, allbinary_java:string_concat([get({This, 'ORDERDIR'}), "history/"])),
    put({This, 'ORDERREVIEWDIR'}, allbinary_java:string_concat([get({This, 'ORDERDIR'}), "review/"])),
    put({This, 'PAYMENTDIR'}, allbinary_java:string_concat([get({This, 'MONEYDIR'}), "payment/"])),
    put({This, 'GENERATIONDIR'}, allbinary_java:string_concat([get({This, 'GENERICDIR'}), "generation/"])),
    put({This, 'PRODUCTSDIR'}, allbinary_java:string_concat([get({This, 'GENERICDIR'}), "products/"])),
    put({This, 'IGNOREXMLXSL'}, allbinary_java:string_concat([get({This, 'GENERICDIR'}), "ignoreXmlView.xsl"])),
    put({This, 'REVIEWORDERVIEWXSL'}, allbinary_java:string_concat([get({This, 'ORDERREVIEWDIR'}), "reviewOrderView.xsl"])),
    put({This, 'ORDERVIEWXSL'}, get({This, 'REVIEWORDERVIEWXSL'})),
    put({This, 'INVENTORYXSL'}, allbinary_java:string_concat([get({This, 'INVENTORYDIR'}), "inventory.xsl"])),
    put({This, 'BASKETXSL'}, allbinary_java:string_concat([get({This, 'BASKETDIR'}), "basket.xsl"])),
    put({This, 'CHECKOUTBASKETXSL'}, allbinary_java:string_concat([get({This, 'BASKETDIR'}), "staticBasket.xsl"])),
    put({This, 'MINIBASKETXSL'}, allbinary_java:string_concat([get({This, 'BASKETDIR'}), "miniBasket.xsl"])),
    put({This, 'BILLINGADDRESSCHANGEFORMXSL'}, allbinary_java:string_concat([get({This, 'BILLINGADDRESSDIR'}), "billingAddressChangeForm.xsl"])),
    put({This, 'BILLINGADDRESSINPUTFORMXSL'}, allbinary_java:string_concat([get({This, 'BILLINGADDRESSDIR'}), "billingAddressInputForm.xsl"])),
    put({This, 'BILLINGADDRESSVIEWXSL'}, allbinary_java:string_concat([get({This, 'BILLINGADDRESSDIR'}), "billingAddressView.xsl"])),
    put({This, 'SHIPPINGADDRESSCHANGEFORMXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressChangeForm.xsl"])),
    put({This, 'SHIPPINGADDRESSINPUTFORMXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressInputForm.xsl"])),
    put({This, 'SHIPPINGADDRESSVIEWXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGADDRESSDIR'}), "shippingAddressView.xsl"])),
    put({This, 'NEWTAXADDRESSXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGADDRESSDIR'}), "newTaxAddressView.xsl"])),
    put({This, 'EDITTAXADDRESSXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGADDRESSDIR'}), "editTaxAddressView.xsl"])),
    put({This, 'SHIPPINGMETHODSXSL'}, allbinary_java:string_concat([get({This, 'SHIPPINGDIR'}), "shippingMethods.xsl"])),
    put({This, 'ORDERCUSTOMEREMAILVIEWXSL'}, allbinary_java:string_concat([get({This, 'ORDEREMAILDIR'}), "orderCustomerEmailView.xsl"])),
    put({This, 'ORDERMANAGEREMAILVIEWXSL'}, allbinary_java:string_concat([get({This, 'ORDEREMAILDIR'}), "orderManagerEmailView.xsl"])),
    put({This, 'EDITCUSTOMERXSL'}, allbinary_java:string_concat([get({This, 'USERDIR'}), "editCustomerInputForm.xsl"])),
    put({This, 'ORDERHISTORYXSL'}, allbinary_java:string_concat([get({This, 'ORDERHISTORYDIR'}), "orderHistory.xsl"])),
    put({This, 'PAYMENTVIEWXSL'}, allbinary_java:string_concat([get({This, 'PAYMENTDIR'}), "paymentView.xsl"])),
    put({This, 'SUMMARYXSL'}, allbinary_java:string_concat([get({This, 'ITEMDIR'}), "summary/summary.xsl"])),
    put({This, 'PAYMENTGATEWAYOPTIONSXSL'}, allbinary_java:string_concat([get({This, 'PAYMENTDIR'}), "paymentGatewayOptions.xsl"])),
    put({This, 'MAKEPAYMENTVIEWXSL'}, allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'PAYMENTDIR'}), "invoice/"]), "makePayment.xsl"])),
    ok.


getInstance() ->
        get(allbinary_java:static_key('BasicViewData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

