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
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.apache.commons.fileupload.FileItem
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UpdateFileValidationView').
-allbinary_package('views.admin.inventory.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['DownloadableInventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DownloadableInventoryItemView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'DownloadableInventoryItemView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Command = (fun(Target_N66844) -> (erlang:get({Target_N66844, '$class'})):get(Target_N66844, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):isEmpty(Target_N66914, Command) end)('StringValidationUtil':getInstance()) orelse ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) =/= 0)) of
                true ->
                case (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):contains(Target_N67005, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):putF(Target_N67064, allbinary_java:string_concat(["Invalid AdminCommand=", Command]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            try
                InventoryEntity = (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):getInventoryEntityInstance(Target_N67171) end)('InventoryEntityFactory':getInstance()),
                erlang:put({This, itemInterface}, (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, erlang:get({This, id})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):contains(Target_N67276, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):put(Target_N67335, "Existing Item With MoneyException", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            case (erlang:get({This, itemInterface}) =:= undefined) of
                true ->
                case (fun(Target_N67447) -> (erlang:get({Target_N67447, '$class'})):contains(Target_N67447, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):putF(Target_N67506, "Item Does Not Exist", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):isValid(Target_N67588) end)('BasicItemValidation':new(erlang:get({This, itemInterface}))) =:= false) of
                true ->
                case (fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):contains(Target_N67647, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67706) -> (erlang:get({Target_N67706, '$class'})):putF(Target_N67706, "BasicItem is not valid", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):getStoreName(Target_N67809) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):toString(Target_N67857) end)((fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):append(Target_N67864, (fun(Target_N67939) -> (erlang:get({Target_N67939, '$class'})):getCategory(Target_N67939) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):append(Target_N67871, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):append(Target_N67878, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                case (fun(Target_N68071) -> (erlang:get({Target_N68071, '$class'})):contains(Target_N68071, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68130) -> (erlang:get({Target_N68130, '$class'})):putF(Target_N68130, allbinary_java:string_concat(["Category Does Not Exist: ", FullCategory]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N68229) -> (erlang:get({Target_N68229, '$class'})):get(Target_N68229, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):isValid(Target_N68286, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66814', fileItem}, DownloadableFileObject),
                erlang:put({local, ?MODULE, 'N66814', fileName}, (fun(Target_N68433) -> (erlang:get({Target_N68433, '$class'})):getName(Target_N68433) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                erlang:put({local, ?MODULE, 'N66814', size}, (fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):getSize(Target_N68476) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66814', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66814', fileName}), erlang:get({local, ?MODULE, 'N66814', size})) =:= false) of
                    true ->
                    throw({'$return', false});
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66814', fileItem})),
                    (fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):put(Target_N68627, erlang:get(allbinary_java:static_key('DownloadItemData', 'SIZE')), allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66814', size}))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
                end;
                false ->
                (fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):remove(Target_N68329, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            LicenseFileObject = (fun(Target_N68737) -> (erlang:get({Target_N68737, '$class'})):get(Target_N68737, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):isValid(Target_N68794, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66814', fileItem}, LicenseFileObject),
                erlang:put({local, ?MODULE, 'N66814', fileName}, (fun(Target_N68941) -> (erlang:get({Target_N68941, '$class'})):getName(Target_N68941) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                erlang:put({local, ?MODULE, 'N66814', size}, (fun(Target_N68984) -> (erlang:get({Target_N68984, '$class'})):getSize(Target_N68984) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66814', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66814', fileName}), erlang:get({local, ?MODULE, 'N66814', size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66814', fileItem}))
                end;
                false ->
                (fun(Target_N68837) -> (erlang:get({Target_N68837, '$class'})):remove(Target_N68837, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            ExtraFilesObject = (fun(Target_N69148) -> (erlang:get({Target_N69148, '$class'})):get(Target_N69148, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N69205) -> (erlang:get({Target_N69205, '$class'})):isValid(Target_N69205, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66814', fileItem}, ExtraFilesObject),
                erlang:put({local, ?MODULE, 'N66814', fileName}, (fun(Target_N69352) -> (erlang:get({Target_N69352, '$class'})):getName(Target_N69352) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                erlang:put({local, ?MODULE, 'N66814', size}, (fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):getSize(Target_N69395) end)(erlang:get({local, ?MODULE, 'N66814', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66814', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66814', fileName}), erlang:get({local, ?MODULE, 'N66814', size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66814', fileItem})),
                    (erlang:get({This, '$class'})):unzip(This, erlang:get({local, ?MODULE, 'N66814', fileItem}))
                end;
                false ->
                (fun(Target_N69248) -> (erlang:get({Target_N69248, '$class'})):remove(Target_N69248, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            HashMap = (erlang:get({This, '$class'})):getRequestHashMap(This),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (fun(Target_N69648) -> (erlang:get({Target_N69648, '$class'})):getId(Target_N69648) end)(erlang:get({This, itemInterface}))),
            LicenseObject = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))),
            case (LicenseObject =/= undefined) of
                true ->
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')), (erlang:get({(LicenseObject), '$class'})):getName((LicenseObject)));
                false ->
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
            end,
            FileObject = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))),
            case (FileObject =/= undefined) of
                true ->
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE')), (erlang:get({(FileObject), '$class'})):getName((FileObject)));
                false ->
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
            end,
            erlang:put({This, downloadableItem}, 'DownloadableItem':new(HashMap)),
            DownloadableItemValidation = 'DownloadableItemValidation':new(erlang:get({This, downloadableItem})),
            case ((erlang:get({DownloadableItemValidation, '$class'})):isValid(DownloadableItemValidation) =:= false) of
                true ->
                case (fun(Target_N70274) -> (erlang:get({Target_N70274, '$class'})):contains(Target_N70274, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):putF(Target_N70333, "DownloadableItem is not valid", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E_N70432 when E_N70432 =/= '$break', E_N70432 =/= '$continue', (not is_tuple(E_N70432) orelse element(1, E_N70432) =/= '$return') ->
            case (fun(Target_N70443) -> (erlang:get({Target_N70443, '$class'})):contains(Target_N70443, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70502) -> (erlang:get({Target_N70502, '$class'})):put(Target_N70502, "Exception in validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E_N70432) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            Command = (fun(Target_N70789) -> (erlang:get({Target_N70789, '$class'})):get(Target_N70789, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):isEmpty(Target_N70859, Command) end)('StringValidationUtil':getInstance()) orelse ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) =/= 0)) of
                true ->
                throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
                false -> ok
            end,
            case (erlang:get({This, itemInterface}) =:= undefined) of
                true ->
                ITEM_NOT_FOUND = "Item Does Not Exist",
                case (fun(Target_N71050) -> (erlang:get({Target_N71050, '$class'})):contains(Target_N71050, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71109) -> (erlang:get({Target_N71109, '$class'})):putF(Target_N71109, ITEM_NOT_FOUND, This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', ITEM_NOT_FOUND});
                false -> ok
            end,
            BasicItemValidation = 'BasicItemValidation':new(erlang:get({This, itemInterface})),
            case ((erlang:get({BasicItemValidation, '$class'})):isValid(BasicItemValidation) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({BasicItemValidation, '$class'})):validationInfo(BasicItemValidation)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N71360) -> (erlang:get({Target_N71360, '$class'})):getStoreName(Target_N71360) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N71408) -> (erlang:get({Target_N71408, '$class'})):toString(Target_N71408) end)((fun(Target_N71415) -> (erlang:get({Target_N71415, '$class'})):append(Target_N71415, (fun(Target_N71490) -> (erlang:get({Target_N71490, '$class'})):getCategory(Target_N71490) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N71422) -> (erlang:get({Target_N71422, '$class'})):append(Target_N71422, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N71429) -> (erlang:get({Target_N71429, '$class'})):append(Target_N71429, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            case (fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):contains(Target_N71531, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71590) -> (erlang:get({Target_N71590, '$class'})):putF(Target_N71590, allbinary_java:string_concat(["Category: ", FullCategory]), This, "validationInfo()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Category "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71770) -> (erlang:get({Target_N71770, '$class'})):getCategory(Target_N71770) end)(erlang:get({This, itemInterface}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " does not exist."),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N71860) -> (erlang:get({Target_N71860, '$class'})):get(Target_N71860, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N71917) -> (erlang:get({Target_N71917, '$class'})):isValid(Target_N71917, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70720', fileItem}, DownloadableFileObject),
                erlang:put({local, ?MODULE, 'N70720', fileName}, (fun(Target_N72076) -> (erlang:get({Target_N72076, '$class'})):getName(Target_N72076) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                erlang:put({local, ?MODULE, 'N70720', size}, (fun(Target_N72119) -> (erlang:get({Target_N72119, '$class'})):getSize(Target_N72119) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70720', fileName}), erlang:get({local, ?MODULE, 'N70720', size}));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Download File Missing"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
            end,
            LicenseFileObject = (fun(Target_N72203) -> (erlang:get({Target_N72203, '$class'})):get(Target_N72203, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72260) -> (erlang:get({Target_N72260, '$class'})):isValid(Target_N72260, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70720', fileItem}, LicenseFileObject),
                erlang:put({local, ?MODULE, 'N70720', fileName}, (fun(Target_N72361) -> (erlang:get({Target_N72361, '$class'})):getName(Target_N72361) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                erlang:put({local, ?MODULE, 'N70720', size}, (fun(Target_N72404) -> (erlang:get({Target_N72404, '$class'})):getSize(Target_N72404) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70720', fileName}), erlang:get({local, ?MODULE, 'N70720', size}));
                false ->
                ok
            end,
            ExtraFilesObject = (fun(Target_N72488) -> (erlang:get({Target_N72488, '$class'})):get(Target_N72488, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72545) -> (erlang:get({Target_N72545, '$class'})):isValid(Target_N72545, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70720', fileItem}, ExtraFilesObject),
                erlang:put({local, ?MODULE, 'N70720', fileName}, (fun(Target_N72646) -> (erlang:get({Target_N72646, '$class'})):getName(Target_N72646) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                erlang:put({local, ?MODULE, 'N70720', size}, (fun(Target_N72689) -> (erlang:get({Target_N72689, '$class'})):getSize(Target_N72689) end)(erlang:get({local, ?MODULE, 'N70720', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70720', fileName}), erlang:get({local, ?MODULE, 'N70720', size}));
                false ->
                ok
            end,
            case (erlang:get({This, downloadableItem}) =/= undefined) of
                true ->
                DownloadableItemValidation = 'DownloadableItemValidation':new(erlang:get({This, downloadableItem})),
                case ((erlang:get({DownloadableItemValidation, '$class'})):isValid(DownloadableItemValidation) =:= false) of
                    true ->
                    Log = (erlang:get({DownloadableItemValidation, '$class'})):validationInfo(DownloadableItemValidation),
                    case (fun(Target_N72940) -> (erlang:get({Target_N72940, '$class'})):contains(Target_N72940, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N72999) -> (erlang:get({Target_N72999, '$class'})):putF(Target_N72999, Log, This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Log),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73154) -> (erlang:get({Target_N73154, '$class'})):contains(Target_N73154, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73213) -> (erlang:get({Target_N73213, '$class'})):put(Target_N73213, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isValid(This, FileName, Size) when (is_list(FileName) orelse FileName =:= undefined), is_integer(Size) ->
        try
        FileData = 'FileData':getInstance(),
        case (Size > erlang:get({FileData, 'MINDOWNLOADABLEFILESIZE'})) of
            true ->
            case (Size < erlang:get({FileData, 'MAXDOWNLOADABLEFILESIZE'})) of
                true ->
                case (not (fun(Target_N74074) -> (erlang:get({Target_N74074, '$class'})):isValidRequired(Target_N74074, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    case (fun(Target_N74153) -> (erlang:get({Target_N74153, '$class'})):contains(Target_N74153, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N73310', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N74251) -> (erlang:get({Target_N74251, '$class'})):append(Target_N74251, "File name is not valid: ") end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                        (fun(Target_N74278) -> (erlang:get({Target_N74278, '$class'})):append(Target_N74278, FileName) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                        (fun(Target_N74309) -> (erlang:get({Target_N74309, '$class'})):putF(Target_N74309, (fun(Target_N74329) -> (erlang:get({Target_N74329, '$class'})):toString(Target_N74329) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false ->
                    ok
                end;
                false ->
                case (fun(Target_N73754) -> (erlang:get({Target_N73754, '$class'})):contains(Target_N73754, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73310', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N73852) -> (erlang:get({Target_N73852, '$class'})):append(Target_N73852, "File Size To Large: ") end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                    (fun(Target_N73879) -> (erlang:get({Target_N73879, '$class'})):appendlong(Target_N73879, Size) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                    (fun(Target_N73910) -> (erlang:get({Target_N73910, '$class'})):append(Target_N73910, ">") end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                    (fun(Target_N73937) -> (erlang:get({Target_N73937, '$class'})):appendint(Target_N73937, trunc(erlang:get({FileData, 'MAXDOWNLOADABLEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                    (fun(Target_N73976) -> (erlang:get({Target_N73976, '$class'})):putF(Target_N73976, (fun(Target_N73996) -> (erlang:get({Target_N73996, '$class'})):toString(Target_N73996) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false})
            end;
            false ->
            case (fun(Target_N73401) -> (erlang:get({Target_N73401, '$class'})):contains(Target_N73401, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N73310', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N73499) -> (erlang:get({Target_N73499, '$class'})):append(Target_N73499, "File Size To Small: ") end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                (fun(Target_N73526) -> (erlang:get({Target_N73526, '$class'})):appendlong(Target_N73526, Size) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                (fun(Target_N73557) -> (erlang:get({Target_N73557, '$class'})):append(Target_N73557, ">") end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                (fun(Target_N73584) -> (erlang:get({Target_N73584, '$class'})):appendint(Target_N73584, trunc(erlang:get({FileData, 'MINDOWNLOADABLEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})),
                (fun(Target_N73623) -> (erlang:get({Target_N73623, '$class'})):putF(Target_N73623, (fun(Target_N73643) -> (erlang:get({Target_N73643, '$class'})):toString(Target_N73643) end)(erlang:get({local, ?MODULE, 'N73310', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isValid(This, Argument1, Argument2) ->
    'DownloadableInventoryItemView':isValid(This, Argument1, Argument2).

validationInfo(This, StringBuffer, FileName, Size) when (is_list(FileName) orelse FileName =:= undefined), is_integer(Size) ->
        FileData = 'FileData':getInstance(),
        case (Size > erlang:get({FileData, 'MINDOWNLOADABLEFILESIZE'})) of
            true ->
            case (Size < erlang:get({FileData, 'MAXDOWNLOADABLEFILESIZE'})) of
                true ->
                case (not (fun(Target_N74786) -> (erlang:get({Target_N74786, '$class'})):isValidRequired(Target_N74786, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Name must be more than "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINLEN'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and less than "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXLEN'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " characters in length: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                    false ->
                    ok
                end;
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Is Not The Right Size. "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINDOWNLOADABLEFILESIZE'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "< >"),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXDOWNLOADABLEFILESIZE'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
            end;
            false -> ok
        end;
validationInfo(This, Argument1, Argument2, Argument3) ->
    'DownloadableInventoryItemView':validationInfo(This, Argument1, Argument2, Argument3).

% throws Exception
getTransformInfoInterface(This) ->
        'DownloadableInventoryItemView':getTransformInfoInterface(This).

