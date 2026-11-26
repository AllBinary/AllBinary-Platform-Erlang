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
% package org.allbinary.logic.visual.transform.info
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.Encoder
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.OutputTypeData
% import org.allbinary.logic.io.path.AbFilePath
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.info.data.TransformInfoDataData
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData
% import org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfo').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoInterface
-allbinary_implements(['TransformInfoInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    erlang:put({This, isChild}, false),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, objectFileName, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    allbinary_java:init_field(This, objectConfigFileName, undefined),
    allbinary_java:init_field(This, objectConfigInterface, undefined),
    allbinary_java:init_field(This, template, undefined),
    allbinary_java:init_field(This, templateFileName, undefined),
    allbinary_java:init_field(This, dataFileName, undefined),
    erlang:put({This, data}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name).

new(Name, ObjectFileName, ObjectConfigFileName, TemplateFileName, DataFileName) when (is_list(Name) orelse Name =:= undefined), (is_list(ObjectFileName) orelse ObjectFileName =:= undefined), (is_list(ObjectConfigFileName) orelse ObjectConfigFileName =:= undefined), (is_list(TemplateFileName) orelse TemplateFileName =:= undefined), (is_list(DataFileName) orelse DataFileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, ObjectFileName, ObjectConfigFileName, TemplateFileName, DataFileName),
    This.

'$init'(This, Name, ObjectFileName, ObjectConfigFileName, TemplateFileName, DataFileName) when (is_list(Name) orelse Name =:= undefined), (is_list(ObjectFileName) orelse ObjectFileName =:= undefined), (is_list(ObjectConfigFileName) orelse ObjectConfigFileName =:= undefined), (is_list(TemplateFileName) orelse TemplateFileName =:= undefined), (is_list(DataFileName) orelse DataFileName =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):setObjectFile(This, ObjectFileName),
        (erlang:get({This, '$class'})):setObjectConfigFile(This, ObjectConfigFileName),
        (erlang:get({This, '$class'})):setTemplateFile(This, TemplateFileName),
        (erlang:get({This, '$class'})):setDataFile(This, DataFileName).

% throws Exception
override(This, HashMap) ->
        TransformInfoData = 'TransformInfoData':getInstance(),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        AName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'NAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, AName)) of
            true ->
            erlang:put({This, name}, AName);
            false -> ok
        end,
        case (fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):contains(Target_N67878, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            erlang:put({local, ?MODULE, 'N67636', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N67976) -> (erlang:get({Target_N67976, '$class'})):append(Target_N67976, "TransformInfo properties overridden for: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N68003) -> (erlang:get({Target_N68003, '$class'})):append(Target_N68003, (erlang:get({This, '$class'})):getName(This)) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N68037) -> (erlang:get({Target_N68037, '$class'})):append(Target_N68037, "\n properties: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N68064) -> (erlang:get({Target_N68064, '$class'})):append(Target_N68064, (erlang:get({HashMap, '$class'})):toString(HashMap)) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):putF(Target_N68103, (fun(Target_N68123) -> (erlang:get({Target_N68123, '$class'})):toString(Target_N68123) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        AStoreName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, AStoreName)) of
            true ->
            erlang:put({This, storeName}, AStoreName);
            false -> ok
        end,
        AObjectFileName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTFILENAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, AObjectFileName)) of
            true ->
            erlang:put({This, objectFileName}, AObjectFileName);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67636', stringBuffer}, 'StringMaker':new()),
        (fun(Target_N68492) -> (erlang:get({Target_N68492, '$class'})):append(Target_N68492, 'URLGLOBALS':getMainPath()) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
        (fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):append(Target_N68531, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
        (fun(Target_N68578) -> (erlang:get({Target_N68578, '$class'})):append(Target_N68578, erlang:get({This, storeName})) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
        (fun(Target_N68612) -> (erlang:get({Target_N68612, '$class'})):append(Target_N68612, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
        FileAbPath = 'AbPath':new((fun(Target_N68680) -> (erlang:get({Target_N68680, '$class'})):toString(Target_N68680) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        AObject = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECT'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, AObject)) of
            true ->
            case (fun(Target_N68855) -> (erlang:get({Target_N68855, '$class'})):contains(Target_N68855, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68914) -> (erlang:get({Target_N68914, '$class'})):putF(Target_N68914, allbinary_java:string_concat(["TransformInfo override view Object for: ", (erlang:get({This, '$class'})):getName(This)]), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67636', fileDataString}, (fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):get(Target_N68978, 'AbPath':new((erlang:get({FileAbPath, '$class'})):toString(FileAbPath), AObject)) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectData':getInstance(), 'ENCRYPTED_EXTENSION'})))),
            case (erlang:get({local, ?MODULE, 'N67636', fileDataString}) =/= undefined) of
                true ->
                erlang:put({This, anyType}, erlang:get({local, ?MODULE, 'N67636', fileDataString}));
                false -> ok
            end;
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'})))) of
            true ->
            case (fun(Target_N69247) -> (erlang:get({Target_N69247, '$class'})):contains(Target_N69247, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69306) -> (erlang:get({Target_N69306, '$class'})):putF(Target_N69306, allbinary_java:string_concat(["TransformInfo override ObjectConfig for: ", (erlang:get({This, '$class'})):getName(This)]), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setObjectConfig(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'})));
            false -> ok
        end,
        ObjectConfigFileName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ObjectConfigFileName)) of
            true ->
            case (fun(Target_N69544) -> (erlang:get({Target_N69544, '$class'})):contains(Target_N69544, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):putF(Target_N69603, allbinary_java:string_concat(["TransformInfo override ObjectConfig File for: ", (erlang:get({This, '$class'})):getName(This)]), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setObjectConfigFile(This, ObjectConfigFileName);
            false -> ok
        end,
        Type = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'OutputTypeData':getInstance(), 'NAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Type)) of
            true ->
            case ((erlang:get({This, '$class'})):getObjectConfigInterface(This) =:= undefined) of
                true ->
                (erlang:get({This, '$class'})):setObjectConfigInterface(This, 'TransformInfoObjectConfig':new(This));
                false -> ok
            end,
            (fun(Target_N69880) -> (erlang:get({Target_N69880, '$class'})):setOutputTypeName(Target_N69880, Type) end)((erlang:get({This, '$class'})):getObjectConfigInterface(This));
            false -> ok
        end,
        ATemplateFileName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'TEMPLATEFILENAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ATemplateFileName)) of
            true ->
            erlang:put({This, templateFileName}, ATemplateFileName);
            false -> ok
        end,
        ATemplate = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'TEMPLATE'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ATemplate)) of
            true ->
            case (fun(Target_N70176) -> (erlang:get({Target_N70176, '$class'})):contains(Target_N70176, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70235) -> (erlang:get({Target_N70235, '$class'})):putF(Target_N70235, allbinary_java:string_concat(["TransformInfo override Template for: ", (erlang:get({This, '$class'})):getName(This)]), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67636', fileDataString}, (fun(Target_N70299) -> (erlang:get({Target_N70299, '$class'})):get(Target_N70299, 'AbPath':new((erlang:get({FileAbPath, '$class'})):toString(FileAbPath), ATemplate)) end)('CryptFileReader':new(erlang:get({'TransformInfoTemplateData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'})))),
            case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N67636', fileDataString}))) of
                true ->
                erlang:put({This, template}, erlang:get({local, ?MODULE, 'N67636', fileDataString}));
                false -> ok
            end;
            false -> ok
        end,
        ADataFileName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'DATAFILENAME'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ADataFileName)) of
            true ->
            erlang:put({This, dataFileName}, ADataFileName);
            false -> ok
        end,
        AData = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'DATA'})),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, AData)) of
            true ->
            case (fun(Target_N70764) -> (erlang:get({Target_N70764, '$class'})):contains(Target_N70764, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70823) -> (erlang:get({Target_N70823, '$class'})):putF(Target_N70823, allbinary_java:string_concat(["TransformInfo override Data for: ", (erlang:get({This, '$class'})):getName(This)]), This, "override(HashMap hashMap)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67636', fileDataString}, (fun(Target_N70887) -> (erlang:get({Target_N70887, '$class'})):get(Target_N70887, 'AbPath':new((erlang:get({FileAbPath, '$class'})):toString(FileAbPath), AData)) end)('CryptFileReader':new(erlang:get({'TransformInfoDataData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoDataData':getInstance(), 'ENCRYPTED_EXTENSION'})))),
            case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N67636', fileDataString}))) of
                true ->
                erlang:put({This, data}, erlang:get({local, ?MODULE, 'N67636', fileDataString}));
                false -> ok
            end;
            false -> ok
        end,
        case (fun(Target_N71093) -> (erlang:get({Target_N71093, '$class'})):contains(Target_N71093, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            erlang:put({local, ?MODULE, 'N67636', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N71181) -> (erlang:get({Target_N71181, '$class'})):append(Target_N71181, "Name: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71208) -> (erlang:get({Target_N71208, '$class'})):append(Target_N71208, AName) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71239) -> (erlang:get({Target_N71239, '$class'})):append(Target_N71239, "\nTemp Object File: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71266) -> (erlang:get({Target_N71266, '$class'})):append(Target_N71266, AObject) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71297) -> (erlang:get({Target_N71297, '$class'})):append(Target_N71297, "\nTemp Object Config File: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71324) -> (erlang:get({Target_N71324, '$class'})):append(Target_N71324, (fun(Target_N71341) -> (erlang:get({Target_N71341, '$class'})):toString(Target_N71341) end)((erlang:get({This, '$class'})):getObjectConfigFilePath(This))) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71366) -> (erlang:get({Target_N71366, '$class'})):append(Target_N71366, "\nTemp Template File: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71393) -> (erlang:get({Target_N71393, '$class'})):append(Target_N71393, ATemplate) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71424) -> (erlang:get({Target_N71424, '$class'})):append(Target_N71424, "\nTemp Data File: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71451) -> (erlang:get({Target_N71451, '$class'})):append(Target_N71451, AData) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71482) -> (erlang:get({Target_N71482, '$class'})):append(Target_N71482, "\nStore Name: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71509) -> (erlang:get({Target_N71509, '$class'})):append(Target_N71509, AStoreName) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71540) -> (erlang:get({Target_N71540, '$class'})):append(Target_N71540, "\nObjectFile: ") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71567) -> (erlang:get({Target_N71567, '$class'})):append(Target_N71567, (erlang:get({This, '$class'})):getObjectFile(This)) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71601) -> (erlang:get({Target_N71601, '$class'})):append(Target_N71601, "->TransformInfo") end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})),
            (fun(Target_N71628) -> (erlang:get({Target_N71628, '$class'})):putF(Target_N71628, (fun(Target_N71648) -> (erlang:get({Target_N71648, '$class'})):toString(Target_N71648) end)(erlang:get({local, ?MODULE, 'N67636', stringBuffer})), This, "TransformInfoInterface(HashMap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (fun(Target_N71680) -> (erlang:get({Target_N71680, '$class'})):contains(Target_N71680, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N71739) -> (erlang:get({Target_N71739, '$class'})):putF(Target_N71739, (erlang:get({This, '$class'})):log(This), This, "override") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

log(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nObject File: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, objectFileName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nObject Config File Path: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getObjectConfigFile(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nTemplate File: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, templateFileName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nData File: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, dataFileName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nStore Name: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, storeName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getObjectFile(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "->TransformInfo"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TransformInfoInterface(HashMap)"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value).

getStoreName(This) ->
        erlang:get({This, storeName}).

setObject(This, AnyType) ->
        erlang:put({This, anyType}, AnyType).

setObjectFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectFileName}, Value).

setTemplate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, template}, Value).

setTemplateFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, templateFileName}, Value).

