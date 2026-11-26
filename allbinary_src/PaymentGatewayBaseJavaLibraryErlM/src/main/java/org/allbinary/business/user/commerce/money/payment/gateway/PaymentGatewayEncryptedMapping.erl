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
% package org.allbinary.business.user.commerce.money.payment.gateway
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface

-module('PaymentGatewayEncryptedMapping').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, paymentGatewayInterface, undefined),
    ok.


new(PaymentGatewayInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PaymentGatewayInterface),
    This.

'$init'(This, PaymentGatewayInterface) ->
    init_fields(This),
        erlang:put({This, paymentGatewayInterface}, PaymentGatewayInterface).

% throws Exception
toHashMap(This) ->
        (fun(Target_N65825) -> (erlang:get({Target_N65825, '$class'})):toHashMap(Target_N65825, true) end)(erlang:get({This, paymentGatewayInterface})).

toVector(This) ->
        (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):toVector(Target_N65900, true) end)(erlang:get({This, paymentGatewayInterface})).

% throws Exception
getKey(This) ->
        (fun(Target_N65967) -> (erlang:get({Target_N65967, '$class'})):getKey(Target_N65967) end)(erlang:get({This, paymentGatewayInterface})).

