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
% package views.admin.inventory.listings
% import java.util.HashMap
% import java.util.HashSet
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity
% import org.allbinary.data.tables.staticpages.StaticPagesEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchParams
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.SpecialCharacterUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.string.tokens.UniqueTokens
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import views.generic.inventory.InventoryColumnUtil
% import views.generic.inventory.InventorySearchUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ProductListing').
-allbinary_package('views.admin.inventory.listings').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProductListingInterface
-allbinary_implements(['ProductListingInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, directory}, 'Directory':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, storeFronts, undefined),
    allbinary_java:init_field(This, staticPages, undefined),
    allbinary_java:init_field(This, inventory, undefined),
    allbinary_java:init_field(This, searchRequest, undefined),
    erlang:put({This, 'INVENTORY'}, ".InventoryView"),
    ok.


new(SearchRequest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SearchRequest),
    This.

'$init'(This, SearchRequest) ->
    init_fields(This),
        erlang:put({This, searchRequest}, SearchRequest),
        erlang:put({This, storeFronts}, 'StoreFrontsEntity':new()),
        erlang:put({This, staticPages}, 'StaticPagesEntity':new()),
        erlang:put({This, inventory}, 'InventoryEntity':new()).

% throws Exception
getHashSet(This, StoreFront) ->
        InventoryColumnUtil = 'InventoryColumnUtil':getInstance(),
        Keywords = (erlang:get({InventoryColumnUtil, '$class'})):getColumnWhereLike(InventoryColumnUtil, erlang:get({This, inventory}), (erlang:get({StoreFront, '$class'})):getCategoryPath(StoreFront), erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})),
        SubStoreVector = (erlang:get({StoreFront, '$class'})):getSubStores(StoreFront),
        Size = (erlang:get({SubStoreVector, '$class'})):size(SubStoreVector),
        lists:foreach(fun(Index) ->
            SubStore = (erlang:get({SubStoreVector, '$class'})):get(SubStoreVector, Index),
            SubstoreKeywords = (erlang:get({InventoryColumnUtil, '$class'})):getColumnWhereLike(InventoryColumnUtil, erlang:get({This, inventory}), allbinary_java:string_concat([erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}), SubStore]), erlang:get({erlang:get({This, basicItemData}), 'CATEGORY'})),
            (erlang:get({Keywords, '$class'})):addAllList(Keywords, SubstoreKeywords)
        end, lists:seq(0, Size - 1)),
        UniqueTokens = 'UniqueTokens':new(),
        KeywordHashSet = (erlang:get({UniqueTokens, '$class'})):getWhithoutDashesAndSkipNumberOnlyTokens(UniqueTokens, Keywords),
        KeywordHashSet.

