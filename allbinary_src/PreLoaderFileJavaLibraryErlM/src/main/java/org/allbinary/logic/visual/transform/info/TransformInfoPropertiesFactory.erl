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
% import org.allbinary.string.CommonLabels
% import org.w3c.dom.Attr
% import org.w3c.dom.NamedNodeMap
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoPropertiesFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoPropertiesFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoPropertiesFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, Node) ->
        TransformInfoChildNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        TransformInfoData = 'TransformInfoData':getInstance(),
        Attributes = (erlang:get({Node, '$class'})):getAttributes(Node),
        AttrNode = (erlang:get({Attributes, '$class'})):getNamedItem(Attributes, erlang:get({TransformInfoData, 'NAME'})),
        Name = (erlang:get({AttrNode, '$class'})):getValue(AttrNode),
        case (fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):contains(Target_N66377, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):putF(Target_N66436, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'NEXT'}), " View Name: "]), Name]), This, "toTransformInfoPropertiesHashMap()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        LabelNode = 'DomSearchHelper':getNodeNoThrow(erlang:get({TransformInfoData, 'LABEL'}), TransformInfoChildNodeList),
        erlang:put({local, ?MODULE, 'N66085', label}, 'DomNodeHelper':getTextNodesValue(LabelNode)),
        case (erlang:get({local, ?MODULE, 'N66085', label}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66085', label}, Name);
            false -> ok
        end,
        DescriptionNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'DESCRIPTION'}), TransformInfoChildNodeList),
        Description = 'DomNodeHelper':getTextNodesValue(DescriptionNode),
        ObjectFileNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'OBJECTFILENAME'}), TransformInfoChildNodeList),
        ObjectFileName = 'DomNodeHelper':getTextNodeValue(ObjectFileNode),
        ObjectConfigFileNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'}), TransformInfoChildNodeList),
        ObjectConfigFileName = 'DomNodeHelper':getTextNodeValue(ObjectConfigFileNode),
        TemplateFileNode = 'DomSearchHelper':getNode(erlang:get({TransformInfoData, 'TEMPLATEFILENAME'}), TransformInfoChildNodeList),
        TemplateFileName = 'DomNodeHelper':getTextNodeValue(TemplateFileNode),
        TransformInfoProperties = 'TransformInfoProperties':new(Name, erlang:get({local, ?MODULE, 'N66085', label}), Description, ObjectFileName, ObjectConfigFileName, TemplateFileName),
        TransformInfoProperties.

