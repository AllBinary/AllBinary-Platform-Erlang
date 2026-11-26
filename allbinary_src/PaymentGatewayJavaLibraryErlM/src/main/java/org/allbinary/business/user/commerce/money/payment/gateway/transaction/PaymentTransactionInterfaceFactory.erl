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
% package org.allbinary.business.user.commerce.money.payment.gateway.transaction
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.money.payment.types.PaymentType
% import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentTransactionInterfaceFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.transaction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PaymentTransactionInterfaceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PaymentTransactionInterfaceFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, OrderReview) ->
        try
        try
            GatewayName = (erlang:get({OrderReview, '$class'})):getPaymentMethod(OrderReview),
            case (GatewayName =/= undefined) of
                true ->
                PaymentType = (fun(Target_N66169) -> (erlang:get({Target_N66169, '$class'})):get(Target_N66169, GatewayName) end)('PaymentTypeUtil':getInstance()),
                PaymentTransactionInterfaceFactoryInterface = (erlang:get({PaymentType, '$class'})):getPaymentTransactionInterfaceFactoryInterface(PaymentType),
                PaymentTransactionInterface = (erlang:get({PaymentTransactionInterfaceFactoryInterface, '$class'})):getInstance(PaymentTransactionInterfaceFactoryInterface, OrderReview),
                throw({'$return', PaymentTransactionInterface});
                false -> ok
            end,
            erlang:error({'Exception', allbinary_java:string_concat([allbinary_java:string_concat(["Failed to create PaymentTransactionInterface: ", "GatewayName is: "]), GatewayName])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):contains(Target_N66396, erlang:get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66505) -> (erlang:get({Target_N66505, '$class'})):put(Target_N66505, "Failed to generate test data", This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

