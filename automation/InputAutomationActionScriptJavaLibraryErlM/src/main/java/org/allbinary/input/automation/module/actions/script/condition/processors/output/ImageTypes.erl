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
% package org.allbinary.input.automation.module.actions.script.condition.processors.output
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.media.image.InputImageType
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('ImageTypes').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, vector}, 'BasicArrayListD':new()),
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

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N66078) -> (erlang:get({Target_N66078, '$class'})):compareTo(Target_N66078, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'TYPE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                true ->
                NextImageTypeString = 'DomNodeHelper':getTextNodeValue(ChildNode),
                (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):add(Target_N66218, 'InputImageType':getInstance(NextImageTypeString)) end)((erlang:get({This, '$class'})):getVector(This));
                false ->
                erlang:error({'Exception', "ImageTypes Unknown Node"})
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

valueOf(AnyType) when (is_tuple(AnyType) orelse AnyType =:= undefined) ->
        ImageTypes = 'ImageTypes':new(),
        lists:foreach(fun(Index) ->
            ImageType = 'InputImageType':getInstance(array:get(Index, AnyType)),
            (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):add(Target_N66526, ImageType) end)((erlang:get({ImageTypes, '$class'})):getVector(ImageTypes))
        end, lists:seq(0, array:size(AnyType) - 1)),
        ImageTypes.

getVector(This) ->
        erlang:get({This, vector}).

% throws Exception
toXmlNode(This, Document) ->
        NewNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'TYPES'))),
        Size = (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):size(Target_N66843) end)(erlang:get({This, vector})),
        lists:foreach(fun(Index) ->
            ImageType = (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):get(Target_N66896, Index) end)(erlang:get({This, vector})),
            (erlang:get({NewNode, '$class'})):appendChild(NewNode, 'ModDomHelper':createTextNode(Document, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'TYPE')), (erlang:get({ImageType, '$class'})):getName(ImageType)))
        end, lists:seq(0, Size - 1)),
        NewNode.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ImageTypes: "),
        Size = (fun(Target_N67263) -> (erlang:get({Target_N67263, '$class'})):size(Target_N67263) end)(erlang:get({This, vector})),
        lists:foreach(fun(Index) ->
            ImageType = (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):get(Target_N67316, Index) end)(erlang:get({This, vector})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({ImageType, '$class'})):getName(ImageType)),
            case (Index < (Size - 1)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

