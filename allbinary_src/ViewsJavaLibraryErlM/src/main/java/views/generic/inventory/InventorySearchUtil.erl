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
% import java.util.HashMap
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.InventoryData
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchData
% import org.allbinary.logic.control.search.SearchParams
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.StoreTransformer
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventorySearchUtil').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InventorySearchUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonPhoneStrings}, 'CommonPhoneStrings':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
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
        erlang:get(allbinary_java:static_key('InventorySearchUtil', instance)).

% throws Exception
getBasicItemIdColumn(This, SearchRequest) ->
        InventoryEntityInterface = (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):getInventoryEntityInstance(Target_N67104) end)('InventoryEntityFactory':getInstance()),
        StoreFrontInterface = (erlang:get({SearchRequest, '$class'})):getStoreFront(SearchRequest),
        InventorySearchUtil = 'InventoryColumnUtil':getInstance(),
        Column = (erlang:get({InventorySearchUtil, '$class'})):getColumnWhereLike(InventorySearchUtil, InventoryEntityInterface, (erlang:get({StoreFrontInterface, '$class'})):getCategoryPath(StoreFrontInterface), erlang:get({erlang:get({This, basicItemData}), 'ID'})),
        case (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):contains(Target_N67319, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):putF(Target_N67378, allbinary_java:string_concat(["Number Of Items Found: ", (erlang:get({Column, '$class'})):size(Column)]), This, "search") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        SubStoreVector = (erlang:get({StoreFrontInterface, '$class'})):getSubStores(StoreFrontInterface),
        Size = (erlang:get({SubStoreVector, '$class'})):size(SubStoreVector),
        lists:foreach(fun(Index) ->
            SubStore = (erlang:get({SubStoreVector, '$class'})):get(SubStoreVector, Index),
            SubstoreIdColumn = (erlang:get({InventorySearchUtil, '$class'})):getColumnWhereLike(InventorySearchUtil, InventoryEntityInterface, SubStore, erlang:get({erlang:get({This, basicItemData}), 'ID'})),
            (erlang:get({Column, '$class'})):addAllList(Column, SubstoreIdColumn)
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N67770) -> (erlang:get({Target_N67770, '$class'})):contains(Target_N67770, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67829) -> (erlang:get({Target_N67829, '$class'})):putF(Target_N67829, allbinary_java:string_concat(["Number Of Items Found Including SubStores: ", (erlang:get({Column, '$class'})):size(Column)]), This, "search") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Column.

