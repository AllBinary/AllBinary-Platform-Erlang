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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('GenericProfileAction').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, genericProfileActionScript, undefined),
    allbinary_java:init_field(This, genericProfileActionJPanel, undefined),
    ok.


new(GenericProfileActionJPanel, Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionJPanel, Node),
    This.

'$init'(This, GenericProfileActionJPanel, Node) ->
    init_fields(This),
        ActionNameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNameNode =/= undefined) of
            true ->
            erlang:put({This, name}, 'DomNodeHelper':getTextNodeValue(ActionNameNode));
            false ->
            erlang:error({'Exception', "Profile Action Name Node Null"})
        end,
        (erlang:get({This, '$class'})):setGenericProfileActionScript(This, 'GenericProfileActionScript':new(erlang:get({This, genericProfileActionJPanel}), Node)).

new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        (erlang:get({This, '$class'})):setGenericProfileActionScript(This, 'GenericProfileActionScript':new(erlang:get({This, genericProfileActionJPanel}))).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

toHashMap(This) ->
        HashMap = (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):createHashMap(Target_N66655) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), erlang:get({This, name})),
        (fun(Target_N66748) -> (erlang:get({Target_N66748, '$class'})):putF(Target_N66748, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This)),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):toXmlNode(Target_N66946, Document) end)((erlang:get({This, '$class'})):getGenericProfileActionScript(This))),
        Node.

getGenericProfileActionScript(This) ->
        erlang:get({This, genericProfileActionScript}).

setGenericProfileActionScript(This, GenericProfileActionScript) ->
        erlang:put({This, genericProfileActionScript}, GenericProfileActionScript).

