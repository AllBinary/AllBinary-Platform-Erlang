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
% package views.compound.objectConfig
% import java.io.ByteArrayInputStream
% import java.io.InputStream
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.document.DocumentToNode
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.info.RootTransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoDomNode
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CompoundContextTransformInfoObjectConfig').
-allbinary_package('views.compound.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GenericStoreTransformInfoObjectConfig']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GenericStoreTransformInfoObjectConfig', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(AbeClientInformation, TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface) ->
        'GenericStoreTransformInfoObjectConfig':'$init'(This, AbeClientInformation, TransformInfoInterface),
        init_fields(This).

new(AbeClientInformation, TransformInfoInterface, Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface, Document),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface, Document) ->
        'GenericStoreTransformInfoObjectConfig':'$init'(This, AbeClientInformation, TransformInfoInterface, Document),
        init_fields(This),
        (erlang:get({This, '$class'})):setDocument(This, (erlang:get({This, '$class'})):generate(This, (erlang:get({This, '$class'})):toXmlDoc(This))).

new(AbeClientInformation, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface, Name, Type),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
        'GenericStoreTransformInfoObjectConfig':'$init'(This, AbeClientInformation, TransformInfoInterface, Name, Type),
        init_fields(This),
        (erlang:get({This, '$class'})):setDocument(This, (erlang:get({This, '$class'})):generate(This, (erlang:get({This, '$class'})):toXmlDoc(This))).

% throws Exception
get(This) ->
        StoreName = (fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):getStoreName(Target_N66882) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
        HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        TemplateNameOverride = (fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):getNonNull(Target_N66982, (fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):get(Target_N67010, erlang:get({'TransformInfoData':getInstance(), 'PARTIAL'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))) end)('StringUtil':getInstance()),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, StoreName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TemplateNameOverride),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))),
        RootComponentInterface = (fun(Target_N67286) -> (erlang:get({Target_N67286, '$class'})):getInstance(Target_N67286, erlang:get({This, abeClientInformation}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('TransformFactory':getInstance()),
        ViewVector = (erlang:get({This, '$class'})):getTransformDomNodes(This),
        case (fun(Target_N67409) -> (erlang:get({Target_N67409, '$class'})):contains(Target_N67409, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67468) -> (erlang:get({Target_N67468, '$class'})):putF(Target_N67468, allbinary_java:string_concat(["Root View Called with: ", (erlang:get({ViewVector, '$class'})):size(ViewVector)]), This, "get(transformInfoInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66863', rootView}, (erlang:get({RootComponentInterface, '$class'})):view(RootComponentInterface)),
        StartXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[",
        EndXMLHeader = "]]></xsl:text>",
        Size = (erlang:get({ViewVector, '$class'})):size(ViewVector),
        lists:foreach(fun(Index) ->
            ObjectConfigTransformInfoDomNode = (erlang:get({ViewVector, '$class'})):get(ViewVector, Index),
            TemplateKey = (erlang:get({ObjectConfigTransformInfoDomNode, '$class'})):getReplaceKey(ObjectConfigTransformInfoDomNode),
            ComponentInterface = (fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):getInstance(Target_N67823, erlang:get({This, abeClientInformation}), (fun(Target_N67856) -> (erlang:get({Target_N67856, '$class'})):getName(Target_N67856) end)((erlang:get({ObjectConfigTransformInfoDomNode, '$class'})):getTransformInfoInterface(ObjectConfigTransformInfoDomNode)), (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('TransformFactory':getInstance()),
            erlang:put({local, ?MODULE, 'N66863', replacementViewString}, (erlang:get({ComponentInterface, '$class'})):view(ComponentInterface)),
            erlang:put({local, ?MODULE, 'N66863', replacementViewString}, 'DocumentToNode':convertDocumentToNodeString(erlang:get({local, ?MODULE, 'N66863', replacementViewString}))),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, StartXMLHeader),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N66863', replacementViewString})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, EndXMLHeader),
            TemplateValue = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N68178) -> (erlang:get({Target_N68178, '$class'})):contains(Target_N68178, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Replacing: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TemplateKey),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TemplateValue),
                (fun(Target_N68396) -> (erlang:get({Target_N68396, '$class'})):putF(Target_N68396, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "get()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Replace = 'Replace':new(TemplateKey, TemplateValue),
            erlang:put({local, ?MODULE, 'N66863', rootView}, (erlang:get({Replace, '$class'})):all(Replace, erlang:get({local, ?MODULE, 'N66863', rootView})))
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):contains(Target_N68616, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68675) -> (erlang:get({Target_N68675, '$class'})):putF(Target_N68675, allbinary_java:string_concat(["End: Result of a compound view: ", erlang:get({local, ?MODULE, 'N66863', rootView})]), This, "get()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66863', rootView}).

% throws Exception
createInputStream(This) ->
        CompleteTemplateViewBytes = (fun(Target_N68793) -> (erlang:get({Target_N68793, '$class'})):getBytes(Target_N68793) end)((erlang:get({This, '$class'})):get(This)),
        Bais = 'ByteArrayInputStream':new(CompleteTemplateViewBytes),
        case (fun(Target_N68882) -> (erlang:get({Target_N68882, '$class'})):contains(Target_N68882, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68941) -> (erlang:get({Target_N68941, '$class'})):putF(Target_N68941, allbinary_java:string_concat(["Template: ", (fun(Target_N68969) -> (erlang:get({Target_N68969, '$class'})):toString(Target_N68969) end)(allbinary_java:to_string(CompleteTemplateViewBytes))]), This, "createInputStream()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Bais.

