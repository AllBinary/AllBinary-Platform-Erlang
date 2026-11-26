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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.io.OutputTypeData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoDomNode
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfosData
% import org.allbinary.logic.visual.transform.template.XslData
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Attr
% import org.w3c.dom.Document
% import org.w3c.dom.NamedNodeMap
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoObjectConfig').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoObjectConfigInterface
-allbinary_implements(['TransformInfoObjectConfigInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, ownerTransformInfoInterface, undefined),
    allbinary_java:init_field(This, document, undefined),
    allbinary_java:init_field(This, outputTypeName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        erlang:put({This, ownerTransformInfoInterface}, TransformInfoInterface),
        (erlang:get({This, '$class'})):createDocument(This),
        case (fun(Target_N66626) -> (erlang:get({Target_N66626, '$class'})):contains(Target_N66626, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TransformInfo: "),
            case (erlang:get({This, ownerTransformInfoInterface}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):getName(Target_N66829) end)(erlang:get({This, ownerTransformInfoInterface})));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No Owner!?#@")
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nConstructed with document: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):toString(This)),
            (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):putF(Target_N66918, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "Constructor(TransformInfoInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(TransformInfoInterface, Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Document),
    This.

'$init'(This, TransformInfoInterface, Document) ->
    init_fields(This),
        erlang:put({This, ownerTransformInfoInterface}, TransformInfoInterface),
        erlang:put({This, document}, Document),
        Node = 'DomSearchHelper':getNodeNoThrow(erlang:get({'OutputTypeData':getInstance(), 'NAME'}), (fun(Target_N67132) -> (erlang:get({Target_N67132, '$class'})):getChildNodes(Target_N67132) end)((erlang:get({This, '$class'})):getRootNode(This))),
        case (Node =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):setOutputTypeName(This, 'DomNodeHelper':getTextNodeValue(Node));
            false -> ok
        end,
        case (fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):contains(Target_N67244, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TransformInfo: "),
            case (erlang:get({This, ownerTransformInfoInterface}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67447) -> (erlang:get({Target_N67447, '$class'})):getName(Target_N67447) end)(erlang:get({This, ownerTransformInfoInterface})));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No Owner!?#@")
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nConstructed with document: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):toString(This)),
            (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):putF(Target_N67536, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "Constructor(TransformInfoInterface, Document)") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

new(TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Name, Type),
    This.

'$init'(This, TransformInfoInterface, Name, Type) when (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        erlang:put({This, ownerTransformInfoInterface}, TransformInfoInterface),
        (erlang:get({This, '$class'})):createDocument(This),
        ConfigNameAttr = (fun(Target_N67709) -> (erlang:get({Target_N67709, '$class'})):createAttribute(Target_N67709, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document})),
        (erlang:get({ConfigNameAttr, '$class'})):setValue(ConfigNameAttr, Name),
        ObjectConfigNode = (fun(Target_N67813) -> (erlang:get({Target_N67813, '$class'})):item(Target_N67813, 0) end)((fun(Target_N67820) -> (erlang:get({Target_N67820, '$class'})):getElementsByTagName(Target_N67820, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))),
        (erlang:get({ObjectConfigNode, '$class'})):appendChild(ObjectConfigNode, ConfigNameAttr),
        case (fun(Target_N67924) -> (erlang:get({Target_N67924, '$class'})):contains(Target_N67924, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TransformInfo: "),
            case (erlang:get({This, ownerTransformInfoInterface}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68127) -> (erlang:get({Target_N68127, '$class'})):getName(Target_N68127) end)(erlang:get({This, ownerTransformInfoInterface})));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No Owner!?#@")
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nConstructed with document: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):toString(This)),
            (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):putF(Target_N68216, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "Constructor(TransformInfoInterface, name, type)") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

createDocument(This) ->
        erlang:put({This, document}, 'DomDocumentHelper':create()),
        ObjectConfigNode = (fun(Target_N68399) -> (erlang:get({Target_N68399, '$class'})):createElement(Target_N68399, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document})),
        (fun(Target_N68464) -> (erlang:get({Target_N68464, '$class'})):appendChild(Target_N68464, ObjectConfigNode) end)(erlang:get({This, document})).

