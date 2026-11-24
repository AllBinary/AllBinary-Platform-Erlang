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
% package views.business.context.modules.storefront.customizer.template.objectConfig
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData
% import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('NoTemplateTransformInfoObjectConfig').
-allbinary_package('views.business.context.modules.storefront.customizer.template.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoObjectConfig']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoObjectConfig', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface),
        init_fields(This).

new(TransformInfoInterface, Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Document),
    This.

'$init'(This, TransformInfoInterface, Document) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface, Document),
        init_fields(This),
        (get({This, '$class'})):setDocument(This, (get({This, '$class'})):generate(This, (get({This, '$class'})):toXmlDoc(This))).

new(TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Name, Type),
    This.

'$init'(This, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
        'TransformInfoObjectConfig':'$init'(This, TransformInfoInterface, Name, Type),
        init_fields(This),
        (get({This, '$class'})):setDocument(This, (get({This, '$class'})):generate(This, (get({This, '$class'})):toXmlDoc(This))).

% throws Exception
generate(This, ObjectConfigDocument) ->
        DocString = 'XmlDocumentHelper':toString(ObjectConfigDocument),
        case (fun(Target_N66667) -> (get({Target_N66667, '$class'})):contains(Target_N66667, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Initial ObjectConfig: ", DocString]), This, "generate()");
            false -> ok
        end,
        StoreName = (fun(Target_N66787) -> (get({Target_N66787, '$class'})):getStoreName(Target_N66787) end)((get({This, '$class'})):getTransformInfoInterface(This)),
        ViewName = (fun(Target_N66833) -> (get({Target_N66833, '$class'})):getName(Target_N66833) end)((get({This, '$class'})):getTransformInfoInterface(This)),
        HashMap = (fun(Target_N66879) -> (get({Target_N66879, '$class'})):createHashMap(Target_N66879) end)('StdUtil':getInstance()),
        VARKEY = get({'TransformInfoObjectConfigData':getInstance(), 'VARKEY'}),
        (get({HashMap, '$class'})):put(HashMap, allbinary_java:string_concat([VARKEY, get({'StoreFrontData':getInstance(), 'NAME'})]), StoreName),
        (get({HashMap, '$class'})):put(HashMap, allbinary_java:string_concat([VARKEY, get({'TransformInfoData':getInstance(), 'OWNER'})]), ViewName),
        PageName = (fun(Target_N67124) -> (get({Target_N67124, '$class'})):getPageNameHack(Target_N67124, (fun(Target_N67149) -> (get({Target_N67149, '$class'})):getName(Target_N67149) end)((get({This, '$class'})):getTransformInfoInterface(This)), (fun(Target_N67168) -> (get({Target_N67168, '$class'})):getStoreName(Target_N67168) end)((get({This, '$class'})):getTransformInfoInterface(This))) end)('TransformTemplateCustomizerUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, allbinary_java:string_concat([VARKEY, get({'TransformInfoData':getInstance(), 'PARTIAL'})]), PageName),
        Replace = 'Replace':new(HashMap),
        NewObjectConfigDocument = 'DomDocumentHelper':create((get({Replace, '$class'})):all(Replace, DocString)),
        case (fun(Target_N67403) -> (get({Target_N67403, '$class'})):contains(Target_N67403, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Final ObjectConfig: ", 'XmlDocumentHelper':toString(NewObjectConfigDocument)]), This, "generate()");
            false -> ok
        end,
        NewObjectConfigDocument.

