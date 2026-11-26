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
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil
% import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileData
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonLabels
% import org.apache.commons.fileupload.FileItem
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AddFileValidationView').
-allbinary_package('views.admin.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['InventoryItemView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InventoryItemView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'ADDPRODUCT'}, "Add Product"),
    erlang:put({?MODULE, 'NEXTSTEP'}, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'NEXT'}), " Step"])),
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
        'InventoryItemView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Command = (fun(Target_N66821) -> (erlang:get({Target_N66821, '$class'})):get(Target_N66821, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N66891) -> (erlang:get({Target_N66891, '$class'})):isEmpty(Target_N66891, Command) end)('StringValidationUtil':getInstance()) orelse ((((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDPRODUCT'))) =/= 0) andalso ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'NEXTSTEP'))) =/= 0)))) of
                true ->
                case (fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):contains(Target_N67024, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Invalid AdminCommand: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Command),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " must be: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDPRODUCT'))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " or "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('AddFileValidationView', 'NEXTSTEP'))),
                    (fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):putF(Target_N67312, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            BasicItemValidation = 'BasicItemValidation':new(erlang:get({This, itemInterface})),
            case ((erlang:get({BasicItemValidation, '$class'})):isValid(BasicItemValidation) =:= false) of
                true ->
                case (fun(Target_N67500) -> (erlang:get({Target_N67500, '$class'})):contains(Target_N67500, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):putF(Target_N67559, (erlang:get({BasicItemValidation, '$class'})):validationInfo(BasicItemValidation), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):getStoreName(Target_N67674) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):setCategory(Target_N67714, ((erlang:get({StoreFrontInterface, '$class'})):getCategoryPath(StoreFrontInterface) + (fun(Target_N67754) -> (erlang:get({Target_N67754, '$class'})):getCategory(Target_N67754) end)(erlang:get({This, itemInterface})))) end)(erlang:get({This, itemInterface})),
            FullCategory = (fun(Target_N67792) -> (erlang:get({Target_N67792, '$class'})):toString(Target_N67792) end)((fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):append(Target_N67799, (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):getCategory(Target_N67874) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):append(Target_N67806, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N67813) -> (erlang:get({Target_N67813, '$class'})):append(Target_N67813, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                case (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):contains(Target_N68002, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):putF(Target_N68061, allbinary_java:string_concat(["Category Does Not Exist: ", FullCategory]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):getItem(Target_N68156, (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):getId(Target_N68189) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):getInventoryEntityInstance(Target_N68163) end)('InventoryEntityFactory':getInstance())) =/= undefined) of
                true ->
                case (fun(Target_N68222) -> (erlang:get({Target_N68222, '$class'})):contains(Target_N68222, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68281) -> (erlang:get({Target_N68281, '$class'})):putF(Target_N68281, "Item Already Exists", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            ImageFileItemObject = (fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):get(Target_N68367, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):isValid(Target_N68424, ImageFileItemObject) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                FileItem = ImageFileItemObject,
                FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
                Size = (erlang:get({FileItem, '$class'})):getSize(FileItem),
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
            case (fun(Target_N68744) -> (erlang:get({Target_N68744, '$class'})):contains(Target_N68744, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):put(Target_N68803, "Exception in validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            Command = (fun(Target_N69090) -> (erlang:get({Target_N69090, '$class'})):get(Target_N69090, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case ((fun(Target_N69160) -> (erlang:get({Target_N69160, '$class'})):isEmpty(Target_N69160, Command) end)('StringValidationUtil':getInstance()) orelse ((((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'ADDPRODUCT'))) =/= 0) andalso ((erlang:get({Command, '$class'})):compareTo(Command, erlang:get(allbinary_java:static_key('AddFileValidationView', 'NEXTSTEP'))) =/= 0)))) of
                true ->
                throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
                false -> ok
            end,
            BasicItemValidation = 'BasicItemValidation':new(erlang:get({This, itemInterface})),
            case ((erlang:get({BasicItemValidation, '$class'})):isValid(BasicItemValidation) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({BasicItemValidation, '$class'})):validationInfo(BasicItemValidation)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance((fun(Target_N69516) -> (erlang:get({Target_N69516, '$class'})):getStoreName(Target_N69516) end)((erlang:get({This, '$class'})):getWeblisketSession(This))),
            FullCategory = (fun(Target_N69564) -> (erlang:get({Target_N69564, '$class'})):toString(Target_N69564) end)((fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):append(Target_N69571, (fun(Target_N69646) -> (erlang:get({Target_N69646, '$class'})):getCategory(Target_N69646) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N69578) -> (erlang:get({Target_N69578, '$class'})):append(Target_N69578, (erlang:get({StoreFrontInterface, '$class'})):getCurrentHostNamePath(StoreFrontInterface)) end)((fun(Target_N69585) -> (erlang:get({Target_N69585, '$class'})):append(Target_N69585, 'URLGLOBALS':getWebappPath()) end)('StringMaker':new())))),
            case (fun(Target_N69687) -> (erlang:get({Target_N69687, '$class'})):contains(Target_N69687, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):putF(Target_N69746, allbinary_java:string_concat(["Category: ", FullCategory]), This, "validationInfo()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CategoryFile = 'AbFile':createAbFile(FullCategory),
            case (not (erlang:get({CategoryFile, '$class'})):isDirectory(CategoryFile)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Category "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69926) -> (erlang:get({Target_N69926, '$class'})):getCategory(Target_N69926) end)(erlang:get({This, itemInterface}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " does not exist.<br />");
                false -> ok
            end,
            try
                case ((fun(Target_N69993) -> (erlang:get({Target_N69993, '$class'})):getItem(Target_N69993, (fun(Target_N70026) -> (erlang:get({Target_N70026, '$class'})):getId(Target_N70026) end)(erlang:get({This, itemInterface}))) end)((fun(Target_N70000) -> (erlang:get({Target_N70000, '$class'})):getInventoryEntityInstance(Target_N70000) end)('InventoryEntityFactory':getInstance())) =/= undefined) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is already in use. Refresh the page for a valid id.<br/>");
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N70101) -> (erlang:get({Target_N70101, '$class'})):contains(Target_N70101, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70160) -> (erlang:get({Target_N70160, '$class'})):putF(Target_N70160, "Existing Item With MoneyException", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            AnyType = (fun(Target_N70230) -> (erlang:get({Target_N70230, '$class'})):get(Target_N70230, erlang:get({erlang:get({This, basicItemData}), 'IMAGE'})) end)((erlang:get({This, '$class'})):getRequestHashMap(This)),
            case (fun(Target_N70287) -> (erlang:get({Target_N70287, '$class'})):isValid(Target_N70287, AnyType) end)('HttpFileUploadUtil':getInstance()) of
                true ->
                FileItem = AnyType,
                FileName = (erlang:get({FileItem, '$class'})):getName(FileItem),
                FileItemFieldName = (erlang:get({FileItem, '$class'})):getFieldName(FileItem),
                Size = (erlang:get({FileItem, '$class'})):getSize(FileItem),
                (erlang:get({This, '$class'})):validationInfo(This, StringBuffer, FileName, FileItemFieldName, Size);
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E_N70576 when E_N70576 =/= '$break', E_N70576 =/= '$continue', (not is_tuple(E_N70576) orelse element(1, E_N70576) =/= '$return') ->
            case (fun(Target_N70587) -> (erlang:get({Target_N70587, '$class'})):contains(Target_N70587, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70646) -> (erlang:get({Target_N70646, '$class'})):put(Target_N70646, "Failed to generate validation error info", This, "validationInfo()", E_N70576) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isValid(This, FileName, Size) when (is_list(FileName) orelse FileName =:= undefined), is_integer(Size) ->
        try
        FileData = 'FileData':getInstance(),
        case (Size > erlang:get({FileData, 'MINIMAGEFILESIZE'})) of
            true ->
            case (Size < erlang:get({FileData, 'MAXIMAGEFILESIZE'})) of
                true ->
                case (not (fun(Target_N71528) -> (erlang:get({Target_N71528, '$class'})):isValidRequired(Target_N71528, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                    true ->
                    throw({'$return', false});
                    false ->
                    PathData = 'AbPathData':getInstance(),
                    Extension = (erlang:get({PathData, '$class'})):getExtension(PathData, FileName),
                    UploadMedia = 'UploadMediaSingleton':getInstance(),
                    case ((not (erlang:get({UploadMedia, '$class'})):isWriterSupported(UploadMedia, Extension)) andalso (not (erlang:get({UploadMedia, '$class'})):isReaderSupported(UploadMedia, Extension))) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end
                end;
                false ->
                case (fun(Target_N71201) -> (erlang:get({Target_N71201, '$class'})):contains(Target_N71201, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N70743', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N71306) -> (erlang:get({Target_N71306, '$class'})):append(Target_N71306, "File Size To Large: ") end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                    (fun(Target_N71333) -> (erlang:get({Target_N71333, '$class'})):appendlong(Target_N71333, Size) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                    (fun(Target_N71364) -> (erlang:get({Target_N71364, '$class'})):append(Target_N71364, ">") end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                    (fun(Target_N71391) -> (erlang:get({Target_N71391, '$class'})):appendint(Target_N71391, trunc(erlang:get({FileData, 'MAXIMAGEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                    (fun(Target_N71430) -> (erlang:get({Target_N71430, '$class'})):putF(Target_N71430, (fun(Target_N71450) -> (erlang:get({Target_N71450, '$class'})):toString(Target_N71450) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false})
            end,
            (erlang:get({This, '$class'})):processImageFiles(This);
            false ->
            case (fun(Target_N70841) -> (erlang:get({Target_N70841, '$class'})):contains(Target_N70841, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N70743', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N70946) -> (erlang:get({Target_N70946, '$class'})):append(Target_N70946, "File Size To Small: ") end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                (fun(Target_N70973) -> (erlang:get({Target_N70973, '$class'})):appendlong(Target_N70973, Size) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                (fun(Target_N71004) -> (erlang:get({Target_N71004, '$class'})):append(Target_N71004, ">") end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                (fun(Target_N71031) -> (erlang:get({Target_N71031, '$class'})):appendint(Target_N71031, trunc(erlang:get({FileData, 'MINIMAGEFILESIZE'}))) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})),
                (fun(Target_N71070) -> (erlang:get({Target_N71070, '$class'})):putF(Target_N71070, (fun(Target_N71090) -> (erlang:get({Target_N71090, '$class'})):toString(Target_N71090) end)(erlang:get({local, ?MODULE, 'N70743', stringBuffer})), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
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
                    case (not (fun(Target_N72522) -> (erlang:get({Target_N72522, '$class'})):isValidRequired(Target_N72522, FileName, erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "FileName must be >"),
                        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINLEN'}))),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and <"),
                        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXLEN'}))),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>");
                        false ->
                        PathData = 'AbPathData':getInstance(),
                        Extension = (erlang:get({PathData, '$class'})):getExtension(PathData, FileName),
                        UploadMedia = 'UploadMediaSingleton':getInstance(),
                        case ((not (erlang:get({UploadMedia, '$class'})):isWriterSupported(UploadMedia, Extension)) andalso (not (erlang:get({UploadMedia, '$class'})):isReaderSupported(UploadMedia, Extension))) of
                            true ->
                            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Image type: "),
                            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Extension),
                            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " not supported.<br />");
                            false -> ok
                        end
                    end;
                    false ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Image File Is To Large. "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINIMAGEFILESIZE'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " < > "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXIMAGEFILESIZE'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
                end;
                false -> ok
            end;
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Image File Is To Small. "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MINIMAGEFILESIZE'}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " < > "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({FileData, 'MAXIMAGEFILESIZE'}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br/>")
        end;
validationInfo(This, Argument1, Argument2, Argument3, Argument4) ->
    'InventoryItemView':validationInfo(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
getTransformInfoInterface(This) ->
        'InventoryItemView':getTransformInfoInterface(This).

