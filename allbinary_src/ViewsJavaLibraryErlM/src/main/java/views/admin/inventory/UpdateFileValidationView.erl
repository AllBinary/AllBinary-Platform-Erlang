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
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation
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
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.apache.commons.fileupload.FileItem
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UpdateFileValidationView').
-allbinary_package('views.admin.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['InventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InventoryItemView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'UPDATEPRODUCT'}, erlang:get({'CommonStrings':getInstance(), 'UPDATE'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'InventoryItemView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Command = (fun(Target_N66680) -> (erlang:get({Target_N66680, '$class'})):get(Target_N66680, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((Command =:= undefined) orelse ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('UpdateFileValidationView', 'UPDATEPRODUCT'))) =/= 0)) of
                true ->
                case (fun(Target_N66819) -> (erlang:get({Target_N66819, '$class'})):contains(Target_N66819, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):putF(Target_N66878, allbinary_java:string_concat(["Invalid AdminCommand=", Command]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):isValid(Target_N66973) end)('BasicItemValidation':new(erlang:get({This, itemInterface}))) =:= false) of
                true ->
                case (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):contains(Target_N67032, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67091) -> (erlang:get({Target_N67091, '$class'})):putF(Target_N67091, "BasicItem is not valid", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):getStoreName(Target_N67194) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67368) -> (erlang:get({Target_N67368, '$class'})):getCategory(Target_N67368) end)(erlang:get({This, itemInterface}))),
            FullCategory = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                case (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):contains(Target_N67523, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67582) -> (erlang:get({Target_N67582, '$class'})):putF(Target_N67582, allbinary_java:string_concat(["Category Does Not Exist: ", FullCategory]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            InventoryEntity = (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):getInventoryEntityInstance(Target_N67681) end)('InventoryEntityFactory':getInstance()),
            case ((erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):getId(Target_N67745) end)(erlang:get({This, itemInterface}))) =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            AnyType = (fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):get(Target_N67809, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):isValid(Target_N67866, AnyType) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                FileItem = AnyType,
                Size = (erlang:get({FileItem, '$class'})):getSize(FileItem),
                FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
                'HttpFileUploadUtil':log(FileItem),
                case ((erlang:get({This, '$class'})):isValid(This, FileName, Size) =:= false) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):contains(Target_N68186, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):put(Target_N68245, "Exception in validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
validationInfo(This) ->
        try
        StringBuffer = 'StringMaker':new(),
        Command = (fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):get(Target_N68524, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
        case ((Command =:= undefined) orelse ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('UpdateFileValidationView', 'UPDATEPRODUCT'))) =/= 0)) of
            true ->
            throw({'$return', erlang:get({'CommonSeps':getInstance(), 'SPACE'})});
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68711) -> (erlang:get({Target_N68711, '$class'})):validationInfo(Target_N68711) end)('BasicItemValidation':new(erlang:get({This, itemInterface})))),
        StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N68776) -> (erlang:get({Target_N68776, '$class'})):getStoreName(Target_N68776) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
        FullCategory = (('URLGLOBALS':getWebappPath() + (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) + (fun(Target_N68877) -> (erlang:get({Target_N68877, '$class'})):getCategory(Target_N68877) end)(erlang:get({This, itemInterface}))),
        case (fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):contains(Target_N68920, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68979) -> (erlang:get({Target_N68979, '$class'})):putF(Target_N68979, allbinary_java:string_concat(["Category: ", FullCategory]), This, "validationInfo()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        try
            case ((fun(Target_N69044) -> (erlang:get({Target_N69044, '$class'})):getItem(Target_N69044, (fun(Target_N69077) -> (erlang:get({Target_N69077, '$class'})):getId(Target_N69077) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N69051) -> (erlang:get({Target_N69051, '$class'})):getInventoryEntityInstance(Target_N69051) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Item does not exist.<br>");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69152) -> (erlang:get({Target_N69152, '$class'})):contains(Target_N69152, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69211) -> (erlang:get({Target_N69211, '$class'})):putF(Target_N69211, "Existing Item With MoneyException", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        AnyType = (fun(Target_N69281) -> (erlang:get({Target_N69281, '$class'})):get(Target_N69281, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
        case (fun(Target_N69338) -> (erlang:get({Target_N69338, '$class'})):isValid(Target_N69338, AnyType) end)('HttpFileUploadUtil':getInstance()) of
            true ->
            FileItem = AnyType,
            Size = (erlang:get({FileItem, '$class'})):getSize(FileItem),
            FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
            FileItemFieldName = (erlang:get({FileItem, '$class'})):getFieldName(FileItem),
            (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, FileName, FileItemFieldName, Size);
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isValid(This, FileName, Size) when (is_list(FileName) orelse FileName =:= undefined), is_integer(Size) ->
        try
        FileData = 'FileData':getInstance(),
        case (Size > erlang:get({FileData, 'MINIMAGEFILESIZE'})) of
            true ->
            case (Size < erlang:get({FileData, 'MAXIMAGEFILESIZE'})) of
                true ->
                case (not (fun(Target_N70108) -> (erlang:get({Target_N70108, '$class'})):isValidRequired(Target_N70108, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                case (fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):contains(Target_N69788, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Size To Large: "),
                    (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, Size),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ">"),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXIMAGEFILESIZE'}))),
                    (fun(Target_N70010) -> (erlang:get({Target_N70010, '$class'})):putF(Target_N70010, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false})
            end,
            (erlang:get({This, '$class'})):processImageFiles(This);
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isValid(This, Argument1, Argument2) ->
    'InventoryItemView':isValid(This, Argument1, Argument2).

validationInfo(This, StringBuffer, FileName, FileItemFieldName, Size) when (is_list(FileName) orelse FileName =:= undefined), (is_list(FileItemFieldName) orelse FileItemFieldName =:= undefined), is_integer(Size) ->
        FileData = 'FileData':getInstance(),
        case (Size > erlang:get({FileData, 'MINIMAGEFILESIZE'})) of
            true ->
            case ((erlang:get({FileItemFieldName, '$class'})):compareTo(FileItemFieldName, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) =:= 0) of
                true ->
                case (Size < erlang:get({FileData, 'MAXIMAGEFILESIZE'})) of
                    true ->
                    case (not (fun(Target_N70661) -> (erlang:get({Target_N70661, '$class'})):isValidRequired(Target_N70661, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "FileName must be >"),
                        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINLEN'}))),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "and <"),
                        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXLEN'}))),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                        false -> ok
                    end;
                    false ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Image File Is Not The Right Size. "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINIMAGEFILESIZE'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "< > "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXIMAGEFILESIZE'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />")
                end;
                false -> ok
            end;
            false -> ok
        end;
validationInfo(This, Argument1, Argument2, Argument3, Argument4) ->
    'InventoryItemView':validationInfo(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getTransformInfoInterface(This) ->
        'InventoryItemView':getTransformInfoInterface(This).

