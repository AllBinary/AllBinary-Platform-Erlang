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

-module('CreditCardType').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAXLEN'}, 19),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(CardType) when (is_list(CardType) orelse CardType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CardType),
    This.

'$init'(This, CardType) when (is_list(CardType) orelse CardType =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, CardType).

toString(This) ->
        erlang:get({This, name}).

