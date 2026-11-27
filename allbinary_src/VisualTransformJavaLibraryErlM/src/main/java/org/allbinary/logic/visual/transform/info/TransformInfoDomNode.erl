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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, mappedName, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'TransformInfoInterface')), '$ctor_N67917'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66028} -> apply(?MODULE, AllBinaryCtor_N66028, [This, Node]);
        false ->
    init_fields(This),
        case (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):contains(Target_N66039, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):putF(Target_N66098, allbinary_java:string_concat(["Constructing TransformInfo From TransformInfoDomNode: ", (erlang:get({Node, '$class'})):getNodeName(Node)]), This, "TransformInfoDomNode(Node node)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoData = 'TransformInfoData':getInstance(),
        Attributes = (erlang:get({Node, '$class'})):getAttributes(Node),
        AttrNode = (erlang:get({Attributes, '$class'})):getNamedItem(Attributes, erlang:get({TransformInfoData, 'NAME'})),
        Name = (erlang:get({AttrNode, '$class'})):getValue(AttrNode),
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        case ((erlang:get({NodeList, '$class'})):getLength(NodeList) > 1) of
            true ->
            case (fun(Target_N66801) -> (erlang:get({Target_N66801, '$class'})):contains(Target_N66801, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66028', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):append(Target_N66899, "Constructing Complete TransformInfo Node For: ") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):append(Target_N66926, Name) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):append(Target_N66957, " with ") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):appendint(Target_N66984, trunc((erlang:get({NodeList, '$class'})):getLength(NodeList))) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N67023) -> (erlang:get({Target_N67023, '$class'})):append(Target_N67023, " children") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N67050) -> (erlang:get({Target_N67050, '$class'})):putF(Target_N67050, (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):toString(Target_N67070) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})), This, "TransformInfoObjectConfigComponent(Node node)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            ObjectFileNameNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'OBJECTFILENAME'}), NodeList),
            ObjectFileName = 'DomNodeHelper':getTextNodeValue(ObjectFileNameNode),
            ObjectConfigFileNameNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'}), NodeList),
            ObjectConfigFileName = 'DomNodeHelper':getTextNodeValue(ObjectConfigFileNameNode),
            TemplateFileNameNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'TEMPLATEFILENAME'}), NodeList),
            TemplateFileName = 'DomNodeHelper':getTextNodeValue(TemplateFileNameNode),
            DataFileNameNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'DATAFILENAME'}), NodeList),
            DataFileName = 'DomNodeHelper':getTextNodeValue(DataFileNameNode),
            erlang:put({This, transformInfoInterface}, 'TransformInfo':new(Name, ObjectFileName, ObjectConfigFileName, TemplateFileName, DataFileName));
            false ->
            case (fun(Target_N66438) -> (erlang:get({Target_N66438, '$class'})):contains(Target_N66438, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66028', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N66536) -> (erlang:get({Target_N66536, '$class'})):append(Target_N66536, "Constructing Partial TransformInfo Node For: ") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66563) -> (erlang:get({Target_N66563, '$class'})):append(Target_N66563, Name) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):append(Target_N66594, " with ") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):appendint(Target_N66621, trunc((erlang:get({NodeList, '$class'})):getLength(NodeList))) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):append(Target_N66660, " children") end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})),
                (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):putF(Target_N66687, (fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):toString(Target_N66707) end)(erlang:get({local, ?MODULE, 'N66028', stringBuffer})), This, "TransformInfoObjectConfigComponent(Node node)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({This, transformInfoInterface}, 'TransformInfo':new(Name))
        end,
        TemplateAttrNode = (erlang:get({Attributes, '$class'})):getNamedItem(Attributes, erlang:get({TransformInfoData, 'MAPPED'})),
        case (TemplateAttrNode =/= undefined) of
            true ->
            erlang:put({This, mappedName}, (erlang:get({TemplateAttrNode, '$class'})):getValue(TemplateAttrNode));
            false ->
            erlang:put({This, mappedName}, (fun(Target_N67805) -> (erlang:get({Target_N67805, '$class'})):getName(Target_N67805) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))
        end
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67917'(This, TransformInfoInterface) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, mappedName}, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)).


new(Name, MappedName) when (is_list(Name) orelse Name =:= undefined), (is_list(MappedName) orelse MappedName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, MappedName),
    This;
new(TransformInfoInterface, MappedName) when (is_list(MappedName) orelse MappedName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, MappedName),
    This.

'$init'(This, Name, MappedName) when (is_list(Name) orelse Name =:= undefined), (is_list(MappedName) orelse MappedName =:= undefined) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, 'TransformInfo':new(Name)),
        erlang:put({This, mappedName}, MappedName);
'$init'(This, TransformInfoInterface, MappedName) when (is_list(MappedName) orelse MappedName =:= undefined) ->
    init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, mappedName}, MappedName).


getTransformInfoInterface(This) ->
        erlang:get({This, transformInfoInterface}).

getMappedName(This) ->
        erlang:get({This, mappedName}).

getReplaceKey(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<transform:component name=\""),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "body"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\"/>"),
        Key = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        case (fun(Target_N68555) -> (erlang:get({Target_N68555, '$class'})):contains(Target_N68555, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68614) -> (erlang:get({Target_N68614, '$class'})):putF(Target_N68614, allbinary_java:string_concat(["Component Key: ", Key]), This, "getReplaceKey()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Key.

