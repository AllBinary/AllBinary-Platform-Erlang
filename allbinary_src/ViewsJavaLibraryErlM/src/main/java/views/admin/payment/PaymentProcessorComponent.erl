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
% package views.admin.payment
% import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterface
% import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentProcessorComponent').
-allbinary_package('views.admin.payment').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpStoreComponentView']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
addDomNodeInterfaces(This) ->
        PaymentProcessorInterface = (fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):getInstance(Target_N66112, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('PaymentProcessorInterfaceFactory':getInstance()),
        (erlang:get({PaymentProcessorInterface, '$class'})):process(PaymentProcessorInterface),
        HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        (fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):removeBasket(Target_N66243) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getWeblisketSession(HttpTransformInfoInterface)),
        (erlang:get({This, '$class'})):addDomNodeInterface(This, PaymentProcessorInterface).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):contains(Target_N66395, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):put(Target_N66454, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

