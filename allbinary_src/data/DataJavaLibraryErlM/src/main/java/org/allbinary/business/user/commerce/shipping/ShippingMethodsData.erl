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
% package org.allbinary.business.user.commerce.shipping

-module('ShippingMethodsData').
-allbinary_package('org.allbinary.business.user.commerce.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SHIPPINGMETHODSORDERSUMMARIES'}, "SHIPPINGMETHODS_ORDERSUMMARIES"),
    erlang:put({?MODULE, 'SHIPPINGMETHODORDERSUMMARY'}, "SHIPPINGMETHOD_ORDERSUMMARY"),
    erlang:put({?MODULE, 'SHIPPINGMETHODS'}, "SHIPPINGMETHODS"),
    erlang:put({?MODULE, 'NAME'}, "SHIPPINGMETHODS_NAME"),
    erlang:put({?MODULE, 'SHIPPINGCOST'}, "SHIPPINGMETHOD_SHIPPINGCOST"),
    erlang:put({?MODULE, 'TAXRATE'}, "SHIPPINGMETHOD_TAXRATE"),
    erlang:put({?MODULE, 'SUBTOTAL'}, "SHIPPINGMETHOD_SUBTOTAL"),
    erlang:put({?MODULE, 'TAX'}, "SHIPPINGMETHOD_TAX"),
    erlang:put({?MODULE, 'TOTAL'}, "SHIPPINGMETHOD_TOTAL"),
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
    init_fields(This).


