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
% package org.allbinary.input.automation.module.generic.configuration.profile
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('GenericProfile').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, vector, undefined),
    allbinary_java:init_field(This, genericProfileActions, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        erlang:put({This, vector}, 'BasicArrayListD':new());
'$init'(This, Node) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, 'DomNodeHelper':getTextNodeValue(Node)),
        erlang:put({This, vector}, 'BasicArrayListD':new()),
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        (fun(Target_N66184) -> (erlang:get({Target_N66184, '$class'})):putF(Target_N66184, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Name: ", (erlang:get({This, '$class'})):getName(This)]), " Child Nodes: "]), (erlang:get({NodeList, '$class'})):getLength(NodeList)]), This, "Contructor") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            ProfileNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N66333) -> (erlang:get({Target_N66333, '$class'})):compareTo(Target_N66333, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerData', 'NAME'))) end)((erlang:get({ProfileNode, '$class'})):getNodeName(ProfileNode)) =:= 0) of
                true ->
                GenericProfileDataWorkerType = 'GenericProfileDataWorkerType':getInstance(ProfileNode),
                (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):putF(Target_N66443, allbinary_java:string_concat(["Adding GenericProfileDataWorkerType: ", (erlang:get({GenericProfileDataWorkerType, '$class'})):toString(GenericProfileDataWorkerType)]), This, "Contructor") end)(erlang:get({This, logUtil})),
                (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):add(Target_N66501, GenericProfileDataWorkerType) end)(erlang:get({This, vector}));
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).


getGenericProfileDataWorkerTypeVector(This) ->
        erlang:get({This, vector}).

add(This, GenericProfileDataWorkerType) ->
        case (not (fun(Target_N66803) -> (erlang:get({Target_N66803, '$class'})):contains(Target_N66803, GenericProfileDataWorkerType) end)(erlang:get({This, vector}))) of
            true ->
            (fun(Target_N66837) -> (erlang:get({Target_N66837, '$class'})):add(Target_N66837, GenericProfileDataWorkerType) end)(erlang:get({This, vector}));
            false -> ok
        end.

remove(This, GenericProfileDataWorkerType) ->
        (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):remove(Target_N66917, GenericProfileDataWorkerType) end)(erlang:get({This, vector})).

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createTextNode(Document, erlang:get(allbinary_java:static_key('GenericProfileData', 'NAME')), erlang:get({This, name})),
        Size = (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):size(Target_N67092) end)(erlang:get({This, vector})),
        lists:foreach(fun(Index) ->
            GenericProfileDataWorkerType = (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):get(Target_N67145, Index) end)(erlang:get({This, vector})),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({GenericProfileDataWorkerType, '$class'})):toXmlNode(GenericProfileDataWorkerType, Document))
        end, lists:seq(0, Size - 1)),
        Node.

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getGenericProfileActions(This) ->
        erlang:get({This, genericProfileActions}).

setGenericProfileActions(This, GenericProfileActions) ->
        erlang:put({This, genericProfileActions}, GenericProfileActions).

