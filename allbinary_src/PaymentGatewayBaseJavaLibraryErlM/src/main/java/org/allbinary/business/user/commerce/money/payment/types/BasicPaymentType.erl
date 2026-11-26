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
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.string.CommonSeps

-module('BasicPaymentType').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.types').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, value, undefined),
    allbinary_java:init_field(This, paymentGatewayInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, paymentGatewayDomNodeFactoryInterface, undefined),
    ok.


new(PaymentMethod) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PaymentMethod),
    This.

'$init'(This, PaymentMethod) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, PaymentMethod).

new(PaymentMethod, PaymentGatewayInterfaceFactoryInterface, PaymentGatewayDomNodeFactoryInterface) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PaymentMethod, PaymentGatewayInterfaceFactoryInterface, PaymentGatewayDomNodeFactoryInterface),
    This.

'$init'(This, PaymentMethod, PaymentGatewayInterfaceFactoryInterface, PaymentGatewayDomNodeFactoryInterface) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, PaymentMethod),
        erlang:put({This, paymentGatewayInterfaceFactoryInterface}, PaymentGatewayInterfaceFactoryInterface),
        erlang:put({This, paymentGatewayDomNodeFactoryInterface}, PaymentGatewayDomNodeFactoryInterface).

init(This, PaymentMethod) when (is_list(PaymentMethod) orelse PaymentMethod =:= undefined) ->
        HashMap = (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):createHashMap(Target_N66323) end)('StdUtil':getInstance()),
        UNDERSCORE = "_",
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'CommonSeps':getInstance(), 'SPACE'}), UNDERSCORE),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'}), UNDERSCORE),
        (erlang:get({HashMap, '$class'})):put(HashMap, "-", UNDERSCORE),
        Replace = 'Replace':new(HashMap),
        erlang:put({This, name}, (erlang:get({Replace, '$class'})):all(Replace, PaymentMethod)),
        erlang:put({This, value}, PaymentMethod),
        (fun(Target_N66674) -> (erlang:get({Target_N66674, '$class'})):add(Target_N66674, This) end)('BasicPaymentTypeUtil':getInstance()).

getName(This) ->
        erlang:get({This, name}).

getValue(This) ->
        erlang:get({This, value}).

% throws Exception
getPaymentGatewayInterfaceFactoryInterface(This) ->
        case (erlang:get({This, paymentGatewayInterfaceFactoryInterface}) =:= undefined) of
            true ->
            erlang:error({'Exception', "PaymentGatewayInterfaceFactoryInterface is Null"});
            false -> ok
        end,
        erlang:get({This, paymentGatewayInterfaceFactoryInterface}).

% throws Exception
getPaymentGatewayDomNodeFactoryInterface(This) ->
        case (erlang:get({This, paymentGatewayDomNodeFactoryInterface}) =:= undefined) of
            true ->
            erlang:error({'Exception', "PaymentGatewayDomNodeFactoryInterface is Null"});
            false -> ok
        end,
        erlang:get({This, paymentGatewayDomNodeFactoryInterface}).

getKey(This) ->
        (erlang:get({This, '$class'})):getName(This).

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, name})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, value})),
        Vector.

toHashMap(This) ->
        HashMap = (fun(Target_N67263) -> (erlang:get({Target_N67263, '$class'})):createHashMap(Target_N67263) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):toString(Target_N67323) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), erlang:get({This, name})),
        (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N67381) -> (erlang:get({Target_N67381, '$class'})):toString(Target_N67381) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'VALUE'))), erlang:get({This, value})),
        HashMap.

toString(This) ->
        erlang:get({This, name}).

