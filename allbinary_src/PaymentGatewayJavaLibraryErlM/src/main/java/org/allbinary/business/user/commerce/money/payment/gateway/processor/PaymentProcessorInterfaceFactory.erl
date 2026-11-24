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
% package org.allbinary.business.user.commerce.money.payment.gateway.processor
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory
% import org.allbinary.business.user.commerce.money.payment.types.PaymentType
% import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentProcessorInterfaceFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.processor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'PaymentProcessorInterfaceFactory':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('PaymentProcessorInterfaceFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, TransformInfoInterface) ->
        try
        try
            PaymentTransactionInterface = (fun(Target_N66237) -> (get({Target_N66237, '$class'})):getInstance(Target_N66237, TransformInfoInterface) end)('PaymentTransactionInterfaceRequestFactory':getInstance()),
            GatewayName = (fun(Target_N66299) -> (get({Target_N66299, '$class'})):getPaymentMethod(Target_N66299) end)((get({PaymentTransactionInterface, '$class'})):getOrderHistory(PaymentTransactionInterface)),
            case (not (fun(Target_N66350) -> (get({Target_N66350, '$class'})):isEmpty(Target_N66350, GatewayName) end)('StringValidationUtil':getInstance())) of
                true ->
                PaymentType = (fun(Target_N66402) -> (get({Target_N66402, '$class'})):get(Target_N66402, GatewayName) end)('PaymentTypeUtil':getInstance()),
                PaymentProcessorInterfaceFactoryInterface = (get({PaymentType, '$class'})):getPaymentProcessorInterfaceFactoryInterface(PaymentType),
                throw({'$return', (get({PaymentProcessorInterfaceFactoryInterface, '$class'})):getInstance(PaymentProcessorInterfaceFactoryInterface, TransformInfoInterface, PaymentTransactionInterface)});
                false -> ok
            end,
            erlang:error({'Exception', "Error Getting PaymentProcessorInterface"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66592) -> (get({Target_N66592, '$class'})):contains(Target_N66592, get({'LogConfigTypeFactory':getInstance(), 'PAYMENTERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'GET_INSTANCE'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

