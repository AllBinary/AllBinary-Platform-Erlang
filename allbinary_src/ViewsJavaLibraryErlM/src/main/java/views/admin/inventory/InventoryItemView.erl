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
    put({?MODULE, 'TYPE_ID'}, 10),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        put({This, request}, (fun(Target_N66959) -> (get({Target_N66959, '$class'})):getRequest(Target_N66959) end)((get({This, '$class'})):getPageContext(This))),
        (get({This, '$class'})):getFormData(This).

new(TransformInfoInterface, Empty) when (is_list(Empty) orelse Empty =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Empty),
    This.

'$init'(This, TransformInfoInterface, Empty) when (is_list(Empty) orelse Empty =:= undefined) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        put({This, request}, (fun(Target_N67094) -> (get({Target_N67094, '$class'})):getRequest(Target_N67094) end)((get({This, '$class'})):getPageContext(This))).

getTypeId(This) ->
        get(allbinary_java:static_key('InventoryItemView', 'TYPE_ID')).

% throws Exception
getFormData(This) ->
        (get({This, '$class'})):setRequestHashMap(This, (fun(Target_N67293) -> (get({Target_N67293, '$class'})):toHashMap(Target_N67293) end)('MultipartRequestParams':new(get({This, request})))),
        ImageFileItemObject = (fun(Target_N67341) -> (get({Target_N67341, '$class'})):get(Target_N67341, get({get({This, basicItemData}), 'IMAGE'})) end)((get({This, '$class'})):getRequestHashMap(This)),
        case (fun(Target_N67398) -> (get({Target_N67398, '$class'})):isValid(Target_N67398, ImageFileItemObject) end)('HttpFileUploadUtil':getInstance()) of
            true ->
            FileItem = ImageFileItemObject,
            case ((FileItem =/= undefined) andalso ((get({FileItem, '$class'})):getSize(FileItem) > 1)) of
                true ->
                put({This, imageFileName}, (fun(Target_N67557) -> (get({Target_N67557, '$class'})):generateFileName(Target_N67557, (get({FileItem, '$class'})):getName(FileItem)) end)('HttpRequestUtil':getInstance())),
                PathData = 'AbPathData':getInstance(),
                PathUtil = 'PathUtil':getInstance(),
                put({This, mediaData}, 'MediaData':get((get({PathData, '$class'})):getExtension(PathData, get({This, imageFileName})))),
                put({This, imageFileName}, (get({PathUtil, '$class'})):getWithoutExtension(PathUtil, get({This, imageFileName}))),
                case (fun(Target_N67824) -> (get({Target_N67824, '$class'})):contains(Target_N67824, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (get({StringBuffer, '$class'})):append(StringBuffer, "Uploaded File Data: "),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({This, imageFileName})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " Extension: "),
                    (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, mediaData}), '$class'})):getName(get({This, mediaData}))),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()");
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        put({This, itemInterface}, 'BasicItem':new((get({This, '$class'})):getRequestHashMap(This))).

addDomNodeInterfaces(This) ->
        Vector = 'BasicArrayListD':new(),
        put({local, downloadableItem}, undefined),
        Size = (get({get({This, downloadableItemVector}), '$class'})):size(get({This, downloadableItemVector})),
        lists:foreach(fun(Index) ->
            put({local, downloadableItem}, (get({get({This, downloadableItemVector}), '$class'})):get(get({This, downloadableItemVector}), Index)),
            (get({Vector, '$class'})):add(Vector, 'DownloadableItemView':new(get({local, downloadableItem})))
        end, lists:seq(0, Size - 1)),
        (get({This, '$class'})):addDomNodeInterface(This, 'BasicItemView':new(get({This, itemInterface}), Vector)).

getItemInterface(This) ->
        get({This, itemInterface}).

% throws Exception
view(This) ->
        try
        try
            (get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68670) -> (get({Target_N68670, '$class'})):contains(Target_N68670, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processImageFiles(This) ->
        Set = (fun(Target_N68875) -> (get({Target_N68875, '$class'})):keySet(Target_N68875) end)((get({This, '$class'})):getRequestHashMap(This)),
        FieldNameArray = (get({Set, '$class'})):toArray(Set),
        Size = array:size(FieldNameArray),
        lists:foreach(fun(Index) ->
            FieldName = array:get(Index, FieldNameArray),
            case ((get({FieldName, '$class'})):compareTo(FieldName, get({get({This, basicItemData}), 'IMAGE'})) =:= 0) of
                true ->
                StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N69162) -> (get({Target_N69162, '$class'})):getStoreName(Target_N69162) end)((get({This, '$class'})):getWeblisketSession(This))),
                InventoryUploadMediaUtil = 'InventoryUploadMediaUtil':new(StoreFrontInterface, get({This, itemInterface})),
                FileItem = (fun(Target_N69274) -> (get({Target_N69274, '$class'})):get(Target_N69274, get({get({This, basicItemData}), 'IMAGE'})) end)((get({This, '$class'})):getRequestHashMap(This)),
                put({This, itemInterface}, (get({InventoryUploadMediaUtil, '$class'})):saveFiles(InventoryUploadMediaUtil, (get({FileItem, '$class'})):get(FileItem), get({This, imageFileName}), get({This, mediaData})));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

setRequestHashMap(This, RequestHashMap) ->
        put({This, requestHashMap}, RequestHashMap).

getRequestHashMap(This) ->
        get({This, requestHashMap}).

