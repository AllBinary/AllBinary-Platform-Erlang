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
% package views.admin.inventory
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItem
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil
% import org.allbinary.logic.communication.http.request.HttpRequestUtil
% import org.allbinary.logic.communication.http.request.MultipartRequestParams
% import org.allbinary.logic.communication.http.request.RequestMapInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.io.path.PathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.media.MediaData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.apache.commons.fileupload.FileItem
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventoryItemView').
-allbinary_package('views.admin.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RequestMapInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['RequestMapInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TYPE_ID'}, 10),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, imageFileName, undefined),
    allbinary_java:init_field(This, mediaData, undefined),
    allbinary_java:init_field(This, itemInterface, undefined),
    allbinary_java:init_field(This, downloadableItemVector, undefined),
    allbinary_java:init_field(This, requestHashMap, undefined),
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
        erlang:put({This, request}, (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):getRequest(Target_N66959) end)((erlang:get({This, '$class'})):getPageContext(This))),
        (erlang:get({This, '$class'})):getFormData(This).

new(TransformInfoInterface, Empty) when (is_list(Empty) orelse Empty =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Empty),
    This.

'$init'(This, TransformInfoInterface, Empty) when (is_list(Empty) orelse Empty =:= undefined) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, request}, (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):getRequest(Target_N67094) end)((erlang:get({This, '$class'})):getPageContext(This))).

getTypeId(This) ->
        erlang:get(allbinary_java:static_key('InventoryItemView', 'TYPE_ID')).

% throws Exception
getFormData(This) ->
        (erlang:get({This, '$class'})):setRequestHashMap(This, (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):toHashMap(Target_N67293) end)('MultipartRequestParams':new(erlang:get({This, request})))),
        ImageFileItemObject = (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):get(Target_N67341, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
        case (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):isValid(Target_N67398, ImageFileItemObject) end)('HttpFileUploadUtil':getInstance()) of
            true ->
            FileItem = ImageFileItemObject,
            case ((FileItem =/= undefined) andalso ((erlang:get({FileItem, '$class'})):getSize(FileItem) > 1)) of
                true ->
                erlang:put({This, imageFileName}, (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):generateFileName(Target_N67557, (erlang:get({FileItem, '$class'})):getName(FileItem)) end)('HttpRequestUtil':getInstance())),
                PathData = 'AbPathData':getInstance(),
                PathUtil = 'PathUtil':getInstance(),
                erlang:put({This, mediaData}, 'MediaData':get((erlang:get({PathData, '$class'})):getExtension(PathData, erlang:get({This, imageFileName})))),
                erlang:put({This, imageFileName}, (erlang:get({PathUtil, '$class'})):getWithoutExtension(PathUtil, erlang:get({This, imageFileName}))),
                case (fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):contains(Target_N67824, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Uploaded File Data: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, imageFileName})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Extension: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):getName(Target_N68027) end)(erlang:get({This, mediaData}))),
                    (fun(Target_N68052) -> (erlang:get({Target_N68052, '$class'})):putF(Target_N68052, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({This, itemInterface}, 'BasicItem':new((erlang:get({This, '$class'})):getRequestHashMap(This))).

addDomNodeInterfaces(This) ->
        Vector = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68193', downloadableItem}, undefined),
        Size = (fun(Target_N68285) -> (erlang:get({Target_N68285, '$class'})):size(Target_N68285) end)(erlang:get({This, downloadableItemVector})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68193', downloadableItem}, (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):get(Target_N68342, Index) end)(erlang:get({This, downloadableItemVector}))),
            (erlang:get({Vector, '$class'})):add(Vector, 'DownloadableItemView':new(erlang:get({local, ?MODULE, 'N68193', downloadableItem})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):addDomNodeInterface(This, 'BasicItemView':new(erlang:get({This, itemInterface}), Vector)).

getItemInterface(This) ->
        erlang:get({This, itemInterface}).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68670) -> (erlang:get({Target_N68670, '$class'})):contains(Target_N68670, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68729) -> (erlang:get({Target_N68729, '$class'})):put(Target_N68729, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processImageFiles(This) ->
        Set = (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):keySet(Target_N68875) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
        FieldNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(FieldNameArray),
        lists:foreach(fun(Index) ->
            FieldName = array:get(Index, FieldNameArray),
            case ((erlang:get({FieldName, '$class'})):compareTo(FieldName, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) =:= 0) of
                true ->
                StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N69162) -> (erlang:get({Target_N69162, '$class'})):getStoreName(Target_N69162) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
                InventoryUploadMediaUtil = 'InventoryUploadMediaUtil':new(StoreFrontInterface, erlang:get({This, itemInterface})),
                FileItem = (fun(Target_N69274) -> (erlang:get({Target_N69274, '$class'})):get(Target_N69274, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
                erlang:put({This, itemInterface}, (erlang:get({InventoryUploadMediaUtil, '$class'})):saveFiles(InventoryUploadMediaUtil, (erlang:get({FileItem, '$class'})):get(FileItem), erlang:get({This, imageFileName}), erlang:get({This, mediaData})));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

setRequestHashMap(This, RequestHashMap) ->
        erlang:put({This, requestHashMap}, RequestHashMap).

getRequestHashMap(This) ->
        erlang:get({This, requestHashMap}).

