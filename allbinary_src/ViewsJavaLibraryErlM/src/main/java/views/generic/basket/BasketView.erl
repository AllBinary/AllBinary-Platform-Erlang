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
% package views.generic.basket
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasketView').
-allbinary_package('views.generic.basket').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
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
        erlang:put({This, request}, (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getRequest(Target_N66523) end)((erlang:get({This, '$class'})):getPageContext(This))).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            InventoryEntity = (fun(Target_N66629) -> (erlang:get({Target_N66629, '$class'})):getInventoryEntityInstance(Target_N66629) end)('InventoryEntityFactory':getInstance()),
            BasketInterface = (fun(Target_N66680) -> (erlang:get({Target_N66680, '$class'})):getBasket(Target_N66680) end)((fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):getOrder(Target_N66687) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            BasketNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'BASKET'))),
            ItemsAndNumberInBasket = (erlang:get({BasketInterface, '$class'})):getItems(BasketInterface),
            erlang:put({local, ?MODULE, 'N66602', numberOfResults}, 1),
            Items = (erlang:get({ItemsAndNumberInBasket, '$class'})):keySet(ItemsAndNumberInBasket),
            ProductArray = (erlang:get({Items, '$class'})):toArray(Items),
            Size = array:size(ProductArray),
            lists:foreach(fun(Index) ->
                Product = allbinary_java:to_string(array:get(Index, ProductArray)),
                ItemInterface = (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, Product),
                case (ItemInterface =/= undefined) of
                    true ->
                    BasicItemView = 'BasicItemView':new(ItemInterface, 'BasicArrayListD':new()),
                    Node = (erlang:get({BasicItemView, '$class'})):toXmlNode(BasicItemView, Document),
                    NumberInBasket = (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):toString(Target_N67343) end)((erlang:get({BasketInterface, '$class'})):getNumberOf(BasketInterface, Product)),
                    (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('BasketData', 'ITEMTOTALINBASKET')), NumberInBasket)),
                    ItemPrice = (erlang:get({ItemInterface, '$class'})):getPrice(ItemInterface),
                    ItemTotal = 'Money':new(ItemPrice),
                    (erlang:get({ItemTotal, '$class'})):multiply(ItemTotal, (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):intValue(Target_N67585) end)((erlang:get({BasketInterface, '$class'})):getNumberOf(BasketInterface, Product))),
                    (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('BasketData', 'ITEMTOTAL')), (erlang:get({ItemTotal, '$class'})):toString(ItemTotal))),
                    (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, Node);
                    false ->
                    (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):putF(Target_N67162, allbinary_java:string_concat(["Product Failed: ", Product]), This, "toXmlNode") end)(erlang:get({This, logUtil}))
                end,
                erlang:put({local, ?MODULE, 'N66602', numberOfResults}, erlang:get({local, ?MODULE, 'N66602', numberOfResults}) + 1)
            end, lists:seq(0, Size - 1)),
            TotalNumberNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS'))),
            TotalNumberTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):toString(Target_N67912) end)((erlang:get({BasketInterface, '$class'})):getNumberOfItems(BasketInterface))),
            (erlang:get({TotalNumberNode, '$class'})):appendChild(TotalNumberNode, TotalNumberTextNode),
            TotalWeightNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'TOTALWEIGHT'))),
            TotalWeightTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):toString(Target_N68075) end)((erlang:get({BasketInterface, '$class'})):getTotalWeight(BasketInterface))),
            (erlang:get({TotalWeightNode, '$class'})):appendChild(TotalWeightNode, TotalWeightTextNode),
            SubTotalNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'SUBTOTAL'))),
            SubTotalTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, (fun(Target_N68238) -> (erlang:get({Target_N68238, '$class'})):toString(Target_N68238) end)((erlang:get({BasketInterface, '$class'})):getSubTotal(BasketInterface))),
            (erlang:get({SubTotalNode, '$class'})):appendChild(SubTotalNode, SubTotalTextNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, TotalNumberNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, TotalWeightNode),
            (erlang:get({BasketNode, '$class'})):appendChild(BasketNode, SubTotalNode),
            throw({'$return', BasketNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68431) -> (erlang:get({Target_N68431, '$class'})):contains(Target_N68431, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68490) -> (erlang:get({Target_N68490, '$class'})):put(Target_N68490, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N68756) -> (erlang:get({Target_N68756, '$class'})):contains(Target_N68756, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68815) -> (erlang:get({Target_N68815, '$class'})):put(Target_N68815, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

