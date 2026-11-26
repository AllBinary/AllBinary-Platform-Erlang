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
% package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

-module('AuthorizeNetData').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'X_LOGIN'}, "x_login"),
    erlang:put({?MODULE, 'X_TRAN_KEY'}, "x_tran_key"),
    erlang:put({?MODULE, 'X_VERSION'}, "x_version"),
    erlang:put({?MODULE, 'X_TEST_REQUEST'}, "x_test_request"),
    erlang:put({?MODULE, 'X_RELAY_RESPONSE'}, "x_relay_response"),
    erlang:put({?MODULE, 'X_DUPLICATE_WINDOW'}, "x_duplicate_window"),
    erlang:put({?MODULE, 'X_FIRST_NAME'}, "x_first_name"),
    erlang:put({?MODULE, 'X_LAST_NAME'}, "x_last_name"),
    erlang:put({?MODULE, 'X_COMPANY'}, "x_company"),
    erlang:put({?MODULE, 'X_ADDRESS'}, "x_address"),
    erlang:put({?MODULE, 'X_CITY'}, "x_city"),
    erlang:put({?MODULE, 'X_STATE'}, "x_state"),
    erlang:put({?MODULE, 'X_ZIP'}, "x_zip"),
    erlang:put({?MODULE, 'X_COUNTRY'}, "x_country"),
    erlang:put({?MODULE, 'X_PHONE'}, "x_phone"),
    erlang:put({?MODULE, 'X_FAX'}, "x_fax"),
    erlang:put({?MODULE, 'X_CUST_ID'}, "x_cust_id"),
    erlang:put({?MODULE, 'X_CUSTOMER_IP'}, "x_customer_ip"),
    erlang:put({?MODULE, 'X_CUSTOMER_TAX_ID'}, "x_customer_tax_id"),
    erlang:put({?MODULE, 'X_EMAIL_CUSTOMER'}, "x_email_customer"),
    erlang:put({?MODULE, 'X_EMAIL'}, "x_email"),
    erlang:put({?MODULE, 'X_EMAIL_MERCHANT'}, "x_email_merchant"),
    erlang:put({?MODULE, 'X_INVOICE_NUM'}, "x_invoice_num"),
    erlang:put({?MODULE, 'X_DESCRIPTION'}, "x_description"),
    erlang:put({?MODULE, 'X_SHIP_TO_FIRST_NAME'}, "x_ship_to_first_name"),
    erlang:put({?MODULE, 'X_SHIP_TO_LAST_NAME'}, "x_ship_to_last_name"),
    erlang:put({?MODULE, 'X_SHIP_TO_COMPANY'}, "x_ship_to_company"),
    erlang:put({?MODULE, 'X_SHIP_TO_ADDRESS'}, "x_ship_to_address"),
    erlang:put({?MODULE, 'X_SHIP_TO_CITY'}, "x_ship_to_city"),
    erlang:put({?MODULE, 'X_SHIP_TO_STATE'}, "x_ship_to_state"),
    erlang:put({?MODULE, 'X_SHIP_TO_ZIP'}, "x_ship_to_zip"),
    erlang:put({?MODULE, 'X_SHIP_TO_COUNTRY'}, "x_ship_to_country"),
    erlang:put({?MODULE, 'X_AMOUNT'}, "x_amount"),
    erlang:put({?MODULE, 'X_CURRENCY_CODE'}, "x_currency_code"),
    erlang:put({?MODULE, 'X_METHOD'}, "x_method"),
    erlang:put({?MODULE, 'X_TYPE'}, "x_type"),
    erlang:put({?MODULE, 'X_RECURRING_BILLING'}, "x_recurring_billing"),
    erlang:put({?MODULE, 'X_BANK_ABA_CODE'}, "x_bank_aba_code"),
    erlang:put({?MODULE, 'X_BANK_ACCT_NUM'}, "x_bank_acct_num"),
    erlang:put({?MODULE, 'X_BANK_ACCT_TYPE'}, "x_bank_acct_type"),
    erlang:put({?MODULE, 'X_BANK_NAME'}, "x_bank_name"),
    erlang:put({?MODULE, 'X_BANK_ACCT_NAME'}, "x_bank_acct_name"),
    erlang:put({?MODULE, 'X_ECHECK_TYPE'}, "x_echeck_type"),
    erlang:put({?MODULE, 'X_CARD_NUM'}, "x_card_num"),
    erlang:put({?MODULE, 'X_EXP_DATE'}, "x_exp_date"),
    erlang:put({?MODULE, 'X_CARD_CODE'}, "x_card_code"),
    erlang:put({?MODULE, 'X_TRANS_ID'}, "x_trans_id"),
    erlang:put({?MODULE, 'X_AUTH_CODE'}, "x_auth_code"),
    erlang:put({?MODULE, 'X_PO_NUM'}, "x_po_num"),
    erlang:put({?MODULE, 'X_TAX'}, "x_tax"),
    erlang:put({?MODULE, 'X_TAX_EXEMPT'}, "x_tax_exempt"),
    erlang:put({?MODULE, 'X_FREIGHT'}, "x_freight"),
    erlang:put({?MODULE, 'X_DUTY'}, "x_duty"),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

