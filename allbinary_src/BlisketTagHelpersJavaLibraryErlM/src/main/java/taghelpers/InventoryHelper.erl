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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.http.HttpServletResponse
% import javax.servlet.jsp.PageContext
% import admin.taghelpers.TagHelper
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.address.StreetAddress
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.logic.communication.http.AcceptableResponseGenerator
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchParams
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import views.admin.inventory.listings.InventoryViewFactory
% import views.admin.inventory.listings.InventoryViewSearchInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventoryHelper').
-allbinary_package('taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, response, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, streetAddress, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, searchRequest, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, response}, (erlang:get({PageContext, '$class'})):getResponse(PageContext)),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        StoreName = (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        XslFile = (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'})),
        case (StoreName =/= undefined) of
            true ->
            StoreFrontInterface = 'StoreFrontFactory':getInstance(StoreName),
            ContentType = (fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):get(Target_N66940, erlang:get({This, request})) end)('AcceptableResponseGenerator':getInstance()),
            SearchParams = 'SearchParams':new(erlang:get({This, request})),
            erlang:put({This, searchRequest}, 'SearchRequest':new(StoreFrontInterface, SearchParams, XslFile, ContentType, PropertiesHashMap, PageContext));
            false -> ok
        end,
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):getParameter(Target_N67236, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))).

viewSummary(This) ->
        try
        try
            InventoryViewSearchInterface = 'InventoryViewFactory':getInstance(erlang:get({This, searchRequest})),
            Result = (erlang:get({InventoryViewSearchInterface, '$class'})):getProduct(InventoryViewSearchInterface, erlang:get({This, id})),
            case (fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):contains(Target_N67426, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):putF(Target_N67485, "Successfull Inventory View Summary", This, "viewSummary()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to View Summary",
            case (fun(Target_N67580) -> (erlang:get({Target_N67580, '$class'})):contains(Target_N67580, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67639) -> (erlang:get({Target_N67639, '$class'})):put(Target_N67639, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "viewSummary()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

search(This) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            Keywords = (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):get(Target_N67875, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})) end)((fun(Target_N67882) -> (erlang:get({Target_N67882, '$class'})):get(Target_N67882) end)((fun(Target_N67889) -> (erlang:get({Target_N67889, '$class'})):getParams(Target_N67889) end)(erlang:get({This, searchRequest})))),
            case ((Keywords =:= undefined) orelse ((erlang:get({Keywords, '$class'})):compareTo(Keywords, erlang:get({StringUtil, 'EMPTY_STRING'})) =:= 0)) of
                true ->
                throw({'$return', "Please enter a keyword in the search field above the Search button."});
                false -> ok
            end,
            InventoryViewSearchInterface = 'InventoryViewFactory':getInstance(erlang:get({This, searchRequest})),
            Result = (erlang:get({InventoryViewSearchInterface, '$class'})):searchSingleDynamicPage(InventoryViewSearchInterface),
            case (fun(Target_N68145) -> (erlang:get({Target_N68145, '$class'})):contains(Target_N68145, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):putF(Target_N68204, "Successful Inventory Dynamic Search", This, "searchSingleDynamicPage()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to search Inventory by keyword",
            case (fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):contains(Target_N68299, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68358) -> (erlang:get({Target_N68358, '$class'})):put(Target_N68358, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "searchSingleDynamicPage()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Error, "<br>"]), "Exception: "]), E]), "<br>"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

