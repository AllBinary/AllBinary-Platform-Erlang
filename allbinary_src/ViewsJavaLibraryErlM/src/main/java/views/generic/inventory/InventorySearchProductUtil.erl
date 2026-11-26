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
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.StoreTransformer
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventorySearchProductUtil').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InventorySearchProductUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'ITEM_NOT_FOUND'}, "Item Not Found."),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('InventorySearchProductUtil', instance)).

% throws Exception
getProduct(This, AbeClientInformation, SearchRequest, Product) when (is_list(Product) orelse Product =:= undefined) ->
        try
        try
            InventoryEntityInterface = (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):getInventoryEntityInstance(Target_N66526) end)('InventoryEntityFactory':getInstance()),
            ItemInterface = (erlang:get({InventoryEntityInterface, '$class'})):getItem(InventoryEntityInterface, Product),
            case (ItemInterface =/= undefined) of
                true ->
                ViewDocumentInterface = 'TransformStoreDocumentFactory':getInstance(SearchRequest),
                (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):appendChild(Target_N66723, (fun(Target_N66748) -> (erlang:get({Target_N66748, '$class'})):toXmlNode(Target_N66748, (erlang:get({ViewDocumentInterface, '$class'})):getDoc(ViewDocumentInterface)) end)('BasicItemView':new(ItemInterface, 'BasicArrayListD':new()))) end)((erlang:get({ViewDocumentInterface, '$class'})):getBaseNode(ViewDocumentInterface)),
                Success = 'XmlDocumentHelper':toString((erlang:get({ViewDocumentInterface, '$class'})):getDoc(ViewDocumentInterface)),
                OutputStr = (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):translate(Target_N66886, Success) end)('StoreTransformer':new(AbeClientInformation, 'TransformInfoHttpSearch':new(SearchRequest))),
                throw({'$return', OutputStr});
                false ->
                throw({'$return', erlang:get({This, 'ITEM_NOT_FOUND'})})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):contains(Target_N67009, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):put(Target_N67068, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getProduct", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', "Failed to getProduct"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

