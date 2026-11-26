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
% package views.generic.order.history
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderHistoryView').
-allbinary_package('views.generic.order.history').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, shipped, undefined),
    allbinary_java:init_field(This, partiallyShipped, undefined),
    allbinary_java:init_field(This, processing, undefined),
    allbinary_java:init_field(This, preprocessing, undefined),
    allbinary_java:init_field(This, cancelled, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, request}, (fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):getRequest(Target_N66485) end)((erlang:get({This, '$class'})):getPageContext(This))),
        erlang:put({This, preprocessing}, (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):getParameter(Target_N66533, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, shipped}, (fun(Target_N66591) -> (erlang:get({Target_N66591, '$class'})):getParameter(Target_N66591, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, partiallyShipped}, (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):getParameter(Target_N66649, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, processing}, (fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):getParameter(Target_N66707, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, cancelled}, (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):getParameter(Target_N66765, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME'))) end)(erlang:get({This, request}))).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('OrderData', 'ORDERS'))),
            OrderHistoryEntity = 'OrderHistoryEntity':new(),
            OrderReviewVector = (erlang:get({OrderHistoryEntity, '$class'})):getOrders(OrderHistoryEntity, (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):getUserName(Target_N67016) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            Size = (erlang:get({OrderReviewVector, '$class'})):size(OrderReviewVector),
            lists:foreach(fun(Index) ->
                OrderHistory = (erlang:get({OrderReviewVector, '$class'})):get(OrderReviewVector, Index),
                OrderHistoryNode = (erlang:get({OrderHistory, '$class'})):toXmlNode(OrderHistory, Document),
                OrderNode = (erlang:get({Document, '$class'})):createElement(Document, (erlang:get({OrderHistory, '$class'})):getPaymentMethod(OrderHistory)),
                (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({OrderHistory, '$class'})):toXmlNode(OrderHistory, Document))
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N67412) -> (erlang:get({Target_N67412, '$class'})):contains(Target_N67412, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67471) -> (erlang:get({Target_N67471, '$class'})):putF(Target_N67471, "Attempt to View a users order history", This, "view") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEWNAME')), erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW')))),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):contains(Target_N68027, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68086) -> (erlang:get({Target_N68086, '$class'})):put(Target_N68086, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68359) -> (erlang:get({Target_N68359, '$class'})):contains(Target_N68359, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):put(Target_N68418, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

