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

-module('ShippingMethodData').
-allbinary_package('org.allbinary.business.user.commerce.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'DESCRIPTION'}, "SHIPPINGMETHOD_DESCRIPTION"),
    erlang:put({?MODULE, 'DEFAULT'}, "SHIPPINGMETHOD_DEFAULT"),
    erlang:put({?MODULE, 'NAME'}, "SHIPPINGMETHOD_NAME"),
    erlang:put({?MODULE, 'GROUP'}, "SHIPPINGMETHOD_GROUP"),
    erlang:put({?MODULE, 'COST'}, "SHIPPINGMETHOD_COST"),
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

