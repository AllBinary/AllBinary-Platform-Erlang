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
% package org.allbinary.logic.visual.dhtml.style.css.property
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CssProperty').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css.property').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, propertyName, undefined),
    allbinary_java:init_field(This, cssPropertyValues, undefined),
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
        erlang:put({This, propertyName}, Name),
        erlang:put({This, cssPropertyValues}, 'CssPropertyValues':new());
'$init'(This, Node) ->
    init_fields(This),
        PropertyNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, propertyName}, 'DomNodeHelper':getTextNodeValue(PropertyNode)),
        case (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):contains(Target_N66357, erlang:get({'LogConfigTypeFactory':getInstance(), 'STYLE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):putF(Target_N66416, allbinary_java:string_concat(["Name: ", (erlang:get({This, '$class'})):getName(This)]), This, "CssProperty()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        PropertyValuesNode = 'DomSearchHelper':getNode(erlang:get({'CssPropertyData':getInstance(), 'VALUES'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, cssPropertyValues}, 'CssPropertyValues':new(PropertyValuesNode)).


getName(This) ->
        erlang:get({This, propertyName}).

toHashMap(This) ->
        HashMap = (fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):createHashMap(Target_N66715) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'CssPropertyData':getInstance(), 'NAME'}), erlang:get({This, propertyName})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        case (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):contains(Target_N66896, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):putF(Target_N66955, allbinary_java:string_concat(["CssView HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'CssPropertyData':getInstance(), 'NAME'}), erlang:get({This, propertyName})),
        (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):toXmlNode(Target_N67122, Document) end)(erlang:get({This, cssPropertyValues}))),
        Node.

