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
% package views.generic.inventory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.user.commerce.inventory.InventoryData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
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

-module('InventoryView').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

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
toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):contains(Target_N66413, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):putF(Target_N66472, "Starting", This, "toXmlNode") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            InventoryEntityInterface = (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):getInventoryEntityInstance(Target_N66520) end)('InventoryEntityFactory':getInstance()),
            InventoryNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('InventoryData', 'INVENTORY'))),
            ItemVector = (erlang:get({InventoryEntityInterface, '$class'})):getItems(InventoryEntityInterface, 'StoreFrontFactory':getInstance((fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):getStoreName(Target_N66667) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))),
            (erlang:get({InventoryNode, '$class'})):appendChild(InventoryNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE')), (fun(Target_N66767) -> (erlang:get({Target_N66767, '$class'})):toString(Target_N66767) end)((erlang:get({ItemVector, '$class'})):size(ItemVector)))),
            Size = (erlang:get({ItemVector, '$class'})):size(ItemVector),
            lists:foreach(fun(Index) ->
                ItemInterface = (erlang:get({ItemVector, '$class'})):get(ItemVector, Index),
                case (ItemInterface =/= undefined) of
                    true ->
                    Node = (fun(Target_N67014) -> (erlang:get({Target_N67014, '$class'})):toXmlNode(Target_N67014, Document) end)('BasicItemView':new(ItemInterface, 'BasicArrayListD':new())),
                    (erlang:get({InventoryNode, '$class'})):appendChild(InventoryNode, Node);
                    false ->
                    (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):putF(Target_N66962, "Inventory", This, "toXmlNode") end)(erlang:get({This, logUtil}))
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', InventoryNode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):contains(Target_N67211, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):put(Target_N67270, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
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
            Error = "Failed to view Inventory",
            case (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):contains(Target_N67567, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):put(Target_N67626, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