% throws Exception
setObjectConfigFileName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectConfigFileName}, Value).

% throws Exception
setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectConfigFileName}, Value),
        (erlang:get({This, '$class'})):setObjectConfigInterface(This, (fun(Target_N73039) -> (erlang:get({Target_N73039, '$class'})):getInstance(Target_N73039, erlang:get({This, abeClientInformation}), This, (erlang:get({This, '$class'})):getObjectConfigFilePath(This)) end)('TransformInfoObjectConfigAndManipulatorFactory':getInstance())).

% throws Exception
setObjectConfig(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        Document = 'DomDocumentHelper':create(Value),
        (erlang:get({This, '$class'})):setObjectConfigInterface(This, (fun(Target_N73219) -> (erlang:get({Target_N73219, '$class'})):getInstance(Target_N73219, erlang:get({This, abeClientInformation}), This, Document) end)('TransformInfoObjectConfigAndManipulatorFactory':getInstance())).

setDataFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, dataFileName}, Value).

setData(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, data}, Value).

getName(This) ->
        erlang:get({This, name}).

getObject(This) ->
        erlang:get({This, anyType}).

getObjectFile(This) ->
        erlang:get({This, objectFileName}).

getTemplate(This) ->
        erlang:get({This, template}).

getTemplateFile(This) ->
        erlang:get({This, templateFileName}).

