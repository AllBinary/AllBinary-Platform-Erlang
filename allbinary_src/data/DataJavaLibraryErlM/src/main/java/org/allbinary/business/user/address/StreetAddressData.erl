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

-module('StreetAddressData').
-allbinary_package('org.allbinary.business.user.address').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAX'}, 255),
    erlang:put({?MODULE, 'MIN'}, 0),
    erlang:put({?MODULE, 'FORM'}, "FORM"),
    erlang:put({?MODULE, 'STATES'}, "STATES"),
    erlang:put({?MODULE, 'NUMBEROFADDRESSES'}, "STREETADDRESS_NUMBEROFADDRESSES"),
    erlang:put({?MODULE, 'ID'}, "STREETADDRESS_ID"),
    erlang:put({?MODULE, 'DEFAULT'}, "STREETADDRESS_DEFAULT_ADDRESS"),
    erlang:put({?MODULE, 'ADDRESS'}, "STREETADDRESS_ADDRESS"),
    erlang:put({?MODULE, 'NAME'}, "STREETADDRESS_NAME"),
    erlang:put({?MODULE, 'STREET'}, "STREETADDRESS_STREET"),
    erlang:put({?MODULE, 'CITY'}, "STREETADDRESS_CITY"),
    erlang:put({?MODULE, 'STATE'}, "STREETADDRESS_STATE"),
    erlang:put({?MODULE, 'CODE'}, "STREETADDRESS_CODE"),
    erlang:put({?MODULE, 'COUNTRY'}, "STREETADDRESS_COUNTRY"),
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