getTransformInfoInterface(This) ->
        erlang:get({This, ownerTransformInfoInterface}).

% throws Exception
toXmlDoc(This) ->
        erlang:get({This, document}).

setDocument(This, Document) ->
        erlang:put({This, document}, Document).

containsView(This, TransformInfoInterface) ->
        try
        ObjectConfigNode = (fun(Target_N68705) -> (erlang:get({Target_N68705, '$class'})):item(Target_N68705, 0) end)((fun(Target_N68712) -> (erlang:get({Target_N68712, '$class'})):getElementsByTagName(Target_N68712, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))),
        ViewNodeList = (erlang:get({ObjectConfigNode, '$class'})):getChildNodes(ObjectConfigNode),
        NumberOfViews = (erlang:get({ViewNodeList, '$class'})):getLength(ViewNodeList),
        lists:foreach(fun(Index) ->
            ViewNode = (erlang:get({ViewNodeList, '$class'})):item(ViewNodeList, Index),
            ViewAttributes = (erlang:get({ViewNode, '$class'})):getAttributes(ViewNode),
            AttrNode = (erlang:get({ViewAttributes, '$class'})):getNamedItem(ViewAttributes, erlang:get({'TransformInfoData':getInstance(), 'NAME'})),
            case ((fun(Target_N69058) -> (erlang:get({Target_N69058, '$class'})):compareTo(Target_N69058, (erlang:get({AttrNode, '$class'})):getValue(AttrNode)) end)((erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, NumberOfViews - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTemplateAttributes(This) ->
        ComponentNode = (fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):item(Target_N69257, 0) end)((fun(Target_N69264) -> (erlang:get({Target_N69264, '$class'})):getElementsByTagName(Target_N69264, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))),
        (erlang:get({ComponentNode, '$class'})):getAttributes(ComponentNode).

% throws Exception
getName(This) ->
        AttrNode = (fun(Target_N69409) -> (erlang:get({Target_N69409, '$class'})):getNamedItem(Target_N69409, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)((erlang:get({This, '$class'})):getTemplateAttributes(This)),
        (erlang:get({AttrNode, '$class'})):getValue(AttrNode).

% throws Exception
setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        AttrNode = (fun(Target_N69555) -> (erlang:get({Target_N69555, '$class'})):getNamedItem(Target_N69555, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)((erlang:get({This, '$class'})):getTemplateAttributes(This)),
        (erlang:get({AttrNode, '$class'})):setValue(AttrNode, Name).

% throws Exception
getNodeVector(This, NodeName) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        try
        ComponentsNodeList = (fun(Target_N69724) -> (erlang:get({Target_N69724, '$class'})):getElementsByTagName(Target_N69724, NodeName) end)(erlang:get({This, document})),
        case ((ComponentsNodeList =/= undefined) andalso ((erlang:get({ComponentsNodeList, '$class'})):getLength(ComponentsNodeList) > 0)) of
            true ->
            ViewNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'TransformInfoData':getInstance(), 'NAME'}), (fun(Target_N69876) -> (erlang:get({Target_N69876, '$class'})):getChildNodes(Target_N69876) end)((erlang:get({ComponentsNodeList, '$class'})):item(ComponentsNodeList, 0))),
            NumberOfViews = (erlang:get({ViewNodeVector, '$class'})):size(ViewNodeVector),
            case (fun(Target_N69967) -> (erlang:get({Target_N69967, '$class'})):contains(Target_N69967, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Number Of "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NodeName),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Nodes: "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, NumberOfViews),
                (fun(Target_N70181) -> (erlang:get({Target_N70181, '$class'})):putF(Target_N70181, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getNodeVector(nodename)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', ViewNodeVector});
            false -> ok
        end,
        'BasicArrayListD':new()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformDomNodes(This, NodeName) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        ViewVector = 'BasicArrayListD':new(),
        ViewNodeVector = (erlang:get({This, '$class'})):getNodeVector(This, NodeName),
        Size = (erlang:get({ViewNodeVector, '$class'})):size(ViewNodeVector),
        lists:foreach(fun(Index) ->
            ViewNode = (erlang:get({ViewNodeVector, '$class'})):get(ViewNodeVector, Index),
            (erlang:get({ViewVector, '$class'})):add(ViewVector, 'TransformInfoDomNode':new(ViewNode))
        end, lists:seq(0, Size - 1)),
        ViewVector.

% throws Exception
getTransforms(This, NodeName) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        ViewVector = 'BasicArrayListD':new(),
        ViewNodeVector = (erlang:get({This, '$class'})):getNodeVector(This, NodeName),
        Size = (erlang:get({ViewNodeVector, '$class'})):size(ViewNodeVector),
        lists:foreach(fun(Index) ->
            ViewNode = (erlang:get({ViewNodeVector, '$class'})):get(ViewNodeVector, Index),
            (erlang:get({ViewVector, '$class'})):add(ViewVector, (fun(Target_N70947) -> (erlang:get({Target_N70947, '$class'})):getTransformInfoInterface(Target_N70947) end)('TransformInfoDomNode':new(ViewNode)))
        end, lists:seq(0, Size - 1)),
        ViewVector.

% throws Exception
getTransformsGroup(This, Group) when (is_list(Group) orelse Group =:= undefined) ->
        case (fun(Target_N71123) -> (erlang:get({Target_N71123, '$class'})):contains(Target_N71123, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N71182) -> (erlang:get({Target_N71182, '$class'})):putF(Target_N71182, allbinary_java:string_concat(["Started: ", Group]), This, "getTransformsGroup()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        ViewVector = 'BasicArrayListD':new(),
        GROUP = erlang:get({'TransformInfosData':getInstance(), 'GROUP'}),
        ComponentsNodeList = (fun(Target_N71340) -> (erlang:get({Target_N71340, '$class'})):getElementsByTagName(Target_N71340, GROUP) end)(erlang:get({This, document})),
        case ((ComponentsNodeList =/= undefined) andalso ((erlang:get({ComponentsNodeList, '$class'})):getLength(ComponentsNodeList) > 0)) of
            true ->
            erlang:put({local, ?MODULE, 'N71112', componentsNode}, (erlang:get({ComponentsNodeList, '$class'})):item(ComponentsNodeList, 0)),
            Length = (erlang:get({ComponentsNodeList, '$class'})):getLength(ComponentsNodeList),
            try lists:foreach(fun(Index) ->
                Node = (erlang:get({ComponentsNodeList, '$class'})):item(ComponentsNodeList, Index),
                Attributes = (erlang:get({Node, '$class'})):getAttributes(Node),
                AttrNode = (erlang:get({Attributes, '$class'})):getNamedItem(Attributes, GROUP),
                Value = (erlang:get({AttrNode, '$class'})):getValue(AttrNode),
                case ((erlang:get({Value, '$class'})):compareTo(Value, Group) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N71112', componentsNode}, Node),
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(0, Length - 1)) catch throw:'$break' -> ok end,
            ViewNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'TransformInfoData':getInstance(), 'NAME'}), (fun(Target_N72113) -> (erlang:get({Target_N72113, '$class'})):getChildNodes(Target_N72113) end)(erlang:get({local, ?MODULE, 'N71112', componentsNode}))),
            NumberOfViews = (erlang:get({ViewNodeVector, '$class'})):size(ViewNodeVector),
            case (fun(Target_N72189) -> (erlang:get({Target_N72189, '$class'})):contains(Target_N72189, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72248) -> (erlang:get({Target_N72248, '$class'})):putF(Target_N72248, allbinary_java:string_concat(["Number Of Nodes: ", NumberOfViews]), This, "getTransformsGroup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Size = (erlang:get({ViewNodeVector, '$class'})):size(ViewNodeVector),
            lists:foreach(fun(Index) ->
                ViewNode = (erlang:get({ViewNodeVector, '$class'})):get(ViewNodeVector, Index),
                (erlang:get({ViewVector, '$class'})):add(ViewVector, 'TransformInfoDomNode':new(ViewNode))
            end, lists:seq(0, Size - 1));
            false ->
            case (fun(Target_N71443) -> (erlang:get({Target_N71443, '$class'})):contains(Target_N71443, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                case (ComponentsNodeList =:= undefined) of
                    true ->
                    (fun(Target_N71570) -> (erlang:get({Target_N71570, '$class'})):putF(Target_N71570, "Number Of Nodes: NULL", This, "getTransformsGroup()") end)(erlang:get({This, logUtil}));
                    false ->
                    (fun(Target_N71526) -> (erlang:get({Target_N71526, '$class'})):putF(Target_N71526, "Number Of Nodes: 0", This, "getTransformsGroup()") end)(erlang:get({This, logUtil}))
                end;
                false -> ok
            end
        end,
        ViewVector.

% throws Exception
getTransformDomNodes(This) ->
        (erlang:get({This, '$class'})):getTransformDomNodes(This, erlang:get({'TransformInfosData':getInstance(), 'GROUP'})).

% throws Exception
getTransforms(This) ->
        (erlang:get({This, '$class'})):getTransforms(This, erlang:get({'TransformInfosData':getInstance(), 'NAME'})).

% throws Exception
getGroupTransforms(This) ->
        (erlang:get({This, '$class'})):getTransforms(This, erlang:get({'TransformInfosData':getInstance(), 'GROUP'})).

% throws Exception
getParentTransforms(This) ->
        (erlang:get({This, '$class'})):getTransforms(This, erlang:get({'TransformInfoData':getInstance(), 'PARENT'})).

getRootNode(This) ->
        (fun(Target_N72941) -> (erlang:get({Target_N72941, '$class'})):item(Target_N72941, 0) end)((fun(Target_N72948) -> (erlang:get({Target_N72948, '$class'})):getElementsByTagName(Target_N72948, erlang:get({'TransformInfoObjectConfigData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))).

setOutputTypeName(This, OutputTypeName) when (is_list(OutputTypeName) orelse OutputTypeName =:= undefined) ->
        erlang:put({This, outputTypeName}, OutputTypeName).

% throws Exception
getOutputTypeName(This) ->
        erlang:get({This, outputTypeName}).

% throws Exception
getInputOutputTypeName(This) ->
        Node = 'DomSearchHelper':getNode(erlang:get({'InputOutputTypeData':getInstance(), 'NAME'}), (fun(Target_N73214) -> (erlang:get({Target_N73214, '$class'})):getChildNodes(Target_N73214) end)((erlang:get({This, '$class'})):getRootNode(This))),
        'DomNodeHelper':getTextNodeValue(Node).

% throws Exception
getInputOutputTypeFile(This) ->
        Node = 'DomSearchHelper':getNode(erlang:get({'InputOutputTypeData':getInstance(), 'FILE'}), (fun(Target_N73375) -> (erlang:get({Target_N73375, '$class'})):getChildNodes(Target_N73375) end)((erlang:get({This, '$class'})):getRootNode(This))),
        'DomNodeHelper':getTextNodeValue(Node).

% throws Exception
getImportUriPath(This) ->
        Node = 'DomSearchHelper':getNode(erlang:get({'XslData':getInstance(), 'ROOT_IMPORT_URI'}), (fun(Target_N73536) -> (erlang:get({Target_N73536, '$class'})):getChildNodes(Target_N73536) end)((erlang:get({This, '$class'})):getRootNode(This))),
        'DomNodeHelper':getTextNodeValue(Node).

toString(This) ->
        try
        try
            case (erlang:get({This, document}) =/= undefined) of
                true ->
                throw({'$return', 'XmlDocumentHelper':toString(erlang:get({This, document}))});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73746) -> (erlang:get({Target_N73746, '$class'})):contains(Target_N73746, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73805) -> (erlang:get({Target_N73805, '$class'})):putF(Target_N73805, "DOM Document error", This, erlang:get({erlang:get({This, commonStrings}), 'TOSTRING'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