% throws Exception
savePage(This, File, Data) when (is_list(File) orelse File =:= undefined), (is_list(Data) orelse Data =:= undefined) ->
        case (fun(Target_N67998) -> (erlang:get({Target_N67998, '$class'})):contains(Target_N67998, erlang:get({'LogConfigTypeFactory':getInstance(), 'STATICPAGEGENERATIONLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):putF(Target_N68057, allbinary_java:string_concat(["Creating File: ", File]), This, "generateAll()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NewFile = 'AbFile':createAbFile(File),
        case (erlang:get({NewFile, '$class'})):exists(NewFile) of
            true ->
            (erlang:get({NewFile, '$class'})):delete(NewFile);
            false -> ok
        end,
        (erlang:get({NewFile, '$class'})):createNewFile(NewFile),
        case (erlang:get({NewFile, '$class'})):exists(NewFile) of
            true ->
            IdOutData = (fun(Target_N68310) -> (erlang:get({Target_N68310, '$class'})):getInstanceForAbFile(Target_N68310, NewFile) end)('DataOutputStreamFactory':getInstance()),
            (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, Data),
            (erlang:get({IdOutData, '$class'})):flush(IdOutData),
            (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):close(Target_N68415, IdOutData) end)('StreamUtil':getInstance()),
            case (fun(Target_N68454) -> (erlang:get({Target_N68454, '$class'})):contains(Target_N68454, erlang:get({'LogConfigTypeFactory':getInstance(), 'STATICPAGEGENERATIONLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68513) -> (erlang:get({Target_N68513, '$class'})):putF(Target_N68513, allbinary_java:string_concat(["Wrote Total Bytes: ", (erlang:get({NewFile, '$class'})):length(NewFile)]), This, "generateAll()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["Could Not Create: ", File])})
        end.

% throws Exception
create(This, KeywordData, KeywordFilenameHashMap, Vector, StaticPath) when (is_list(KeywordData) orelse KeywordData =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        HashMap = 'SpecialCharacterUtil':getHashMap(),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'CommonSeps':getInstance(), 'SPACE'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        PageName = (fun(Target_N68811) -> (erlang:get({Target_N68811, '$class'})):all(Target_N68811, KeywordData) end)('Replace':new(HashMap)),
        SearchParams = (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):getParams(Target_N68880) end)(erlang:get({This, searchRequest})),
        (erlang:get({SearchParams, '$class'})):add(SearchParams, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}), KeywordData),
        (erlang:get({SearchParams, '$class'})):setStartPage(SearchParams, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (fun(Target_N69016) -> (erlang:get({Target_N69016, '$class'})):setParams(Target_N69016, SearchParams) end)(erlang:get({This, searchRequest})),
        (fun(Target_N69050) -> (erlang:get({Target_N69050, '$class'})):setFileBaseName(Target_N69050, PageName) end)(erlang:get({This, searchRequest})),
        AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
        InventorySearchUtil = 'InventorySearchUtil':getInstance(),
        ProductListingPages = (erlang:get({InventorySearchUtil, '$class'})):search(InventorySearchUtil, AbeClientInformation, erlang:get({This, searchRequest}), Vector),
        try lists:foreach(fun(Index) ->
            case (array:get(Index, ProductListingPages) =:= undefined) of
                true ->
                throw('$break');
                false -> ok
            end,
            case (fun(Target_N69317) -> (erlang:get({Target_N69317, '$class'})):contains(Target_N69317, erlang:get({'LogConfigTypeFactory':getInstance(), 'STATICPAGEGENERATIONLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69376) -> (erlang:get({Target_N69376, '$class'})):putF(Target_N69376, allbinary_java:string_concat(["Saving Listing: ", Index]), This, "generateAll()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68639', indexStr}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (Index > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N68639', indexStr}, (erlang:get({Index, '$class'})):toString(Index));
                false -> ok
            end,
            (erlang:get({KeywordFilenameHashMap, '$class'})):put(KeywordFilenameHashMap, KeywordData, allbinary_java:string_concat([PageName, erlang:get({local, ?MODULE, 'N68639', indexStr})])),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StaticPath, '$class'})):toString(StaticPath)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PageName),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N68639', indexStr})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'InputOutputTypeData':getInstance(), 'DEFAULT'})),
            File = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (not (fun(Target_N69893) -> (erlang:get({Target_N69893, '$class'})):create(Target_N69893, StaticPath) end)(erlang:get({This, directory}))) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["Could Not Create Directory: ", StaticPath])});
                false -> ok
            end,
            (erlang:get({This, '$class'})):savePage(This, File, array:get(Index, ProductListingPages))
        end, lists:seq(0, array:size(ProductListingPages) - 1)) catch throw:'$break' -> ok end.

addStaticPageInfoToDatabase(This, StoreFront, KeywordFilenameHashMap) ->
        KeywordHashSet = (erlang:get({KeywordFilenameHashMap, '$class'})):keySet(KeywordFilenameHashMap),
        KeywordArray = (erlang:get({KeywordHashSet, '$class'})):toArray(KeywordHashSet),
        Size = array:size(KeywordArray),
        lists:foreach(fun(Index) ->
            InsertVector = 'BasicArrayListD':new(),
            KeywordData = array:get(Index, KeywordArray),
            FileName = (erlang:get({KeywordFilenameHashMap, '$class'})):get(KeywordFilenameHashMap, KeywordData),
            (erlang:get({InsertVector, '$class'})):add(InsertVector, (erlang:get({StoreFront, '$class'})):getName(StoreFront)),
            (erlang:get({InsertVector, '$class'})):add(InsertVector, KeywordData),
            (erlang:get({InsertVector, '$class'})):add(InsertVector, FileName),
            (fun(Target_N70623) -> (erlang:get({Target_N70623, '$class'})):insert(Target_N70623, InsertVector) end)(erlang:get({This, staticPages}))
        end, lists:seq(0, Size - 1)).

% throws Exception
generateAll(This) ->
        try
        try
            StoreFront = (fun(Target_N70808) -> (erlang:get({Target_N70808, '$class'})):getStoreFront(Target_N70808) end)(erlang:get({This, searchRequest})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getName(StoreFront)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getStaticPath(StoreFront)),
            StaticPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (fun(Target_N71149) -> (erlang:get({Target_N71149, '$class'})):contains(Target_N71149, erlang:get({'LogConfigTypeFactory':getInstance(), 'STATICPAGEGENERATIONLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71208) -> (erlang:get({Target_N71208, '$class'})):putF(Target_N71208, allbinary_java:string_concat(["Store Static Pages Path: ", StaticPath]), This, "generateAll()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            KeywordHashSet = (erlang:get({This, '$class'})):getHashSet(This, StoreFront),
            KeywordArray = (erlang:get({KeywordHashSet, '$class'})):toArray(KeywordHashSet),
            Size = array:size(KeywordArray),
            KeywordFilenameHashMap = (fun(Target_N71430) -> (erlang:get({Target_N71430, '$class'})):createHashMap(Target_N71430) end)('StdUtil':getInstance()),
            case (Size =:= 0) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Products For "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getName(StoreFront)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Store Not Found"),
                throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                false -> ok
            end,
            InventorySearchUtil = 'InventorySearchUtil':getInstance(),
            Vector = (erlang:get({InventorySearchUtil, '$class'})):getBasicItemIdColumn(InventorySearchUtil, erlang:get({This, searchRequest})),
            lists:foreach(fun(Index) ->
                KeywordData = array:get(Index, KeywordArray),
                case (string:length(KeywordData) > 1) of
                    true ->
                    (erlang:get({This, '$class'})):create(This, KeywordData, KeywordFilenameHashMap, Vector, StaticPath);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            (erlang:get({This, '$class'})):addStaticPageInfoToDatabase(This, StoreFront, KeywordFilenameHashMap),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Static Files Generated Successfully For "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getName(StoreFront)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " it used packages "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getPackageLocation(StoreFront)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'INVENTORY'})),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
generateAll(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N72333', storeName}, StoreName),
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (erlang:get({local, ?MODULE, 'N72333', storeName}) =/= undefined) of
                true ->
                case ((fun(Target_N72434) -> (erlang:get({Target_N72434, '$class'})):compareTo(Target_N72434, erlang:get(allbinary_java:static_key('GLOBALS2', 'GENERATEALLSTORES'))) end)(erlang:get({local, ?MODULE, 'N72333', storeName})) =/= 0) of
                    true ->
                    (fun(Target_N72832) -> (erlang:get({Target_N72832, '$class'})):setStoreFront(Target_N72832, (fun(Target_N72852) -> (erlang:get({Target_N72852, '$class'})):getStoreFrontInterface(Target_N72852, erlang:get({local, ?MODULE, 'N72333', storeName})) end)(erlang:get({This, storeFronts}))) end)(erlang:get({This, searchRequest})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):generateAll(This)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                    false ->
                    StoreFrontVector = (fun(Target_N72490) -> (erlang:get({Target_N72490, '$class'})):getStoreFrontNames(Target_N72490) end)(erlang:get({This, storeFronts})),
                    Size = (erlang:get({StoreFrontVector, '$class'})):size(StoreFrontVector),
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N72333', storeName}, (erlang:get({StoreFrontVector, '$class'})):get(StoreFrontVector, Index)),
                        (fun(Target_N72638) -> (erlang:get({Target_N72638, '$class'})):setStoreFront(Target_N72638, (fun(Target_N72658) -> (erlang:get({Target_N72658, '$class'})):getStoreFrontInterface(Target_N72658, erlang:get({local, ?MODULE, 'N72333', storeName})) end)(erlang:get({This, storeFronts}))) end)(erlang:get({This, searchRequest})),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):generateAll(This)),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />")
                    end, lists:seq(0, Size - 1))
                end;
                false ->
                throw({'$return', "Generation Failed No Store Specified<br/>"})
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "All Static Pages Generated<br/>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

