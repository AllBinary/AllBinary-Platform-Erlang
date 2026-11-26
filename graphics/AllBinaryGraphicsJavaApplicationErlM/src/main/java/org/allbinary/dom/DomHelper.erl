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
% package org.allbinary.dom
% import java.io.ByteArrayOutputStream
% import java.io.File
% import javax.xml.parsers.DocumentBuilder
% import javax.xml.parsers.DocumentBuilderFactory
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.dom.DOMSource
% import javax.xml.transform.stream.StreamResult
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('DomHelper').
-allbinary_package('org.allbinary.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DomHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DomHelper', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

createDocument(This) ->
        try
        try
            Factory = 'DocumentBuilderFactory':newInstance(),
            Builder = (erlang:get({Factory, '$class'})):newDocumentBuilder(Factory),
            Document = (erlang:get({Builder, '$class'})):newDocument(Builder),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createDocument(This, XmlFile) ->
        try
        try
            Factory = 'DocumentBuilderFactory':newInstance(),
            Builder = (erlang:get({Factory, '$class'})):newDocumentBuilder(Factory),
            Document = (erlang:get({Builder, '$class'})):parse(Builder, XmlFile),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toString(This, Document) ->
        try
        try
            DomSource = 'DOMSource':new(Document),
            ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
            StreamResult = 'StreamResult':new(ByteArrayOutputStream),
            CopyTransformerFactory = 'TransformerFactory':newInstance(),
            CopyTransformer = (erlang:get({CopyTransformerFactory, '$class'})):newTransformer(CopyTransformerFactory),
            (erlang:get({CopyTransformer, '$class'})):transform(CopyTransformer, DomSource, StreamResult),
            throw({'$return', (erlang:get({ByteArrayOutputStream, '$class'})):toString(ByteArrayOutputStream)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
save(This, File, Document) ->
        try
            CopyTransformerFactory = 'TransformerFactory':newInstance(),
            CopyTransformer = (erlang:get({CopyTransformerFactory, '$class'})):newTransformer(CopyTransformerFactory),
            DomSource = 'DOMSource':new(Document),
            (erlang:get({File, '$class'})):createNewFile(File),
            StreamResult = 'StreamResult':new(File),
            (erlang:get({CopyTransformer, '$class'})):transform(CopyTransformer, DomSource, StreamResult)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

% throws Exception
getChildNodeList(This, NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        try
        NumberOfNodes = (erlang:get({NodeList, '$class'})):getLength(NodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N67488) -> (erlang:get({Target_N67488, '$class'})):compareTo(Target_N67488, NodeName) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                throw({'$return', (erlang:get({Node, '$class'})):getChildNodes(Node)});
                false -> ok
            end
        end, lists:seq(0, NumberOfNodes - 1)),
        erlang:error({'Exception', allbinary_java:string_concat([NodeName, " Node Not Found"])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getChildrenWithoutTextNodes(This, NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        List = 'BasicArrayListD':new(),
        ChildNodeList = (erlang:get({This, '$class'})):getChildNodeList(This, NodeName, NodeList),
        NumberOfChildren = (erlang:get({ChildNodeList, '$class'})):getLength(ChildNodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({ChildNodeList, '$class'})):item(ChildNodeList, Index),
            case ((erlang:get({Node, '$class'})):getNodeType(Node) =/= erlang:get(allbinary_java:static_key('Node', 'TEXT_NODE'))) of
                true ->
                (erlang:get({List, '$class'})):add(List, Node);
                false -> ok
            end
        end, lists:seq(0, NumberOfChildren - 1)),
        List.

% throws Exception
getWithoutTextNodes(This, NodeList) ->
        List = 'BasicArrayListD':new(),
        NumberOfChildren = (erlang:get({NodeList, '$class'})):getLength(NodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((erlang:get({Node, '$class'})):getNodeType(Node) =/= erlang:get(allbinary_java:static_key('Node', 'TEXT_NODE'))) of
                true ->
                (erlang:get({List, '$class'})):add(List, Node);
                false -> ok
            end
        end, lists:seq(0, NumberOfChildren - 1)),
        List.

% throws Exception
searchNodeList(This, NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        try
        NumberOfNodes = (erlang:get({NodeList, '$class'})):getLength(NodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            (fun(Target_N68630) -> (erlang:get({Target_N68630, '$class'})):putF(Target_N68630, allbinary_java:string_concat(["NodeName: ", (erlang:get({Node, '$class'})):getNodeName(Node)]), This, "searchNodeList") end)(erlang:get({This, logUtil})),
            case ((fun(Target_N68692) -> (erlang:get({Target_N68692, '$class'})):compareTo(Target_N68692, NodeName) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                throw({'$return', Node});
                false -> ok
            end
        end, lists:seq(0, NumberOfNodes - 1)),
        erlang:error({'Exception', allbinary_java:string_concat([NodeName, " Node Not Found in search"])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload searchNodeList(String nodeName, BasicArrayList nodeList) has the same guards as an earlier clause
.

% throws Exception
searchNodeList__LString_2LNodeList_2(This, NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        try
        NumberOfNodes = (erlang:get({NodeList, '$class'})):getLength(NodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            (fun(Target_N68630) -> (erlang:get({Target_N68630, '$class'})):putF(Target_N68630, allbinary_java:string_concat(["NodeName: ", (erlang:get({Node, '$class'})):getNodeName(Node)]), This, "searchNodeList") end)(erlang:get({This, logUtil})),
            case ((fun(Target_N68692) -> (erlang:get({Target_N68692, '$class'})):compareTo(Target_N68692, NodeName) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                throw({'$return', Node});
                false -> ok
            end
        end, lists:seq(0, NumberOfNodes - 1)),
        erlang:error({'Exception', allbinary_java:string_concat([NodeName, " Node Not Found in search"])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
searchNodeList__LString_2LBasicArrayList_2(This, NodeName, NodeList) when (is_list(NodeName) orelse NodeName =:= undefined) ->
        try
        NumberOfNodes = (erlang:get({NodeList, '$class'})):size(NodeList),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NodeList, '$class'})):get(NodeList, Index),
            (fun(Target_N69048) -> (erlang:get({Target_N69048, '$class'})):putF(Target_N69048, allbinary_java:string_concat(["NodeName: ", (erlang:get({Node, '$class'})):getNodeName(Node)]), This, "searchNodeList") end)(erlang:get({This, logUtil})),
            case ((fun(Target_N69110) -> (erlang:get({Target_N69110, '$class'})):compareTo(Target_N69110, NodeName) end)((erlang:get({Node, '$class'})):getNodeName(Node)) =:= 0) of
                true ->
                throw({'$return', Node});
                false -> ok
            end
        end, lists:seq(0, NumberOfNodes - 1)),
        erlang:error({'Exception', allbinary_java:string_concat([NodeName, " Node Not Found in search"])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


