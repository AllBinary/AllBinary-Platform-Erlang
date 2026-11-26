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
% package org.allbinary.business.user.commerce.money.payment

-module('PaymentData').
-allbinary_package('org.allbinary.business.user.commerce.money.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MIN'}, 4),
    erlang:put({?MODULE, 'MAX'}, 19),
    erlang:put({?MODULE, 'ADDNEW'}, "Add New Payment"),
    erlang:put({?MODULE, 'VIEW'}, "View Payment"),
    erlang:put({?MODULE, 'SELECT'}, "Select Payment"),
    erlang:put({?MODULE, 'CHANGE'}, "Change Payment"),
    erlang:put({?MODULE, 'PAYMENT'}, "PAYMENT"),
    erlang:put({?MODULE, 'METHOD'}, "PAYMENT_METHOD"),
    erlang:put({?MODULE, 'ID'}, "PAYMENT_ID"),
    erlang:put({?MODULE, 'NUMBER'}, "PAYMENT_NUMBER"),
    erlang:put({?MODULE, 'NAME'}, "PAYMENT_NAME"),
    erlang:put({?MODULE, 'TYPE'}, "PAYMENT_TYPE"),
    erlang:put({?MODULE, 'EXPIRATION'}, "PAYMENT_EXPIRATION"),
    erlang:put({?MODULE, 'TENDERTYPE'}, "PAYMENT_TENDERTYPE"),
    erlang:put({?MODULE, 'TRANSACTIONTYPE'}, "PAYMENT_TRANSACTIONTYPE"),
    erlang:put({?MODULE, 'ABA'}, "PAYMENT_ABA"),
    erlang:put({?MODULE, 'ACCOUNT'}, "PAYMENT_ACCOUNT"),
    erlang:put({?MODULE, 'ACCOUNTTYPE'}, "PAYMENT_ACCOUNTTYPE"),
    erlang:put({?MODULE, 'AUTHORIZATIONCODE'}, "PAYMENT_AUTHORIZATIONCODE"),
    erlang:put({?MODULE, 'CHECKNUMBER'}, "PAYMENT_CHECKNUMBER"),
    erlang:put({?MODULE, 'CHECKTYPE'}, "PAYMENT_CHECKTYPE"),
    erlang:put({?MODULE, 'DRIVERSLICENSE'}, "PAYMENT_DRIVERSLICENSE"),
    erlang:put({?MODULE, 'MAGNETICINKCHECKREADER'}, "PAYMENT_MAGNETICINKCHECKREADER"),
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


