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

-module('ShippingAddressData').
-allbinary_package('org.allbinary.business.user.address').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SETTOBILLINGADDRESS'}, "Set To Billing Address"),
    erlang:put({?MODULE, 'SELECT'}, "Select Shipping Address"),
    erlang:put({?MODULE, 'SELECTNAME'}, "SELECTSHIPPINGADDRESS"),
    erlang:put({?MODULE, 'MULTIPLE'}, "SHIPPINGADDRESSES"),
    erlang:put({?MODULE, 'SHIPPINGADDRESSES'}, "SHIPPINGADDRESSES"),
    erlang:put({?MODULE, 'SHIPPINGADDRESS'}, "SHIPPINGADDRESS"),
    erlang:put({?MODULE, 'ID'}, "SHIPPINGADDRESS_ID"),
    erlang:put({?MODULE, 'ADDRESS'}, "SHIPPINGADDRESS_ADDRESS"),
    erlang:put({?MODULE, 'NAME'}, "SHIPPINGADDRESS_NAME"),
    erlang:put({?MODULE, 'STREET'}, "SHIPPINGADDRESS_STREET"),
    erlang:put({?MODULE, 'CITY'}, "SHIPPINGADDRESS_CITY"),
    erlang:put({?MODULE, 'STATE'}, "SHIPPINGADDRESS_STATE"),
    erlang:put({?MODULE, 'CODE'}, "SHIPPINGADDRESS_CODE"),
    erlang:put({?MODULE, 'COUNTRY'}, "SHIPPINGADDRESS_COUNTRY"),
    erlang:put({?MODULE, 'TAX'}, "SHIPPINGADDRESS_TAX"),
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

