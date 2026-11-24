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
% package org.allbinary.data.tables.user.commerce.money.payment.gateway
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.data.tables.BasicDataTableInterface

-module('PaymentGatewayEntityInterface').
-allbinary_package('org.allbinary.data.tables.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicDataTableInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicDataTableInterface', Function, Arguments).


getPaymentGatewayInterface(This, StoreName, PaymentType) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, getPaymentGatewayInterface}).

findPaymentTypeVectorByStore(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, findPaymentTypeVectorByStore}).

remove(This, StoreName, PaymentType) when (is_list(StoreName) orelse StoreName =:= undefined) ->
    erlang:error({abstract_method, remove}).

add(This, PaymentGatewayInterface) ->
    erlang:error({abstract_method, add}).

update(This, PaymentGatewayInterface) ->
    erlang:error({abstract_method, update}).

