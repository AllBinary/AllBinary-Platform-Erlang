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
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Attr
% import org.w3c.dom.NamedNodeMap
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoDomNode').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, mappedName, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        case (fun(Target_N66039) -> (get({Target_N66039, '$class'})):contains(Target_N66039, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Constructing TransformInfo From TransformInfoDomNode: ", (get({Node, '$class'})):getNodeName(Node)]), This, "TransformInfoDomNode(Node node)");
            false -> ok
        end,
        TransformInfoData = 'TransformInfoData':getInstance(),
        Attributes = (get({Node, '$class'})):getAttributes(Node),
        AttrNode = (get({Attributes, '$class'})):getNamedItem(Attributes, get({TransformInfoData, 'NAME'})),
        Name = (get({AttrNode, '$class'})):getValue(AttrNode),
        NodeList = (get({Node, '$class'})):getChildNodes(Node),
        case ((get({NodeList, '$class'})):getLength(NodeList) > 1) of
            true ->
            case (fun(Target_N66801) -> (get({Target_N66801, '$class'})):contains(Target_N66801, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                put({local, stringBuffer}, 'StringMaker':new()),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Constructing Complete TransformInfo Node For: "),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Name),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " with "),
                (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), trunc((get({NodeList, '$class'})):getLength(NodeList))),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " children"),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "TransformInfoObjectConfigComponent(Node node)");
                false -> ok
            end,
            ObjectFileNameNode = 'DomSearchHelper':getNode(get({TransformInfoData, 'OBJECTFILENAME'}), NodeList),
            ObjectFileName = 'DomNodeHelper':getTextNodeValue(ObjectFileNameNode),
            ObjectConfigFileNameNode = 'DomSearchHelper':getNode(get({TransformInfoData, 'OBJECTCONFIGFILENAME'}), NodeList),
            ObjectConfigFileName = 'DomNodeHelper':getTextNodeValue(ObjectConfigFileNameNode),
            TemplateFileNameNode = 'DomSearchHelper':getNode(get({TransformInfoData, 'TEMPLATEFILENAME'}), NodeList),
            TemplateFileName = 'DomNodeHelper':getTextNodeValue(TemplateFileNameNode),
            DataFileNameNode = 'DomSearchHelper':getNode(get({TransformInfoData, 'DATAFILENAME'}), NodeList),
            DataFileName = 'DomNodeHelper':getTextNodeValue(DataFileNameNode),
            put({This, transformInfoInterface}, 'TransformInfo':new(Name, ObjectFileName, ObjectConfigFileName, TemplateFileName, DataFileName));
            false ->
            case (fun(Target_N66438) -> (get({Target_N66438, '$class'})):contains(Target_N66438, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                put({local, stringBuffer}, 'StringMaker':new()),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Constructing Partial TransformInfo Node For: "),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Name),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " with "),
                (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), trunc((get({NodeList, '$class'})):getLength(NodeList))),
                (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " children"),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "TransformInfoObjectConfigComponent(Node node)");
                false -> ok
            end,
            put({This, transformInfoInterface}, 'TransformInfo':new(Name))
        end,
        TemplateAttrNode = (get({Attributes, '$class'})):getNamedItem(Attributes, get({TransformInfoData, 'MAPPED'})),
        case (TemplateAttrNode =/= undefined) of
            true ->
            put({This, mappedName}, (get({TemplateAttrNode, '$class'})):getValue(TemplateAttrNode));
            false ->
            put({This, mappedName}, (fun(Target_N67805) -> (get({Target_N67805, '$class'})):getName(Target_N67805) end)((get({This, '$class'})):getTransformInfoInterface(This)))
        end
% unreachable Java constructor overload with the same guards as an earlier clause
.


new(Name, MappedName) when (is_list(Name) orelse Name =:= undefined), (is_list(MappedName) orelse MappedName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name, MappedName),
    This;
new(TransformInfoInterface, MappedName) when (is_list(MappedName) orelse MappedName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, MappedName),
    This.

'$init'(This, Name, MappedName) when (is_list(Name) orelse Name =:= undefined), (is_list(MappedName) orelse MappedName =:= undefined) ->
    init_fields(This),
        put({This, transformInfoInterface}, 'TransformInfo':new(Name)),
        put({This, mappedName}, MappedName);
'$init'(This, TransformInfoInterface, MappedName) when (is_list(MappedName) orelse MappedName =:= undefined) ->
    init_fields(This),
        put({This, transformInfoInterface}, TransformInfoInterface),
        put({This, mappedName}, MappedName).


getTransformInfoInterface(This) ->
        get({This, transformInfoInterface}).

getMappedName(This) ->
        get({This, mappedName}).

getReplaceKey(This) ->
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, "<transform:component name=\""),
        (get({StringBuffer, '$class'})):append(StringBuffer, "body"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "\"/>"),
        Key = (get({StringBuffer, '$class'})):toString(StringBuffer),
        case (fun(Target_N68555) -> (get({Target_N68555, '$class'})):contains(Target_N68555, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Component Key: ", Key]), This, "getReplaceKey()");
            false -> ok
        end,
        Key.