% throws Exception
getNoResults(This, ViewDocumentInterface, InventoryNode) ->
        (erlang:get({InventoryNode, '$class'})):appendChild(InventoryNode, 'ModDomHelper':createNameValueNodes((erlang:get({ViewDocumentInterface, '$class'})):getDoc(ViewDocumentInterface), erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_PAGES')), erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}))),
        (erlang:get({InventoryNode, '$class'})):appendChild(InventoryNode, 'ModDomHelper':createNameValueNodes((erlang:get({ViewDocumentInterface, '$class'})):getDoc(ViewDocumentInterface), erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS')), erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}))),
        Success = 'XmlDocumentHelper':toString((erlang:get({ViewDocumentInterface, '$class'})):getDoc(ViewDocumentInterface)),
        case (fun(Target_N68215) -> (erlang:get({Target_N68215, '$class'})):contains(Target_N68215, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68274) -> (erlang:get({Target_N68274, '$class'})):putF(Target_N68274, allbinary_java:string_concat(["No Results Xml: ", Success]), This, "search") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Success.

search(This, AbeClientInformation, SearchRequest, Column) ->
        try
        try
            InventoryEntityInterface = (fun(Target_N68433) -> (erlang:get({Target_N68433, '$class'})):getInventoryEntityInstance(Target_N68433) end)('InventoryEntityFactory':getInstance()),
            SearchParams = (erlang:get({SearchRequest, '$class'})):getParams(SearchRequest),
            StartPage = (fun(Target_N68527) -> (erlang:get({Target_N68527, '$class'})):intValue(Target_N68527) end)((erlang:get({SearchParams, '$class'})):getStartPageInt(SearchParams)),
            erlang:put({local, ?MODULE, 'N68406', endPage}, (fun(Target_N68574) -> (erlang:get({Target_N68574, '$class'})):intValue(Target_N68574) end)((erlang:get({SearchParams, '$class'})):getEndPageInt(SearchParams))),
            erlang:put({local, ?MODULE, 'N68406', pageLength}, (fun(Target_N68621) -> (erlang:get({Target_N68621, '$class'})):intValue(Target_N68621) end)((erlang:get({SearchParams, '$class'})):getLengthInt(SearchParams))),
            erlang:put({local, ?MODULE, 'N68406', savedPagesInRange}, 0),
            ColumnValueHashMap = (erlang:get({SearchParams, '$class'})):get(SearchParams),
            erlang:put({local, ?MODULE, 'N68406', keyword}, (fun(Target_N68742) -> (erlang:get({Target_N68742, '$class'})):all(Target_N68742, (erlang:get({ColumnValueHashMap, '$class'})):get(ColumnValueHashMap, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}))) end)('Replace':new("-", erlang:get({'CommonSeps':getInstance(), 'SPACE'})))),
            case (fun(Target_N68862) -> (erlang:get({Target_N68862, '$class'})):isEmpty(Target_N68862, erlang:get({local, ?MODULE, 'N68406', keyword})) end)('StringValidationUtil':getInstance()) of
                true ->
                throw({'$return', undefined});
                false -> ok
            end,
            StringBuffer = 'StringMaker':new(),
            case (StartPage >= 0) of
                true ->
                case (erlang:get({local, ?MODULE, 'N68406', pageLength}) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68406', pageLength}, erlang:get(allbinary_java:static_key('SearchData', 'DEFAULT_PAGE_LENGTH')));
                    false -> ok
                end,
                MAXPAGES = 100,
                erlang:put({local, ?MODULE, 'N68406', productListingPages}, array:new(MAXPAGES, {default, undefined})),
                erlang:put({local, ?MODULE, 'N68406', documents}, array:new(MAXPAGES, {default, undefined})),
                erlang:put({local, ?MODULE, 'N68406', inventoryNodes}, array:new(MAXPAGES, {default, undefined})),
                erlang:put({local, ?MODULE, 'N68406', keyword}, string:uppercase(erlang:get({local, ?MODULE, 'N68406', keyword}))),
                erlang:put({local, ?MODULE, 'N68406', lastPage}, (-1)),
                erlang:put({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}, 0),
                erlang:put({local, ?MODULE, 'N68406', numberOfResults}, 0),
                erlang:put({local, ?MODULE, 'N68406', viewDocumentInterface}, 'TransformStoreDocumentFactory':getInstance(SearchRequest)),
                erlang:put({local, ?MODULE, 'N68406', inventoryNode}, (fun(Target_N69471) -> (erlang:get({Target_N69471, '$class'})):createElement(Target_N69471, erlang:get(allbinary_java:static_key('InventoryData', 'INVENTORY'))) end)((fun(Target_N69478) -> (erlang:get({Target_N69478, '$class'})):getDoc(Target_N69478) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})))),
                (fun(Target_N69533) -> (erlang:get({Target_N69533, '$class'})):appendChild(Target_N69533, erlang:get({local, ?MODULE, 'N68406', inventoryNode})) end)((fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):getBaseNode(Target_N69540) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface}))),
                (fun(Target_N69572) -> (erlang:get({Target_N69572, '$class'})):appendChild(Target_N69572, 'ModDomHelper':createNameValueNodes((fun(Target_N69606) -> (erlang:get({Target_N69606, '$class'})):getDoc(Target_N69606) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get(allbinary_java:static_key('SearchData', 'PAGE')), (erlang:get({StartPage, '$class'})):toString(StartPage))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode})),
                case ((erlang:get({SearchRequest, '$class'})):getFileBaseName(SearchRequest) =/= undefined) of
                    true ->
                    (fun(Target_N69709) -> (erlang:get({Target_N69709, '$class'})):appendChild(Target_N69709, (erlang:get({SearchRequest, '$class'})):getFileBaseNameNode(SearchRequest, (fun(Target_N69743) -> (erlang:get({Target_N69743, '$class'})):getDoc(Target_N69743) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68406', currentPage}, (-1)),
                Size = (erlang:get({Column, '$class'})):size(Column),
                try lists:foreach(fun(Index) ->
                    Product = allbinary_java:to_string((erlang:get({Column, '$class'})):get(Column, Index)),
                    ItemInterface = (erlang:get({InventoryEntityInterface, '$class'})):getItem(InventoryEntityInterface, Product),
                    erlang:put({local, ?MODULE, 'N68406', keywords}, (erlang:get({ItemInterface, '$class'})):getKeywords(ItemInterface)),
                    erlang:put({local, ?MODULE, 'N68406', keywords}, string:uppercase(erlang:get({local, ?MODULE, 'N68406', keywords}))),
                    case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N68406', keywords}), erlang:get({local, ?MODULE, 'N68406', keyword})) =/= (-1)) of
                        true ->
                        case (((erlang:get({local, ?MODULE, 'N68406', currentPage}) + 1) >= StartPage) andalso ((erlang:get({local, ?MODULE, 'N68406', currentPage}) + 1) =< erlang:get({local, ?MODULE, 'N68406', endPage}))) of
                            true ->
                            ItemNode = (fun(Target_N70201) -> (erlang:get({Target_N70201, '$class'})):toXmlNode(Target_N70201, (fun(Target_N70245) -> (erlang:get({Target_N70245, '$class'})):getDoc(Target_N70245) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface}))) end)('BasicItemView':new(ItemInterface, 'BasicArrayListD':new())),
                            (erlang:get({ItemNode, '$class'})):appendChild(ItemNode, 'ModDomHelper':createNameValueNodes((fun(Target_N70316) -> (erlang:get({Target_N70316, '$class'})):getDoc(Target_N70316) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get(allbinary_java:static_key('BasketData', 'ITEMTOTALINBASKET')), erlang:get({erlang:get({This, commonPhoneStrings}), 'ONE'}))),
                            (fun(Target_N70375) -> (erlang:get({Target_N70375, '$class'})):appendChild(Target_N70375, (erlang:get({ItemNode, '$class'})):cloneNode(ItemNode, true)) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode}));
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N68406', currentPage}, (((((erlang:get({local, ?MODULE, 'N68406', numberOfResults}) + 1)) div erlang:get({local, ?MODULE, 'N68406', pageLength}))) - 1)),
                        erlang:put({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}, erlang:get({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}) + 1),
                        case (erlang:get({local, ?MODULE, 'N68406', lastPage}) < erlang:get({local, ?MODULE, 'N68406', currentPage})) of
                            true ->
                            case ((erlang:get({local, ?MODULE, 'N68406', currentPage}) >= StartPage) andalso (erlang:get({local, ?MODULE, 'N68406', currentPage}) =< erlang:get({local, ?MODULE, 'N68406', endPage}))) of
                                true ->
                                (fun(Target_N70593) -> (erlang:get({Target_N70593, '$class'})):appendChild(Target_N70593, 'ModDomHelper':createNameValueNodes((fun(Target_N70627) -> (erlang:get({Target_N70627, '$class'})):getDoc(Target_N70627) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE')), (fun(Target_N70659) -> (erlang:get({Target_N70659, '$class'})):toString(Target_N70659) end)(erlang:get({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage})))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode})),
                                erlang:put({local, ?MODULE, 'N68406', documents}, array:set(erlang:get({local, ?MODULE, 'N68406', currentPage}), (fun(Target_N70726) -> (erlang:get({Target_N70726, '$class'})):getDoc(Target_N70726) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get({local, ?MODULE, 'N68406', documents}))),
                                erlang:put({local, ?MODULE, 'N68406', inventoryNodes}, array:set(erlang:get({local, ?MODULE, 'N68406', currentPage}), erlang:get({local, ?MODULE, 'N68406', inventoryNode}), erlang:get({local, ?MODULE, 'N68406', inventoryNodes}))),
                                erlang:put({local, ?MODULE, 'N68406', savedPagesInRange}, erlang:get({local, ?MODULE, 'N68406', savedPagesInRange}) + 1),
                                erlang:put({local, ?MODULE, 'N68406', viewDocumentInterface}, 'TransformStoreDocumentFactory':getInstance(SearchRequest)),
                                erlang:put({local, ?MODULE, 'N68406', inventoryNode}, (fun(Target_N70865) -> (erlang:get({Target_N70865, '$class'})):createElement(Target_N70865, erlang:get(allbinary_java:static_key('InventoryData', 'INVENTORY'))) end)((fun(Target_N70872) -> (erlang:get({Target_N70872, '$class'})):getDoc(Target_N70872) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})))),
                                (fun(Target_N70913) -> (erlang:get({Target_N70913, '$class'})):appendChild(Target_N70913, erlang:get({local, ?MODULE, 'N68406', inventoryNode})) end)((fun(Target_N70920) -> (erlang:get({Target_N70920, '$class'})):getBaseNode(Target_N70920) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface}))),
                                (fun(Target_N70952) -> (erlang:get({Target_N70952, '$class'})):appendChild(Target_N70952, 'ModDomHelper':createNameValueNodes((fun(Target_N70986) -> (erlang:get({Target_N70986, '$class'})):getDoc(Target_N70986) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get(allbinary_java:static_key('SearchData', 'PAGE')), (fun(Target_N71018) -> (erlang:get({Target_N71018, '$class'})):toString(Target_N71018) end)((erlang:get({local, ?MODULE, 'N68406', currentPage}) + 1)))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode})),
                                case ((erlang:get({SearchRequest, '$class'})):getFileBaseName(SearchRequest) =/= undefined) of
                                    true ->
                                    (fun(Target_N71098) -> (erlang:get({Target_N71098, '$class'})):appendChild(Target_N71098, (erlang:get({SearchRequest, '$class'})):getFileBaseNameNode(SearchRequest, (fun(Target_N71132) -> (erlang:get({Target_N71132, '$class'})):getDoc(Target_N71132) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode}));
                                    false -> ok
                                end;
                                false -> ok
                            end,
                            erlang:put({local, ?MODULE, 'N68406', lastPage}, erlang:get({local, ?MODULE, 'N68406', currentPage})),
                            erlang:put({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}, 0);
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N68406', numberOfResults}, erlang:get({local, ?MODULE, 'N68406', numberOfResults}) + 1),
                        case (erlang:get({local, ?MODULE, 'N68406', lastPage}) >= (MAXPAGES - 1)) of
                            true ->
                            throw('$break');
                            false -> ok
                        end;
                        false -> ok
                    end
                end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
                case ((erlang:get({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}) > 0) andalso ((((erlang:get({local, ?MODULE, 'N68406', currentPage}) + 1) >= StartPage) andalso ((erlang:get({local, ?MODULE, 'N68406', currentPage}) + 1) =< erlang:get({local, ?MODULE, 'N68406', endPage}))))) of
                    true ->
                    (fun(Target_N71448) -> (erlang:get({Target_N71448, '$class'})):appendChild(Target_N71448, 'ModDomHelper':createNameValueNodes((fun(Target_N71482) -> (erlang:get({Target_N71482, '$class'})):getDoc(Target_N71482) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE')), (fun(Target_N71514) -> (erlang:get({Target_N71514, '$class'})):toString(Target_N71514) end)((erlang:get({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}) - 1)))) end)(erlang:get({local, ?MODULE, 'N68406', inventoryNode})),
                    erlang:put({local, ?MODULE, 'N68406', documents}, array:set((erlang:get({local, ?MODULE, 'N68406', lastPage}) + 1), (fun(Target_N71599) -> (erlang:get({Target_N71599, '$class'})):getDoc(Target_N71599) end)(erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface})), erlang:get({local, ?MODULE, 'N68406', documents}))),
                    erlang:put({local, ?MODULE, 'N68406', inventoryNodes}, array:set((erlang:get({local, ?MODULE, 'N68406', lastPage}) + 1), erlang:get({local, ?MODULE, 'N68406', inventoryNode}), erlang:get({local, ?MODULE, 'N68406', inventoryNodes}))),
                    erlang:put({local, ?MODULE, 'N68406', savedPagesInRange}, erlang:get({local, ?MODULE, 'N68406', savedPagesInRange}) + 1);
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N68406', numberOfResultsOnCurrentPage}) > 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68406', lastPage}, erlang:get({local, ?MODULE, 'N68406', lastPage}) + 1);
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N68406', endPage}) > (MAXPAGES - 1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68406', endPage}, (MAXPAGES - 1));
                    false -> ok
                end,
                lists:foreach(fun(Index) ->
                    case (Index =< erlang:get({local, ?MODULE, 'N68406', lastPage})) of
                        true ->
                        TempDocument = array:get(Index, erlang:get({local, ?MODULE, 'N68406', documents})),
                        (fun(Target_N71898) -> (erlang:get({Target_N71898, '$class'})):appendChild(Target_N71898, 'ModDomHelper':createNameValueNodes(TempDocument, erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_PAGES')), (fun(Target_N71968) -> (erlang:get({Target_N71968, '$class'})):toString(Target_N71968) end)((erlang:get({local, ?MODULE, 'N68406', lastPage}) + 1)))) end)(array:get(Index, erlang:get({local, ?MODULE, 'N68406', inventoryNodes}))),
                        (fun(Target_N72020) -> (erlang:get({Target_N72020, '$class'})):appendChild(Target_N72020, 'ModDomHelper':createNameValueNodes(TempDocument, erlang:get(allbinary_java:static_key('SearchData', 'TOTAL_NUMBER_ITEMS')), (fun(Target_N72090) -> (erlang:get({Target_N72090, '$class'})):toString(Target_N72090) end)(erlang:get({local, ?MODULE, 'N68406', numberOfResults})))) end)(array:get(Index, erlang:get({local, ?MODULE, 'N68406', inventoryNodes}))),
                        lists:foreach(fun(PageIndex) ->
                            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({SearchRequest, '$class'})):getFileBaseName(SearchRequest)),
                            case ((erlang:get({StringBuffer, '$class'})):length(StringBuffer) > 0) of
                                true ->
                                case (PageIndex =/= 0) of
                                    true ->
                                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:to_string(PageIndex));
                                    false -> ok
                                end,
                                (fun(Target_N72462) -> (erlang:get({Target_N72462, '$class'})):appendChild(Target_N72462, 'ModDomHelper':createNameValueNodes(TempDocument, erlang:get(allbinary_java:static_key('SearchData', 'PAGE_INFO')), allbinary_java:to_string(PageIndex), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer))) end)(array:get(Index, erlang:get({local, ?MODULE, 'N68406', inventoryNodes})));
                                false ->
                                (fun(Target_N72256) -> (erlang:get({Target_N72256, '$class'})):appendChild(Target_N72256, 'ModDomHelper':createNameValueNodes(TempDocument, erlang:get(allbinary_java:static_key('SearchData', 'PAGE_INFO')), allbinary_java:to_string(PageIndex), erlang:get(allbinary_java:static_key('SearchData', 'SEARCH')))) end)(array:get(Index, erlang:get({local, ?MODULE, 'N68406', inventoryNodes})))
                            end
                        end, lists:seq(0, erlang:get({local, ?MODULE, 'N68406', lastPage}))),
                        Success = 'XmlDocumentHelper':toString(TempDocument),
                        erlang:put({local, ?MODULE, 'N68406', productListingPages}, array:set(Index, (fun(Target_N72734) -> (erlang:get({Target_N72734, '$class'})):translate(Target_N72734, Success) end)('StoreTransformer':new(AbeClientInformation, 'TransformInfoHttpSearch':new(SearchRequest))), erlang:get({local, ?MODULE, 'N68406', productListingPages})));
                        false -> ok
                    end
                end, lists:seq(StartPage, erlang:get({local, ?MODULE, 'N68406', endPage}))),
                case (erlang:get({local, ?MODULE, 'N68406', savedPagesInRange}) =:= 0) of
                    true ->
                    Result = (erlang:get({This, '$class'})):getNoResults(This, erlang:get({local, ?MODULE, 'N68406', viewDocumentInterface}), erlang:get({local, ?MODULE, 'N68406', inventoryNode})),
                    erlang:put({local, ?MODULE, 'N68406', productListingPages}, array:set(0, (fun(Target_N72995) -> (erlang:get({Target_N72995, '$class'})):translate(Target_N72995, Result) end)('StoreTransformer':new(AbeClientInformation, 'TransformInfoHttpSearch':new(SearchRequest))), erlang:get({local, ?MODULE, 'N68406', productListingPages})));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N68406', productListingPages})});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73103) -> (erlang:get({Target_N73103, '$class'})):contains(Target_N73103, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73162) -> (erlang:get({Target_N73162, '$class'})):put(Target_N73162, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "search", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

