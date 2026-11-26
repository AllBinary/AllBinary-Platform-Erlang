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
% package views.admin.payment.gateways
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData
% import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData
% import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType
% import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewaysView').
-allbinary_package('views.admin.payment.gateways').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, paymentGatewayVector, undefined),
    ok.


new(TransformInfoInterface, GatewayVector) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, GatewayVector),
    This.

'$init'(This, TransformInfoInterface, GatewayVector) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, paymentGatewayVector}, GatewayVector).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            StoreName = (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):getStoreName(Target_N66446) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            PaymentGatewaysNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('PaymentGatewaysData', 'NAME'))),
            Size = (fun(Target_N66554) -> (erlang:get({Target_N66554, '$class'})):size(Target_N66554) end)(erlang:get({This, paymentGatewayVector})),
            lists:foreach(fun(Index) ->
                PaymentType = (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):get(Target_N66607, Index) end)(erlang:get({This, paymentGatewayVector})),
                HashMap = (erlang:get({PaymentType, '$class'})):toHashMap(PaymentType),
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'DEFAULT'}), (fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):getName(Target_N66749) end)((fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):getBasicPaymentType(Target_N66756) end)((fun(Target_N66763) -> (erlang:get({Target_N66763, '$class'})):getDefault(Target_N66763, StoreName) end)('PaymentTypeUtil':getInstance())))),
                PaymentGatewayNode = 'ModDomHelper':createNodeWithValueNodes(Document, (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):toString(Target_N66843) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), HashMap),
                (erlang:get({PaymentGatewaysNode, '$class'})):appendChild(PaymentGatewaysNode, PaymentGatewayNode)
            end, lists:seq(0, Size - 1)),
            throw({'$return', PaymentGatewaysNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):contains(Target_N67017, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67076) -> (erlang:get({Target_N67076, '$class'})):put(Target_N67076, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view payment gateways",
            case (fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):contains(Target_N67373, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67432) -> (erlang:get({Target_N67432, '$class'})):put(Target_N67432, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

