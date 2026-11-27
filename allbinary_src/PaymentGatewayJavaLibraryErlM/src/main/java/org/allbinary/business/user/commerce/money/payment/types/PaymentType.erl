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
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface
% import org.allbinary.logic.StdUtil

-module('PaymentType').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, basicPaymentType, undefined),
    allbinary_java:init_field(This, paymentTransactionInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, paymentProcessorInterfaceFactoryInterface, undefined),
    ok.


new(BasicPaymentType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicPaymentType),
    This.

'$init'(This, BasicPaymentType) ->
    init_fields(This),
        erlang:put({This, basicPaymentType}, BasicPaymentType),
        erlang:put({This, paymentTransactionInterfaceFactoryInterface}, undefined),
        erlang:put({This, paymentProcessorInterfaceFactoryInterface}, undefined),
        (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):add(Target_N66050, This) end)('PaymentTypeUtil':getInstance()).

new(BasicPaymentType, PaymentTransactionInterfaceFactoryInterface, PaymentProcessorInterfaceFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicPaymentType, PaymentTransactionInterfaceFactoryInterface, PaymentProcessorInterfaceFactoryInterface),
    This.

'$init'(This, BasicPaymentType, PaymentTransactionInterfaceFactoryInterface, PaymentProcessorInterfaceFactoryInterface) ->
    init_fields(This),
        erlang:put({This, basicPaymentType}, BasicPaymentType),
        erlang:put({This, paymentTransactionInterfaceFactoryInterface}, PaymentTransactionInterfaceFactoryInterface),
        erlang:put({This, paymentProcessorInterfaceFactoryInterface}, PaymentProcessorInterfaceFactoryInterface),
        (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):add(Target_N66210, This) end)('PaymentTypeUtil':getInstance()).

% throws Exception
getPaymentTransactionInterfaceFactoryInterface(This) ->
        case (erlang:get({This, paymentTransactionInterfaceFactoryInterface}) =:= undefined) of
            true ->
            erlang:error({'Exception', "PaymentTransactionInterfaceFactoryInterface is Null"});
            false -> ok
        end,
        erlang:get({This, paymentTransactionInterfaceFactoryInterface}).

% throws Exception
getPaymentProcessorInterfaceFactoryInterface(This) ->
        case (erlang:get({This, paymentProcessorInterfaceFactoryInterface}) =:= undefined) of
            true ->
            erlang:error({'Exception', "PaymentProcessorInterfaceFactoryInterface is Null"});
            false -> ok
        end,
        erlang:get({This, paymentProcessorInterfaceFactoryInterface}).

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):addAllList(Vector, (fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):toVector(Target_N66594) end)((erlang:get({This, '$class'})):getBasicPaymentType(This))),
        case (erlang:get({This, paymentTransactionInterfaceFactoryInterface}) =/= undefined) of
            true ->
            (erlang:get({Vector, '$class'})):add(Vector, 'Class':getName(erlang:get({erlang:get({This, paymentTransactionInterfaceFactoryInterface}), '$class'})));
            false -> ok
        end,
        case (erlang:get({This, paymentProcessorInterfaceFactoryInterface}) =/= undefined) of
            true ->
            (erlang:get({Vector, '$class'})):add(Vector, 'Class':getName(erlang:get({erlang:get({This, paymentProcessorInterfaceFactoryInterface}), '$class'})));
            false -> ok
        end,
        Vector.

toHashMap(This) ->
        HashMap = (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):createHashMap(Target_N66829) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):putAll(HashMap, (fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):toHashMap(Target_N66889) end)((erlang:get({This, '$class'})):getBasicPaymentType(This))),
        case (erlang:get({This, paymentTransactionInterfaceFactoryInterface}) =/= undefined) of
            true ->
            (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N66958) -> (erlang:get({Target_N66958, '$class'})):toString(Target_N66958) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE'))), 'Class':getName(erlang:get({erlang:get({This, paymentTransactionInterfaceFactoryInterface}), '$class'})));
            false -> ok
        end,
        case (erlang:get({This, paymentProcessorInterfaceFactoryInterface}) =/= undefined) of
            true ->
            (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N67062) -> (erlang:get({Target_N67062, '$class'})):toString(Target_N67062) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE'))), 'Class':getName(erlang:get({erlang:get({This, paymentProcessorInterfaceFactoryInterface}), '$class'})));
            false -> ok
        end,
        HashMap.

getBasicPaymentType(This) ->
        erlang:get({This, basicPaymentType}).

