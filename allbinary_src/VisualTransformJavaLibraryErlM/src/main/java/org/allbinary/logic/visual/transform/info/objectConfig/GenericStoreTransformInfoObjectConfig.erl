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
% package org.allbinary.logic.visual.transform.info.objectConfig
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.RootTransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoHttp
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.TransformTemplateFactory
% import org.allbinary.logic.visual.transform.template.TransformTemplateInterface
% import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('GenericStoreTransformInfoObjectConfig').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoObjectConfig']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoObjectConfig', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    ok.


new(AbeClientInformation, TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation).

new(AbeClientInformation, TransformInfoInterface, Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface, Document),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface, Document) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface, Document),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        (erlang:get({This, '$class'})):setDocument(This, (erlang:get({This, '$class'})):generate(This, (erlang:get({This, '$class'})):toXmlDoc(This))).

new(AbeClientInformation, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface, Name, Type),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface, Name, Type),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        (erlang:get({This, '$class'})):setDocument(This, (erlang:get({This, '$class'})):generate(This, (erlang:get({This, '$class'})):toXmlDoc(This))).

% throws Exception
generate(This, ObjectConfigDocument) ->
        case (fun(Target_N67035) -> (erlang:get({Target_N67035, '$class'})):contains(Target_N67035, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TransformInfo: "),
            case ((erlang:get({This, '$class'})):getTransformInfoInterface(This) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67238) -> (erlang:get({Target_N67238, '$class'})):getName(Target_N67238) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No Owner!?#@")
            end,
            (fun(Target_N67266) -> (erlang:get({Target_N67266, '$class'})):putF(Target_N67266, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "generate()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoHttpStoreInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        ObjectConfigDocumentString = 'XmlDocumentHelper':toString(ObjectConfigDocument),
        ReplaceHashMap = (erlang:get({This, '$class'})):createReplaceHashMap(This, TransformInfoHttpStoreInterface, ObjectConfigDocumentString),
        (erlang:get({This, '$class'})):generate(This, ObjectConfigDocumentString, ReplaceHashMap).

% throws Exception
createReplaceHashMap(This, TransformInfoHttpStoreInterface, ObjectConfigDocumentString) when (is_list(ObjectConfigDocumentString) orelse ObjectConfigDocumentString =:= undefined) ->
        StoreName = (erlang:get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface),
        HashMap = (erlang:get({This, '$class'})):createHashMap(This, TransformInfoHttpStoreInterface, ObjectConfigDocumentString),
        TransformInfoObjectConfigData = 'TransformInfoObjectConfigData':getInstance(),
        (erlang:get({HashMap, '$class'})):put(HashMap, (erlang:get({TransformInfoObjectConfigData, 'VARKEY'}) + erlang:get({'StoreFrontData':getInstance(), 'NAME'})), StoreName),
        PageName = (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):getPageNameHack(Target_N67870, (fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):getName(Target_N67895) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), StoreName) end)('TransformTemplateCustomizerUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, (erlang:get({TransformInfoObjectConfigData, 'VARKEY'}) + erlang:get({'TransformInfoData':getInstance(), 'PARTIAL'})), PageName),
        HashMap;
createReplaceHashMap(This, Argument1, Argument2) ->
    'TransformInfoObjectConfig':createReplaceHashMap(This, Argument1, Argument2).

% throws Exception
createHashMap(This, TransformInfoHttpStoreInterface, ObjectConfigDocumentString) when (is_list(ObjectConfigDocumentString) orelse ObjectConfigDocumentString =:= undefined) ->
        HashMap = (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):createHashMap(Target_N68135) end)('StdUtil':getInstance()),
        StoreName = (erlang:get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface),
        PropertiesHashMap = (erlang:get({TransformInfoHttpStoreInterface, '$class'})):getPropertiesHashMap(TransformInfoHttpStoreInterface),
        TemplateNameOverride = (fun(Target_N68276) -> (erlang:get({Target_N68276, '$class'})):getNonNull(Target_N68276, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'TransformInfoData':getInstance(), 'PARTIAL'}))) end)('StringUtil':getInstance()),
        case (fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):contains(Target_N68377, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68436) -> (erlang:get({Target_N68436, '$class'})):putF(Target_N68436, allbinary_java:string_concat(["TemplateNameOverride: ", TemplateNameOverride]), This, "generate()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TemplateNameStringBuffer = 'StringMaker':new(),
        (erlang:get({TemplateNameStringBuffer, '$class'})):append(TemplateNameStringBuffer, StoreName),
        (erlang:get({TemplateNameStringBuffer, '$class'})):append(TemplateNameStringBuffer, TemplateNameOverride),
        (erlang:get({TemplateNameStringBuffer, '$class'})):append(TemplateNameStringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({TemplateNameStringBuffer, '$class'})):append(TemplateNameStringBuffer, erlang:get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))),
        TemplateNameKey = (erlang:get({'TransformInfoObjectConfigData':getInstance(), 'VARKEY'}) + erlang:get({'TransformInfoData':getInstance(), 'OWNER'})),
        case (allbinary_java:index_of(ObjectConfigDocumentString, TemplateNameKey) =/= (-1)) of
            true ->
            TemplateInterface = (fun(Target_N68813) -> (erlang:get({Target_N68813, '$class'})):getInstance(Target_N68813, erlang:get({This, abeClientInformation}), (erlang:get({TemplateNameStringBuffer, '$class'})):toString(TemplateNameStringBuffer), (erlang:get({TransformInfoHttpStoreInterface, '$class'})):getPropertiesHashMap(TransformInfoHttpStoreInterface), (erlang:get({TransformInfoHttpStoreInterface, '$class'})):getPageContext(TransformInfoHttpStoreInterface)) end)('TransformTemplateFactory':getInstance()),
            SelectedTemplate = (erlang:get({TemplateInterface, '$class'})):getName(TemplateInterface),
            (erlang:get({HashMap, '$class'})):put(HashMap, TemplateNameKey, SelectedTemplate);
            false -> ok
        end,
        HashMap;
createHashMap(This, Argument1, Argument2) ->
    'TransformInfoObjectConfig':createHashMap(This, Argument1, Argument2).

% throws Exception
generate(This, ObjectConfigDocumentString, HashMap) when (is_list(ObjectConfigDocumentString) orelse ObjectConfigDocumentString =:= undefined) ->
        Replace = 'Replace':new(HashMap),
        NewObjectConfigDocument = 'DomDocumentHelper':create((erlang:get({Replace, '$class'})):all(Replace, ObjectConfigDocumentString)),
        case (fun(Target_N69234) -> (erlang:get({Target_N69234, '$class'})):contains(Target_N69234, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):putF(Target_N69293, allbinary_java:string_concat(["Final ObjectConfig: ", 'XmlDocumentHelper':toString(NewObjectConfigDocument)]), This, "generate()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NewObjectConfigDocument;
generate(This, Argument1, Argument2) ->
    'TransformInfoObjectConfig':generate(This, Argument1, Argument2).

