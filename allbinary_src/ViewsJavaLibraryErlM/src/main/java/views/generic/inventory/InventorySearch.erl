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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.data.tables.staticpages.StaticPagesEntity
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchParams
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import views.admin.inventory.listings.InventoryViewSearchInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventorySearch').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InventoryViewSearchInterface
-allbinary_implements(['InventoryViewSearchInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, searchRequest, undefined),
    ok.


new(SearchRequest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SearchRequest),
    This.

'$init'(This, SearchRequest) ->
        ok,
        init_fields(This),
        erlang:put({This, searchRequest}, SearchRequest).

% throws Exception
searchSingleStaticPage(This) ->
        try
        try
            StoreFront = (fun(Target_N66588) -> (erlang:get({Target_N66588, '$class'})):getStoreFront(Target_N66588) end)(erlang:get({This, searchRequest})),
            SearchParams = (fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):getParams(Target_N66634) end)(erlang:get({This, searchRequest})),
            ColumnValueHashMap = (erlang:get({SearchParams, '$class'})):get(SearchParams),
            File = (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):getFile(Target_N66723, (erlang:get({StoreFront, '$class'})):getName(StoreFront), (fun(Target_N66760) -> (erlang:get({Target_N66760, '$class'})):all(Target_N66760, (erlang:get({ColumnValueHashMap, '$class'})):get(ColumnValueHashMap, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}))) end)('Replace':new("-", erlang:get({'CommonSeps':getInstance(), 'SPACE'})))) end)('StaticPagesEntity':new()),
            case (fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):isEmpty(Target_N66882, File) end)('StringValidationUtil':getInstance()) of
                true ->
                throw({'$return', undefined});
                false ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getCurrentHostName(StoreFront)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getCurrentHostNamePath(StoreFront)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFront, '$class'})):getStaticPath(StoreFront)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, File),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67129) -> (erlang:get({Target_N67129, '$class'})):getEndPage(Target_N67129) end)((fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):getParams(Target_N67136) end)(erlang:get({This, searchRequest})))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'InputOutputTypeData':getInstance(), 'DEFAULT'})),
                FilePath = (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):all(Target_N67264, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)) end)('Replace':new(erlang:get({'CommonSeps':getInstance(), 'SPACE'}), "%20")),
                throw({'$return', FilePath})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):contains(Target_N67394, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):put(Target_N67453, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "searchSingleStaticPage", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', "Failed retrieve Single Product Page Static"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
searchSingleDynamicPage(This) ->
        try
        try
            Str = (erlang:get({This, '$class'})):search(This),
            throw({'$return', array:get((fun(Target_N67660) -> (erlang:get({Target_N67660, '$class'})):intValue(Target_N67660) end)((fun(Target_N67667) -> (erlang:get({Target_N67667, '$class'})):getStartPageInt(Target_N67667) end)((fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):getParams(Target_N67674) end)(erlang:get({This, searchRequest})))), Str)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):contains(Target_N67720, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67779) -> (erlang:get({Target_N67779, '$class'})):put(Target_N67779, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "searchSingleDynamicPage", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', "Failed retrieve Single Product Page Dynamically"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
search(This) ->
        AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
        InventorySearchUtil = 'InventorySearchUtil':getInstance(),
        Vector = (erlang:get({InventorySearchUtil, '$class'})):getBasicItemIdColumn(InventorySearchUtil, erlang:get({This, searchRequest})),
        (erlang:get({InventorySearchUtil, '$class'})):search(InventorySearchUtil, AbeClientInformation, erlang:get({This, searchRequest}), Vector).

% throws Exception
getProduct(This, Product) when (is_list(Product) orelse Product =:= undefined) ->
        AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
        (fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):getProduct(Target_N68239, AbeClientInformation, erlang:get({This, searchRequest}), Product) end)('InventorySearchProductUtil':getInstance()).

