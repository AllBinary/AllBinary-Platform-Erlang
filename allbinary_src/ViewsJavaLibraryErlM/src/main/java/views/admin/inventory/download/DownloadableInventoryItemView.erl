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
% package views.admin.inventory.download
% import java.io.ByteArrayInputStream
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemView
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.MultipartRequestParams
% import org.allbinary.logic.communication.http.request.RequestMapInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.zip.ZipFileUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.apache.commons.fileupload.FileItem
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadableInventoryItemView').
-allbinary_package('views.admin.inventory.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RequestMapInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['RequestMapInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TYPE_ID'}, 11),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, itemInterface, undefined),
    allbinary_java:init_field(This, downloadableItem, undefined),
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
        erlang:put({This, request}, (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):getRequest(Target_N66869) end)((erlang:get({This, '$class'})):getPageContext(This))),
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
        erlang:put({This, request}, (fun(Target_N67004) -> (erlang:get({Target_N67004, '$class'})):getRequest(Target_N67004) end)((erlang:get({This, '$class'})):getPageContext(This))).

getTypeId(This) ->
        erlang:get(allbinary_java:static_key('DownloadableInventoryItemView', 'TYPE_ID')).

% throws Exception
getFormData(This) ->
        (erlang:get({This, '$class'})):setRequestHashMap(This, (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):toHashMap(Target_N67203) end)('MultipartRequestParams':new(erlang:get({This, request})))),
        erlang:put({This, id}, (fun(Target_N67261) -> (erlang:get({Target_N67261, '$class'})):get(Target_N67261, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This))).

addDomNodeInterfaces(This) ->
        Vector = 'BasicArrayListD':new(),
        case (erlang:get({This, downloadableItem}) =/= undefined) of
            true ->
            (erlang:get({Vector, '$class'})):add(Vector, 'DownloadableItemView':new(erlang:get({This, downloadableItem})));
            false -> ok
        end,
        (erlang:get({This, '$class'})):addDomNodeInterface(This, 'BasicItemView':new(erlang:get({This, itemInterface}), Vector)).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67594) -> (erlang:get({Target_N67594, '$class'})):contains(Target_N67594, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67653) -> (erlang:get({Target_N67653, '$class'})):put(Target_N67653, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processFile(This, FileItem) ->
        FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
        FullPath = (erlang:get({This, '$class'})):getItemFilePath(This),
        ItemResourceFile = 'AbFile':createAbFile(FullPath),
        (erlang:get({ItemResourceFile, '$class'})):mkdir(ItemResourceFile),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FullPath),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (fun(Target_N68079) -> (erlang:get({Target_N68079, '$class'})):putF(Target_N68079, allbinary_java:string_concat(["FileName: ", FileName]), This, "processFile()") end)(erlang:get({This, logUtil})),
        File = 'AbFile':createAbFile((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (fun(Target_N68198) -> (erlang:get({Target_N68198, '$class'})):putF(Target_N68198, (erlang:get({File, '$class'})):getPath(File), This, "processFiles()") end)(erlang:get({This, logUtil})),
        (erlang:get({File, '$class'})):createNewFile(File),
        ByteArray = (erlang:get({FileItem, '$class'})):get(FileItem),
        (fun(Target_N68311) -> (erlang:get({Target_N68311, '$class'})):write(Target_N68311, 'ByteArrayInputStream':new(ByteArray), File) end)('FileUtil':getInstance()).

% throws Exception
unzip(This, FileItem) ->
        FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
        FullPath = (erlang:get({This, '$class'})):getItemFilePath(This),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FullPath),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (fun(Target_N68647) -> (erlang:get({Target_N68647, '$class'})):putF(Target_N68647, allbinary_java:string_concat(["FileName: ", FileName]), This, "unzip()") end)(erlang:get({This, logUtil})),
        File = 'AbFile':createAbFile((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (fun(Target_N68766) -> (erlang:get({Target_N68766, '$class'})):putF(Target_N68766, (erlang:get({File, '$class'})):getPath(File), This, "unzip()") end)(erlang:get({This, logUtil})),
        (fun(Target_N68815) -> (erlang:get({Target_N68815, '$class'})):unzip(Target_N68815, FullPath, File, FileName) end)('ZipFileUtil':getInstance()).

getItemFilePath(This) ->
        StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N68965) -> (erlang:get({Target_N68965, '$class'})):getStoreName(Target_N68965) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        FilePathData = 'FilePathData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69196) -> (erlang:get({Target_N69196, '$class'})):getCategory(Target_N69196) end)(erlang:get({This, itemInterface}))),
        (erlang:get({StringBuffer, '$class'})):appendchar(StringBuffer, erlang:get({FilePathData, 'SEPARATORCHAR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69277) -> (erlang:get({Target_N69277, '$class'})):getId(Target_N69277) end)(erlang:get({This, itemInterface}))),
        (erlang:get({StringBuffer, '$class'})):appendchar(StringBuffer, erlang:get({FilePathData, 'SEPARATORCHAR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69358) -> (erlang:get({Target_N69358, '$class'})):getId(Target_N69358) end)(erlang:get({This, downloadableItem}))),
        (erlang:get({StringBuffer, '$class'})):appendchar(StringBuffer, erlang:get({FilePathData, 'SEPARATORCHAR'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

setRequestHashMap(This, RequestHashMap) ->
        erlang:put({This, requestHashMap}, RequestHashMap).

getRequestHashMap(This) ->
        erlang:get({This, requestHashMap}).

getDownloadableItem(This) ->
        erlang:get({This, downloadableItem}).

