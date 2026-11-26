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
% import org.apache.commons.fileupload.FileItem
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AddFileValidationView').
-allbinary_package('views.admin.inventory.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['DownloadableInventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DownloadableInventoryItemView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'ADDPRODUCT'}, "Finish"),
    erlang:put({?MODULE, 'ADDANOTHERDOWNLOADABLE'}, "Add Another"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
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
            Command = (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):get(Target_N66903, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):isEmpty(Target_N66973, Command) end)('StringValidationUtil':getInstance()) orelse ((((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDPRODUCT'))) =/= 0) andalso ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDANOTHERDOWNLOADABLE'))) =/= 0)))) of
                true ->
                case (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):contains(Target_N67106, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67165) -> (erlang:get({Target_N67165, '$class'})):putF(Target_N67165, allbinary_java:string_concat(["Invalid AdminCommand=", Command]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            try
                InventoryEntity = (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):getInventoryEntityInstance(Target_N67272) end)('InventoryEntityFactory':getInstance()),
                erlang:put({This, itemInterface}, (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, erlang:get({This, id})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):contains(Target_N67377, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67436) -> (erlang:get({Target_N67436, '$class'})):put(Target_N67436, "Existing Item With MoneyException", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            case (erlang:get({This, itemInterface}) =:= undefined) of
                true ->
                case (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):contains(Target_N67548, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):putF(Target_N67607, "Item Does Not Exist", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):isValid(Target_N67689) end)('BasicItemValidation':new(erlang:get({This, itemInterface}))) =:= false) of
                true ->
                case (fun(Target_N67748) -> (erlang:get({Target_N67748, '$class'})):contains(Target_N67748, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):putF(Target_N67807, "BasicItem is not valid", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):getStoreName(Target_N67910) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):toString(Target_N67958) end)((fun(Target_N67965) -> (erlang:get({Target_N67965, '$class'})):append(Target_N67965, (fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):getCategory(Target_N68040) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N67972) -> (erlang:get({Target_N67972, '$class'})):append(Target_N67972, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):append(Target_N67979, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                case (fun(Target_N68172) -> (erlang:get({Target_N68172, '$class'})):contains(Target_N68172, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68231) -> (erlang:get({Target_N68231, '$class'})):putF(Target_N68231, allbinary_java:string_concat(["Category Does Not Exist: ", FullCategory]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N68330) -> (erlang:get({Target_N68330, '$class'})):get(Target_N68330, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):isValid(Target_N68387, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66873', fileItem}, DownloadableFileObject),
                erlang:put({local, ?MODULE, 'N66873', fileName}, (fun(Target_N68534) -> (erlang:get({Target_N68534, '$class'})):getName(Target_N68534) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                erlang:put({local, ?MODULE, 'N66873', size}, (fun(Target_N68577) -> (erlang:get({Target_N68577, '$class'})):getSize(Target_N68577) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66873', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66873', fileName}), erlang:get({local, ?MODULE, 'N66873', size})) =:= false) of
                    true ->
                    throw({'$return', false});
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66873', fileItem})),
                    (fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):put(Target_N68728, erlang:get(allbinary_java:static_key('DownloadItemData', 'SIZE')), allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66873', size}))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
                end;
                false ->
                (fun(Target_N68430) -> (erlang:get({Target_N68430, '$class'})):remove(Target_N68430, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            LicenseFileObject = (fun(Target_N68838) -> (erlang:get({Target_N68838, '$class'})):get(Target_N68838, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):isValid(Target_N68895, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66873', fileItem}, LicenseFileObject),
                erlang:put({local, ?MODULE, 'N66873', fileName}, (fun(Target_N69042) -> (erlang:get({Target_N69042, '$class'})):getName(Target_N69042) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                erlang:put({local, ?MODULE, 'N66873', size}, (fun(Target_N69085) -> (erlang:get({Target_N69085, '$class'})):getSize(Target_N69085) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66873', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66873', fileName}), erlang:get({local, ?MODULE, 'N66873', size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66873', fileItem}))
                end;
                false ->
                (fun(Target_N68938) -> (erlang:get({Target_N68938, '$class'})):remove(Target_N68938, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            ExtraFilesObject = (fun(Target_N69249) -> (erlang:get({Target_N69249, '$class'})):get(Target_N69249, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N69306) -> (erlang:get({Target_N69306, '$class'})):isValid(Target_N69306, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N66873', fileItem}, ExtraFilesObject),
                erlang:put({local, ?MODULE, 'N66873', fileName}, (fun(Target_N69453) -> (erlang:get({Target_N69453, '$class'})):getName(Target_N69453) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                erlang:put({local, ?MODULE, 'N66873', size}, (fun(Target_N69496) -> (erlang:get({Target_N69496, '$class'})):getSize(Target_N69496) end)(erlang:get({local, ?MODULE, 'N66873', fileItem}))),
                'HttpFileUploadUtil':log(erlang:get({local, ?MODULE, 'N66873', fileItem})),
                case ((erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66873', fileName}), erlang:get({local, ?MODULE, 'N66873', size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (erlang:get({This, '$class'})):processFile(This, erlang:get({local, ?MODULE, 'N66873', fileItem})),
                    (erlang:get({This, '$class'})):unzip(This, erlang:get({local, ?MODULE, 'N66873', fileItem}))
                end;
                false ->
                (fun(Target_N69349) -> (erlang:get({Target_N69349, '$class'})):remove(Target_N69349, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This))
            end,
            HashMap = (erlang:get({This, '$class'})):getRequestHashMap(This),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (fun(Target_N69749) -> (erlang:get({Target_N69749, '$class'})):getId(Target_N69749) end)(erlang:get({This, itemInterface}))),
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
                case (fun(Target_N70375) -> (erlang:get({Target_N70375, '$class'})):contains(Target_N70375, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70434) -> (erlang:get({Target_N70434, '$class'})):putF(Target_N70434, "DownloadableItem is not valid", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E_N70533 when E_N70533 =/= '$break', E_N70533 =/= '$continue', (not is_tuple(E_N70533) orelse element(1, E_N70533) =/= '$return') ->
            case (fun(Target_N70544) -> (erlang:get({Target_N70544, '$class'})):contains(Target_N70544, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70603) -> (erlang:get({Target_N70603, '$class'})):put(Target_N70603, "Exception in validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E_N70533) end)(erlang:get({This, logUtil}));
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
            Command = (fun(Target_N70890) -> (erlang:get({Target_N70890, '$class'})):get(Target_N70890, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N70960) -> (erlang:get({Target_N70960, '$class'})):isEmpty(Target_N70960, Command) end)('StringValidationUtil':getInstance()) orelse ((((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDPRODUCT'))) =/= 0) andalso ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDANOTHERDOWNLOADABLE'))) =/= 0)))) of
                true ->
                throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
                false -> ok
            end,
            case (erlang:get({This, itemInterface}) =:= undefined) of
                true ->
                ITEM_NOT_FOUND = "Item Does Not Exist",
                case (fun(Target_N71193) -> (erlang:get({Target_N71193, '$class'})):contains(Target_N71193, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71252) -> (erlang:get({Target_N71252, '$class'})):putF(Target_N71252, ITEM_NOT_FOUND, This, "validationInfo()") end)(erlang:get({This, logUtil}));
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
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N71503) -> (erlang:get({Target_N71503, '$class'})):getStoreName(Target_N71503) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N71551) -> (erlang:get({Target_N71551, '$class'})):toString(Target_N71551) end)((fun(Target_N71558) -> (erlang:get({Target_N71558, '$class'})):append(Target_N71558, (fun(Target_N71633) -> (erlang:get({Target_N71633, '$class'})):getCategory(Target_N71633) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N71565) -> (erlang:get({Target_N71565, '$class'})):append(Target_N71565, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N71572) -> (erlang:get({Target_N71572, '$class'})):append(Target_N71572, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            case (fun(Target_N71674) -> (erlang:get({Target_N71674, '$class'})):contains(Target_N71674, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71733) -> (erlang:get({Target_N71733, '$class'})):putF(Target_N71733, allbinary_java:string_concat(["Category: ", FullCategory]), This, "validationInfo()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Category "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71913) -> (erlang:get({Target_N71913, '$class'})):getCategory(Target_N71913) end)(erlang:get({This, itemInterface}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " does not exist."),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N72003) -> (erlang:get({Target_N72003, '$class'})):get(Target_N72003, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72060) -> (erlang:get({Target_N72060, '$class'})):isValid(Target_N72060, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70821', fileItem}, DownloadableFileObject),
                erlang:put({local, ?MODULE, 'N70821', fileName}, (fun(Target_N72219) -> (erlang:get({Target_N72219, '$class'})):getName(Target_N72219) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                erlang:put({local, ?MODULE, 'N70821', size}, (fun(Target_N72262) -> (erlang:get({Target_N72262, '$class'})):getSize(Target_N72262) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70821', fileName}), erlang:get({local, ?MODULE, 'N70821', size}));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Download File Missing"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
            end,
            LicenseFileObject = (fun(Target_N72346) -> (erlang:get({Target_N72346, '$class'})):get(Target_N72346, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72403) -> (erlang:get({Target_N72403, '$class'})):isValid(Target_N72403, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70821', fileItem}, LicenseFileObject),
                erlang:put({local, ?MODULE, 'N70821', fileName}, (fun(Target_N72504) -> (erlang:get({Target_N72504, '$class'})):getName(Target_N72504) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                erlang:put({local, ?MODULE, 'N70821', size}, (fun(Target_N72547) -> (erlang:get({Target_N72547, '$class'})):getSize(Target_N72547) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70821', fileName}), erlang:get({local, ?MODULE, 'N70821', size}));
                false ->
                ok
            end,
            ExtraFilesObject = (fun(Target_N72631) -> (erlang:get({Target_N72631, '$class'})):get(Target_N72631, erlang:get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72688) -> (erlang:get({Target_N72688, '$class'})):isValid(Target_N72688, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70821', fileItem}, ExtraFilesObject),
                erlang:put({local, ?MODULE, 'N70821', fileName}, (fun(Target_N72789) -> (erlang:get({Target_N72789, '$class'})):getName(Target_N72789) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                erlang:put({local, ?MODULE, 'N70821', size}, (fun(Target_N72832) -> (erlang:get({Target_N72832, '$class'})):getSize(Target_N72832) end)(erlang:get({local, ?MODULE, 'N70821', fileItem}))),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, erlang:get({local, ?MODULE, 'N70821', fileName}), erlang:get({local, ?MODULE, 'N70821', size}));
                false ->
                ok
            end,
            case (erlang:get({This, downloadableItem}) =/= undefined) of
                true ->
                DownloadableItemValidation = 'DownloadableItemValidation':new(erlang:get({This, downloadableItem})),
                case ((erlang:get({DownloadableItemValidation, '$class'})):isValid(DownloadableItemValidation) =:= false) of
                    true ->
                    Log = (erlang:get({DownloadableItemValidation, '$class'})):validationInfo(DownloadableItemValidation),
                    case (fun(Target_N73083) -> (erlang:get({Target_N73083, '$class'})):contains(Target_N73083, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N73142) -> (erlang:get({Target_N73142, '$class'})):putF(Target_N73142, Log, This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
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
            case (fun(Target_N73297) -> (erlang:get({Target_N73297, '$class'})):contains(Target_N73297, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73356) -> (erlang:get({Target_N73356, '$class'})):put(Target_N73356, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
                case (not (fun(Target_N74217) -> (erlang:get({Target_N74217, '$class'})):isValidRequired(Target_N74217, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    case (fun(Target_N74296) -> (erlang:get({Target_N74296, '$class'})):contains(Target_N74296, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N73453', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N74394) -> (erlang:get({Target_N74394, '$class'})):append(Target_N74394, "File name is not valid: ") end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                        (fun(Target_N74421) -> (erlang:get({Target_N74421, '$class'})):append(Target_N74421, FileName) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                        (fun(Target_N74452) -> (erlang:get({Target_N74452, '$class'})):putF(Target_N74452, (fun(Target_N74472) -> (erlang:get({Target_N74472, '$class'})):toString(Target_N74472) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false ->
                    ok
                end;
                false ->
                case (fun(Target_N73897) -> (erlang:get({Target_N73897, '$class'})):contains(Target_N73897, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73453', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N73995) -> (erlang:get({Target_N73995, '$class'})):append(Target_N73995, "File Size To Large: ") end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                    (fun(Target_N74022) -> (erlang:get({Target_N74022, '$class'})):appendlong(Target_N74022, Size) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                    (fun(Target_N74053) -> (erlang:get({Target_N74053, '$class'})):append(Target_N74053, ">") end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                    (fun(Target_N74080) -> (erlang:get({Target_N74080, '$class'})):appendint(Target_N74080, trunc(erlang:get({FileData, 'MAXDOWNLOADABLEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                    (fun(Target_N74119) -> (erlang:get({Target_N74119, '$class'})):putF(Target_N74119, (fun(Target_N74139) -> (erlang:get({Target_N74139, '$class'})):toString(Target_N74139) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false})
            end;
            false ->
            case (fun(Target_N73544) -> (erlang:get({Target_N73544, '$class'})):contains(Target_N73544, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N73453', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N73642) -> (erlang:get({Target_N73642, '$class'})):append(Target_N73642, "File Size To Small: ") end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                (fun(Target_N73669) -> (erlang:get({Target_N73669, '$class'})):appendlong(Target_N73669, Size) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                (fun(Target_N73700) -> (erlang:get({Target_N73700, '$class'})):append(Target_N73700, ">") end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                (fun(Target_N73727) -> (erlang:get({Target_N73727, '$class'})):appendint(Target_N73727, trunc(erlang:get({FileData, 'MINDOWNLOADABLEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})),
                (fun(Target_N73766) -> (erlang:get({Target_N73766, '$class'})):putF(Target_N73766, (fun(Target_N73786) -> (erlang:get({Target_N73786, '$class'})):toString(Target_N73786) end)(erlang:get({local, ?MODULE, 'N73453', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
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
                case (not (fun(Target_N74929) -> (erlang:get({Target_N74929, '$class'})):isValidRequired(Target_N74929, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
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

