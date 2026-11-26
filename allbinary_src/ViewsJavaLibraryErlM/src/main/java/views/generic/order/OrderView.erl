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
% package views.generic.order
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.inventory.basket.Basket
% import org.allbinary.business.user.commerce.inventory.basket.BasketReview
% import org.allbinary.business.user.commerce.inventory.order.Order
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderView').
-allbinary_package('views.generic.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, order, undefined),
    allbinary_java:init_field(This, orderHistory, undefined),
    allbinary_java:init_field(This, basketReview, undefined),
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
        erlang:put({This, request}, (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):getRequest(Target_N66350) end)((erlang:get({This, '$class'})):getPageContext(This))),
        (erlang:get({This, '$class'})):getFormData(This).

% throws Exception
getFormData(This) ->
        erlang:put({local, ?MODULE, 'N66440', id}, (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):getParameter(Target_N66459, erlang:get(allbinary_java:static_key('OrderData', 'ID'))) end)(erlang:get({This, request}))),
        case (erlang:get({local, ?MODULE, 'N66440', id}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66440', id}, (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):getId(Target_N66552) end)((fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):getOrder(Target_N66559) end)((erlang:get({This, '$class'})):getWeblisketSession(This))));
            false -> ok
        end,
        erlang:put({This, order}, 'Order':new('Basket':new())),
        (fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):setId(Target_N66634, erlang:get({local, ?MODULE, 'N66440', id})) end)(erlang:get({This, order})).

toXmlNode(This, Document) ->
        try
        try
            OrderHistoryNode = (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):toXmlNode(Target_N66720, Document) end)(erlang:get({This, orderHistory})),
            Node = (erlang:get({Document, '$class'})):createElement(Document, (fun(Target_N66794) -> (erlang:get({Target_N66794, '$class'})):getPaymentMethod(Target_N66794) end)(erlang:get({This, orderHistory}))),
            (erlang:get({OrderHistoryNode, '$class'})):appendChild(OrderHistoryNode, (fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):toXmlNode(Target_N66851, Document) end)(erlang:get({This, basketReview}))),
            (erlang:get({Node, '$class'})):appendChild(Node, OrderHistoryNode),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):contains(Target_N66942, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):put(Target_N67001, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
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
            case (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):contains(Target_N67251, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67310) -> (erlang:get({Target_N67310, '$class'})):put(Target_N67310, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

