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

-module('TransactionTypeFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransactionTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SALE'}, 'TransactionType':new("Sale")),
    erlang:put({This, 'CREDIT'}, 'TransactionType':new("Credit")),
    erlang:put({This, 'AUTHORIZATION'}, 'TransactionType':new("Authorization")),
    erlang:put({This, 'DELAYEDCAPTURE'}, 'TransactionType':new("Delayed Capture")),
    erlang:put({This, 'VOID'}, 'TransactionType':new("Void")),
    erlang:put({This, 'INQUIRY'}, 'TransactionType':new("Inquiry")),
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
        erlang:get(allbinary_java:static_key('TransactionTypeFactory', instance)).

