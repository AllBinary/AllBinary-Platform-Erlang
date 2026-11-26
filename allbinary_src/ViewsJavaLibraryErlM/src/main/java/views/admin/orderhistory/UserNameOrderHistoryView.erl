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
% package views.admin.orderhistory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.username.UserName
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserNameOrderHistoryView').
-allbinary_package('views.admin.orderhistory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['ValidationComponentInterface', 'DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, shipped, undefined),
    allbinary_java:init_field(This, partiallyShipped, undefined),
    allbinary_java:init_field(This, processing, undefined),
    allbinary_java:init_field(This, preprocessing, undefined),
    allbinary_java:init_field(This, cancelled, undefined),
    erlang:put({This, 'ON'}, "on"),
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
        erlang:put({This, request}, (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):getRequest(Target_N66656) end)((erlang:get({This, '$class'})):getPageContext(This))),
        erlang:put({This, userName}, (fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):getParameter(Target_N66704, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, preprocessing}, (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):getParameter(Target_N66762, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, shipped}, (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):getParameter(Target_N66820, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, partiallyShipped}, (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):getParameter(Target_N66878, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, processing}, (fun(Target_N66936) -> (erlang:get({Target_N66936, '$class'})):getParameter(Target_N66936, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, cancelled}, (fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):getParameter(Target_N66994, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME'))) end)(erlang:get({This, request}))).

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67198) -> (erlang:get({Target_N67198, '$class'})):contains(Target_N67198, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):put(Target_N67257, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlNode(This, Document) ->
        try
        try
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('OrderData', 'ORDERS'))),
            OrderHistoryEntity = 'OrderHistoryEntity':new(),
            OrderReviewVector = (erlang:get({OrderHistoryEntity, '$class'})):getOrders(OrderHistoryEntity, erlang:get({This, userName})),
            Size = (erlang:get({OrderReviewVector, '$class'})):size(OrderReviewVector),
            lists:foreach(fun(Index) ->
                OrderHistory = (erlang:get({OrderReviewVector, '$class'})):get(OrderReviewVector, Index),
                OrderHistoryNode = (erlang:get({OrderHistory, '$class'})):toXmlNode(OrderHistory, Document),
                OrderNode = (erlang:get({Document, '$class'})):createElement(Document, (erlang:get({OrderHistory, '$class'})):getPaymentMethod(OrderHistory)),
                (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({OrderHistory, '$class'})):toXmlNode(OrderHistory, Document))
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):contains(Target_N67910, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):putF(Target_N67969, "Attempt to View a users order history", This, "view") end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):contains(Target_N68525, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68584) -> (erlang:get({Target_N68584, '$class'})):put(Target_N68584, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        case (fun(Target_N68726) -> (erlang:get({Target_N68726, '$class'})):contains(Target_N68726, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68785) -> (erlang:get({Target_N68785, '$class'})):putF(Target_N68785, "Started", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case ((fun(Target_N68844) -> (erlang:get({Target_N68844, '$class'})):isValid(Target_N68844, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

validationInfo(This) ->
        try
        case (erlang:get({This, userName}) =:= undefined) of
            true ->
            throw({'$return', "No User Name Specified<br />"});
            false -> ok
        end,
        case ((fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):isValid(Target_N69109, erlang:get({This, userName})) end)('UserName':getInstance()) =:= false) of
            true ->
            throw({'$return', "Invalid User Name<br />"});
            false -> ok
        end,
        "Unknown Error<br />"
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'HttpStoreComponentView':getTransformInfoInterface(This).

