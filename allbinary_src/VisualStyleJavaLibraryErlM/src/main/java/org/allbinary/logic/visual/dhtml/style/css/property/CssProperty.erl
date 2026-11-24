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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, propertyName, undefined),
    allbinary_java:init_field(This, cssPropertyValues, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        put({This, propertyName}, Name),
        put({This, cssPropertyValues}, 'CssPropertyValues':new());
'$init'(This, Node) ->
    init_fields(This),
        PropertyNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('DomData', 'VALUE')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, propertyName}, 'DomNodeHelper':getTextNodeValue(PropertyNode)),
        case (fun(Target_N66357) -> (get({Target_N66357, '$class'})):contains(Target_N66357, get({'LogConfigTypeFactory':getInstance(), 'STYLE'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Name: ", (get({This, '$class'})):getName(This)]), This, "CssProperty()");
            false -> ok
        end,
        PropertyValuesNode = 'DomSearchHelper':getNode(get({'CssPropertyData':getInstance(), 'VALUES'}), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, cssPropertyValues}, 'CssPropertyValues':new(PropertyValuesNode)).


getName(This) ->
        get({This, propertyName}).

toHashMap(This) ->
        HashMap = (fun(Target_N66715) -> (get({Target_N66715, '$class'})):createHashMap(Target_N66715) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({'CssPropertyData':getInstance(), 'NAME'}), get({This, propertyName})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({This, '$class'})):toHashMap(This),
        case (fun(Target_N66896) -> (get({Target_N66896, '$class'})):contains(Target_N66896, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["CssView HashMap: ", (get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode()");
            false -> ok
        end,
        Node = 'ModDomHelper':createNameValueNodes(Document, get({'CssPropertyData':getInstance(), 'NAME'}), get({This, propertyName})),
        (get({Node, '$class'})):appendChild(Node, (get({get({This, cssPropertyValues}), '$class'})):toXmlNode(get({This, cssPropertyValues}), Document)),
        Node.

