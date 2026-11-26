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
% package views.admin.payment.gateway
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayComponent').
-allbinary_package('views.admin.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpStoreComponentView']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, paymentGatewayInterface, undefined),
    ok.


new(TransformInfoInterface, PaymentGatewayInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, PaymentGatewayInterface),
    This.

'$init'(This, TransformInfoInterface, PaymentGatewayInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, paymentGatewayInterface}, PaymentGatewayInterface).

% throws Exception
addDomNodeInterfaces(This) ->
        PaymentType = (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):get(Target_N66252, (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):getName(Target_N66277) end)(erlang:get({This, paymentGatewayInterface}))) end)('BasicPaymentTypeUtil':getInstance()),
        PaymentGatewayDomNodeFactoryInterface = (erlang:get({PaymentType, '$class'})):getPaymentGatewayDomNodeFactoryInterface(PaymentType),
        DomNodeInterface = (erlang:get({PaymentGatewayDomNodeFactoryInterface, '$class'})):getInstance(PaymentGatewayDomNodeFactoryInterface, erlang:get({This, paymentGatewayInterface})),
        (erlang:get({This, '$class'})):addDomNodeInterface(This, DomNodeInterface).

view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view payment gateway",
            case (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):contains(Target_N66572, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):put(Target_N66631, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

