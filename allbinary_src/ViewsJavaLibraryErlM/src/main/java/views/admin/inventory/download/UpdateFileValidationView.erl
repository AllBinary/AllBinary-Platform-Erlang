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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'DownloadableInventoryItemView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Command = (fun(Target_N66844) -> (get({Target_N66844, '$class'})):get(Target_N66844, get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N66914) -> (get({Target_N66914, '$class'})):isEmpty(Target_N66914, Command) end)('StringValidationUtil':getInstance()) orelse ((get({Command, '$class'})):compareTo(Command, get({get({This, commonStrings}), 'UPDATE'})) =/= 0)) of
                true ->
                case (fun(Target_N67005) -> (get({Target_N67005, '$class'})):contains(Target_N67005, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Invalid AdminCommand=", Command]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            try
                InventoryEntity = (fun(Target_N67171) -> (get({Target_N67171, '$class'})):getInventoryEntityInstance(Target_N67171) end)('InventoryEntityFactory':getInstance()),
                put({This, itemInterface}, (get({InventoryEntity, '$class'})):getItem(InventoryEntity, get({This, id})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N67276) -> (get({Target_N67276, '$class'})):contains(Target_N67276, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Existing Item With MoneyException", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                    false -> ok
                end
            end,
            case (get({This, itemInterface}) =:= undefined) of
                true ->
                case (fun(Target_N67447) -> (get({Target_N67447, '$class'})):contains(Target_N67447, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Item Does Not Exist", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N67588) -> (get({Target_N67588, '$class'})):isValid(Target_N67588) end)('BasicItemValidation':new(get({This, itemInterface}))) =:= false) of
                true ->
                case (fun(Target_N67647) -> (get({Target_N67647, '$class'})):contains(Target_N67647, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "BasicItem is not valid", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67809) -> (get({Target_N67809, '$class'})):getStoreName(Target_N67809) end)((get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N67857) -> (get({Target_N67857, '$class'})):toString(Target_N67857) end)((fun(Target_N67864) -> (get({Target_N67864, '$class'})):append(Target_N67864, (get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) end)((fun(Target_N67871) -> (get({Target_N67871, '$class'})):append(Target_N67871, (get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N67878) -> (get({Target_N67878, '$class'})):append(Target_N67878, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                case (fun(Target_N68071) -> (get({Target_N68071, '$class'})):contains(Target_N68071, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Category Does Not Exist: ", FullCategory]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N68229) -> (get({Target_N68229, '$class'})):get(Target_N68229, get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68286) -> (get({Target_N68286, '$class'})):isValid(Target_N68286, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, DownloadableFileObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                'HttpFileUploadUtil':log(get({local, fileItem})),
                case ((get({This, '$class'})):isValid(This, get({local, fileName}), get({local, size})) =:= false) of
                    true ->
                    throw({'$return', false});
                    false ->
                    (get({This, '$class'})):processFile(This, get({local, fileItem})),
                    (fun(Target_N68627) -> (get({Target_N68627, '$class'})):put(Target_N68627, get(allbinary_java:static_key('DownloadItemData', 'SIZE')), allbinary_java:to_string(get({local, size}))) end)((get({This, '$class'})):getRequestHashMap(This))
                end;
                false ->
                (fun(Target_N68329) -> (get({Target_N68329, '$class'})):remove(Target_N68329, get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((get({This, '$class'})):getRequestHashMap(This))
            end,
            LicenseFileObject = (fun(Target_N68737) -> (get({Target_N68737, '$class'})):get(Target_N68737, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68794) -> (get({Target_N68794, '$class'})):isValid(Target_N68794, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, LicenseFileObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                'HttpFileUploadUtil':log(get({local, fileItem})),
                case ((get({This, '$class'})):isValid(This, get({local, fileName}), get({local, size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (get({This, '$class'})):processFile(This, get({local, fileItem}))
                end;
                false ->
                (fun(Target_N68837) -> (get({Target_N68837, '$class'})):remove(Target_N68837, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((get({This, '$class'})):getRequestHashMap(This))
            end,
            ExtraFilesObject = (fun(Target_N69148) -> (get({Target_N69148, '$class'})):get(Target_N69148, get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N69205) -> (get({Target_N69205, '$class'})):isValid(Target_N69205, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, ExtraFilesObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                'HttpFileUploadUtil':log(get({local, fileItem})),
                case ((get({This, '$class'})):isValid(This, get({local, fileName}), get({local, size})) =:= false) of
                    true ->
                    ok;
                    false ->
                    (get({This, '$class'})):processFile(This, get({local, fileItem})),
                    (get({This, '$class'})):unzip(This, get({local, fileItem}))
                end;
                false ->
                (fun(Target_N69248) -> (get({Target_N69248, '$class'})):remove(Target_N69248, get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((get({This, '$class'})):getRequestHashMap(This))
            end,
            HashMap = (get({This, '$class'})):getRequestHashMap(This),
            (get({HashMap, '$class'})):put(HashMap, get({get({This, basicItemData}), 'ID'}), (get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))),
            LicenseObject = (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))),
            case (LicenseObject =/= undefined) of
                true ->
                (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')), (get({(LicenseObject), '$class'})):getName((LicenseObject)));
                false ->
                (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE')), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
            end,
            FileObject = (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('DownloadItemData', 'FILE'))),
            case (FileObject =/= undefined) of
                true ->
                (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'FILE')), (get({(FileObject), '$class'})):getName((FileObject)));
                false ->
                (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('DownloadItemData', 'FILE')), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
            end,
            put({This, downloadableItem}, 'DownloadableItem':new(HashMap)),
            DownloadableItemValidation = 'DownloadableItemValidation':new(get({This, downloadableItem})),
            case ((get({DownloadableItemValidation, '$class'})):isValid(DownloadableItemValidation) =:= false) of
                true ->
                case (fun(Target_N70274) -> (get({Target_N70274, '$class'})):contains(Target_N70274, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "DownloadableItem is not valid", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E_N70432 when E_N70432 =/= '$break', E_N70432 =/= '$continue', (not is_tuple(E_N70432) orelse element(1, E_N70432) =/= '$return') ->
            case (fun(Target_N70443) -> (get({Target_N70443, '$class'})):contains(Target_N70443, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Exception in validation", This, get({get({This, commonStrings}), 'IS_VALID'}), E_N70432);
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
            Command = (fun(Target_N70789) -> (get({Target_N70789, '$class'})):get(Target_N70789, get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N70859) -> (get({Target_N70859, '$class'})):isEmpty(Target_N70859, Command) end)('StringValidationUtil':getInstance()) orelse ((get({Command, '$class'})):compareTo(Command, get({get({This, commonStrings}), 'UPDATE'})) =/= 0)) of
                true ->
                throw({'$return', get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
                false -> ok
            end,
            case (get({This, itemInterface}) =:= undefined) of
                true ->
                ITEM_NOT_FOUND = "Item Does Not Exist",
                case (fun(Target_N71050) -> (get({Target_N71050, '$class'})):contains(Target_N71050, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), ITEM_NOT_FOUND, This, "validationInfo()");
                    false -> ok
                end,
                throw({'$return', ITEM_NOT_FOUND});
                false -> ok
            end,
            BasicItemValidation = 'BasicItemValidation':new(get({This, itemInterface})),
            case ((get({BasicItemValidation, '$class'})):isValid(BasicItemValidation) =:= false) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({BasicItemValidation, '$class'})):validationInfo(BasicItemValidation)),
                (get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N71360) -> (get({Target_N71360, '$class'})):getStoreName(Target_N71360) end)((get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N71408) -> (get({Target_N71408, '$class'})):toString(Target_N71408) end)((fun(Target_N71415) -> (get({Target_N71415, '$class'})):append(Target_N71415, (get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) end)((fun(Target_N71422) -> (get({Target_N71422, '$class'})):append(Target_N71422, (get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N71429) -> (get({Target_N71429, '$class'})):append(Target_N71429, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            case (fun(Target_N71531) -> (get({Target_N71531, '$class'})):contains(Target_N71531, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Category: ", FullCategory]), This, "validationInfo()");
                false -> ok
            end,
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Category "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " does not exist."),
                (get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                false -> ok
            end,
            DownloadableFileObject = (fun(Target_N71860) -> (get({Target_N71860, '$class'})):get(Target_N71860, get(allbinary_java:static_key('DownloadItemData', 'FILE'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N71917) -> (get({Target_N71917, '$class'})):isValid(Target_N71917, DownloadableFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, DownloadableFileObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                (get({This, '$class'})):validationInfo(This, StringBuffer, get({local, fileName}), get({local, size}));
                false ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Download File Missing"),
                (get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
            end,
            LicenseFileObject = (fun(Target_N72203) -> (get({Target_N72203, '$class'})):get(Target_N72203, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72260) -> (get({Target_N72260, '$class'})):isValid(Target_N72260, LicenseFileObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, LicenseFileObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                (get({This, '$class'})):validationInfo(This, StringBuffer, get({local, fileName}), get({local, size}));
                false ->
                ok
            end,
            ExtraFilesObject = (fun(Target_N72488) -> (get({Target_N72488, '$class'})):get(Target_N72488, get(allbinary_java:static_key('DownloadItemData', 'EXTRA_FILES'))) end)((get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N72545) -> (get({Target_N72545, '$class'})):isValid(Target_N72545, ExtraFilesObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                put({local, fileItem}, ExtraFilesObject),
                put({local, fileName}, (get({get({local, fileItem}), '$class'})):getName(get({local, fileItem}))),
                put({local, size}, (get({get({local, fileItem}), '$class'})):getSize(get({local, fileItem}))),
                (get({This, '$class'})):validationInfo(This, StringBuffer, get({local, fileName}), get({local, size}));
                false ->
                ok
            end,
            case (get({This, downloadableItem}) =/= undefined) of
                true ->
                DownloadableItemValidation = 'DownloadableItemValidation':new(get({This, downloadableItem})),
                case ((get({DownloadableItemValidation, '$class'})):isValid(DownloadableItemValidation) =:= false) of
                    true ->
                    Log = (get({DownloadableItemValidation, '$class'})):validationInfo(DownloadableItemValidation),
                    case (fun(Target_N72940) -> (get({Target_N72940, '$class'})):contains(Target_N72940, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Log, This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    (get({StringBuffer, '$class'})):append(StringBuffer, Log),
                    (get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73154) -> (get({Target_N73154, '$class'})):contains(Target_N73154, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isValid(This, FileName, Size) when (is_list(FileName) orelse FileName =:= undefined), is_integer(Size) ->
        try
        FileData = 'FileData':getInstance(),
        case (Size > get({FileData, 'MINDOWNLOADABLEFILESIZE'})) of
            true ->
            case (Size < get({FileData, 'MAXDOWNLOADABLEFILESIZE'})) of
                true ->
                case (not (fun(Target_N74074) -> (get({Target_N74074, '$class'})):isValidRequired(Target_N74074, FileName, get({FileData, 'MINLEN'}), get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    case (fun(Target_N74153) -> (get({Target_N74153, '$class'})):contains(Target_N74153, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        put({local, stringBuffer}, 'StringMaker':new()),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "File name is not valid: "),
                        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), FileName),
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false ->
                    ok
                end;
                false ->
                case (fun(Target_N73754) -> (get({Target_N73754, '$class'})):contains(Target_N73754, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    put({local, stringBuffer}, 'StringMaker':new()),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "File Size To Large: "),
                    (get({get({local, stringBuffer}), '$class'})):appendlong(get({local, stringBuffer}), Size),
                    (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), ">"),
                    (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), trunc(get({FileData, 'MAXDOWNLOADABLEFILESIZE'}))),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false})
            end;
            false ->
            case (fun(Target_N73401) -> (get({Target_N73401, '$class'})):contains(Target_N73401, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                put({local, stringBuffer}, 'StringMaker':new()),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "File Size To Small: "),
                (get({get({local, stringBuffer}), '$class'})):appendlong(get({local, stringBuffer}), Size),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), ">"),
                (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), trunc(get({FileData, 'MINDOWNLOADABLEFILESIZE'}))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({get({This, commonStrings}), 'IS_VALID'}));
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
        case (Size > get({FileData, 'MINDOWNLOADABLEFILESIZE'})) of
            true ->
            case (Size < get({FileData, 'MAXDOWNLOADABLEFILESIZE'})) of
                true ->
                case (not (fun(Target_N74786) -> (get({Target_N74786, '$class'})):isValidRequired(Target_N74786, FileName, get({FileData, 'MINLEN'}), get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, "File Name must be more than "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get({FileData, 'MINLEN'}))),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " and less than "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get({FileData, 'MAXLEN'}))),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " characters in length: "),
                    (get({StringBuffer, '$class'})):append(StringBuffer, FileName),
                    (get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                    false ->
                    ok
                end;
                false ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "File Is Not The Right Size. "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get({FileData, 'MINDOWNLOADABLEFILESIZE'}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, "< >"),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get({FileData, 'MAXDOWNLOADABLEFILESIZE'}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
            end;
            false -> ok
        end;
validationInfo(This, Argument1, Argument2, Argument3) ->
    'DownloadableInventoryItemView':validationInfo(This, Argument1, Argument2, Argument3).

% throws Exception
getTransformInfoInterface(This) ->
        'DownloadableInventoryItemView':getTransformInfoInterface(This).

