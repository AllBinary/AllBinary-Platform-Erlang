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
% package org.allbinary.business.user.commerce.money.payment.types

-module('CreditCardTypeFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CreditCardTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'VISA'}, 'CreditCardType':new("Visa")),
    erlang:put({This, 'MASTERCARD'}, 'CreditCardType':new("MasterCard")),
    erlang:put({This, 'DISCOVER'}, 'CreditCardType':new("Discover")),
    erlang:put({This, 'AMERICANEXPRESS'}, 'CreditCardType':new("AMX")),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CreditCardTypeFactory', instance)).