% throws Exception
getTemplateFilePath(This) ->
        'AbFilePath':new((erlang:get({This, '$class'})):getTemplateFile(This)).

% throws Exception
getObjectConfigFilePath(This) ->
        'AbFilePath':new((erlang:get({This, '$class'})):getObjectConfigFile(This)).

% throws Exception
getDataFilePath(This) ->
        'AbFilePath':new((erlang:get({This, '$class'})):getDataFile(This)).

getObjectConfigFile(This) ->
        erlang:get({This, objectConfigFileName}).

getData(This) ->
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        DataFileString = (erlang:get({This, '$class'})):getDataFile(This),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, DataFileString)) of
            true ->
            try
                FileData = (fun(Target_N74108) -> (erlang:get({Target_N74108, '$class'})):get(Target_N74108, (erlang:get({This, '$class'})):getDataFilePath(This)) end)('CryptFileReader':new(erlang:get({'TransformInfoDataData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoDataData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
                case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({This, data}))) of
                    true ->
                    case (fun(Target_N74255) -> (erlang:get({Target_N74255, '$class'})):contains(Target_N74255, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N74314) -> (erlang:get({Target_N74314, '$class'})):putF(Target_N74314, allbinary_java:string_concat(["Data File overriding existing data: ", (erlang:get({This, '$class'})):getDataFilePath(This)]), This, "getData()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false -> ok
                end,
                erlang:put({This, data}, FileData)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N74413) -> (erlang:get({Target_N74413, '$class'})):contains(Target_N74413, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N74472) -> (erlang:get({Target_N74472, '$class'})):put(Target_N74472, allbinary_java:string_concat(["Could Not Load Data from: ", (erlang:get({This, '$class'})):getDataFile(This)]), This, "getData()", E) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end;
            false -> ok
        end,
        try
            case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({This, data}))) of
                true ->
                case (fun(Target_N75019) -> (erlang:get({Target_N75019, '$class'})):contains(Target_N75019, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N75078) -> (erlang:get({Target_N75078, '$class'})):putF(Target_N75078, allbinary_java:string_concat(["Data: ", 'XmlDocumentHelper':toString('DomDocumentHelper':create(erlang:get({This, data})))]), This, "getData()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false ->
                case (fun(Target_N74612) -> (erlang:get({Target_N74612, '$class'})):contains(Target_N74612, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, name})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nEmpty Data For: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, DataFileString),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nPath: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74873) -> (erlang:get({Target_N74873, '$class'})):toFileSystemString(Target_N74873) end)((erlang:get({This, '$class'})):getDataFilePath(This))),
                    case (fun(Target_N74898) -> (erlang:get({Target_N74898, '$class'})):contains(Target_N74898, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N74957) -> (erlang:get({Target_N74957, '$class'})):putF(Target_N74957, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getData()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false -> ok
                end
            end
        catch _:E_N75173 when E_N75173 =/= '$break', E_N75173 =/= '$continue', (not is_tuple(E_N75173) orelse element(1, E_N75173) =/= '$return') ->
            case (fun(Target_N75184) -> (erlang:get({Target_N75184, '$class'})):contains(Target_N75184, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75243) -> (erlang:get({Target_N75243, '$class'})):put(Target_N75243, allbinary_java:string_concat(["Could Not Preview Data: ", erlang:get({This, data})]), This, "getData()", E_N75173) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        erlang:get({This, data}).

% throws Exception
getDataDocument(This) ->
        try
        LocalData = (erlang:get({This, '$class'})):getData(This),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, LocalData) of
            true ->
            case (fun(Target_N75563) -> (erlang:get({Target_N75563, '$class'})):contains(Target_N75563, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75622) -> (erlang:get({Target_N75622, '$class'})):putF(Target_N75622, "No Data So Creating New Document", This, "getDataDocument()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', 'DomDocumentHelper':create()});
            false ->
            Document = 'DomDocumentHelper':create(LocalData),
            throw({'$return', Document})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDataFile(This) ->
        erlang:get({This, dataFileName}).

toHashMap(This) ->
        TransformInfoData = 'TransformInfoData':getInstance(),
        HashMap = (fun(Target_N75826) -> (erlang:get({Target_N75826, '$class'})):createHashMap(Target_N75826) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'NAME'}), erlang:get({This, name})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'OBJECTFILENAME'}), erlang:get({This, objectFileName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'OBJECT'}), erlang:get({This, anyType})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'}), (erlang:get({This, '$class'})):getObjectConfigFile(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'}), 'Encoder':encode((fun(Target_N76177) -> (erlang:get({Target_N76177, '$class'})):getBytes(Target_N76177) end)((fun(Target_N76184) -> (erlang:get({Target_N76184, '$class'})):toString(Target_N76184) end)((erlang:get({This, '$class'})):getObjectConfigInterface(This))))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'TEMPLATEFILENAME'}), erlang:get({This, templateFileName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'TEMPLATE'}), erlang:get({This, template})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'DATAFILENAME'}), erlang:get({This, dataFileName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'DATA'}), 'Encoder':encode((fun(Target_N76416) -> (erlang:get({Target_N76416, '$class'})):getBytes(Target_N76416) end)(erlang:get({This, data})))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N76507) -> (erlang:get({Target_N76507, '$class'})):toString(Target_N76507) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        HashMap.

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, name})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, storeName})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, objectFileName})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, anyType})),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({This, '$class'})):getObjectConfigFile(This)),
        (erlang:get({Vector, '$class'})):add(Vector, 'Encoder':encode((fun(Target_N76911) -> (erlang:get({Target_N76911, '$class'})):getBytes(Target_N76911) end)((fun(Target_N76918) -> (erlang:get({Target_N76918, '$class'})):toString(Target_N76918) end)((erlang:get({This, '$class'})):getObjectConfigInterface(This))))),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, templateFileName})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, template})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, dataFileName})),
        (erlang:get({Vector, '$class'})):add(Vector, 'Encoder':encode((fun(Target_N77086) -> (erlang:get({Target_N77086, '$class'})):getBytes(Target_N77086) end)(erlang:get({This, data})))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N77177) -> (erlang:get({Target_N77177, '$class'})):toString(Target_N77177) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Vector, '$class'})):add(Vector, Time),
        (erlang:get({Vector, '$class'})):add(Vector, Time),
        Vector.

getKey(This) ->
        (erlang:get({This, '$class'})):getName(This).

setChild(This) ->
        erlang:put({This, isChild}, true).

isChild(This) ->
        erlang:get({This, isChild}).

getObjectConfigInterface(This) ->
        erlang:get({This, objectConfigInterface}).

setObjectConfigInterface(This, ObjectConfigInterface) ->
        erlang:put({This, objectConfigInterface}, ObjectConfigInterface).

