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
% package org.allbinary.business.user.address

-module('BillingAddressData').
-allbinary_package('org.allbinary.business.user.address').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAX'}, 255),
    erlang:put({?MODULE, 'MIN'}, 0),
    erlang:put({?MODULE, 'MULTIPLE'}, "BILLINGADDRESSES"),
    erlang:put({?MODULE, 'STATES'}, "BILLINGADDRESS_STATES"),
    erlang:put({?MODULE, 'SETTOSHIPPINGADDRESS'}, "Set To Shipping Address"),
    erlang:put({?MODULE, 'SELECT'}, "Select Billing Address"),
    erlang:put({?MODULE, 'SETTOSHIPPINGADDRESSNAME'}, "SETTOSHIPPINGADDRESS"),
    erlang:put({?MODULE, 'BILLINGADDRESSES'}, "BILLINGADDRESSES"),
    erlang:put({?MODULE, 'BILLINGADDRESS'}, "BILLINGADDRESS"),
    erlang:put({?MODULE, 'ID'}, "BILLINGADDRESS_ID"),
    erlang:put({?MODULE, 'ADDRESS'}, "BILLINGADDRESS_ADDRESS"),
    erlang:put({?MODULE, 'NAME'}, "BILLINGADDRESS_NAME"),
    erlang:put({?MODULE, 'STREET'}, "BILLINGADDRESS_STREET"),
    erlang:put({?MODULE, 'CITY'}, "BILLINGADDRESS_CITY"),
    erlang:put({?MODULE, 'STATE'}, "BILLINGADDRESS_STATE"),
    erlang:put({?MODULE, 'CODE'}, "BILLINGADDRESS_CODE"),
    erlang:put({?MODULE, 'COUNTRY'}, "BILLINGADDRESS_COUNTRY"),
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

