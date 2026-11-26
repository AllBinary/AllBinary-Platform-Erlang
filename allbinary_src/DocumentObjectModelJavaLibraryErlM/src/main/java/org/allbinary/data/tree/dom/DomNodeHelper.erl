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
% package org.allbinary.data.tree.dom
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('DomNodeHelper').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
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

getFirstChildElement(ParentNode) ->
        erlang:put({local, ?MODULE, 'N65724', node}, (erlang:get({ParentNode, '$class'})):getFirstChild(ParentNode)),
        case ((erlang:get({local, ?MODULE, 'N65724', node}) =/= undefined) andalso ((fun(Target_N65802) -> (erlang:get({Target_N65802, '$class'})):getNodeType(Target_N65802) end)(erlang:get({local, ?MODULE, 'N65724', node})) =/= erlang:get(allbinary_java:static_key('Node', 'ELEMENT_NODE')))) of
            true ->
            NodeList = (erlang:get({ParentNode, '$class'})):getChildNodes(ParentNode),
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65724', node}, (erlang:get({NodeList, '$class'})):item(NodeList, Index)),
                case ((fun(Target_N65943) -> (erlang:get({Target_N65943, '$class'})):getNodeType(Target_N65943) end)(erlang:get({local, ?MODULE, 'N65724', node})) =:= 1) of
                    true ->
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65724', node}).

getTextNodeValue(Node) ->
        try
        NodeTextNode = (erlang:get({Node, '$class'})):getFirstChild(Node),
        case (NodeTextNode =/= undefined) of
            true ->
            throw({'$return', (erlang:get({NodeTextNode, '$class'})):getNodeValue(NodeTextNode)});
            false ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTextNodeValue(NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        Node = 'DomSearchHelper':getNode(NodeName, NodeList),
        'DomNodeHelper':getTextNodeValue(Node).

getTextNodesValue(Node) ->
        StringBuffer = 'StringMaker':new(),
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            NodeTextNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((erlang:get({NodeTextNode, '$class'})):getNodeType(NodeTextNode) =:= erlang:get(allbinary_java:static_key('Node', 'TEXT_NODE'))) of
                true ->
                case (NodeTextNode =/= undefined) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({NodeTextNode, '$class'})):getNodeValue(NodeTextNode));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

