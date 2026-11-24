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
% package org.allbinary.logic.visual.transform.template.customizer.widgets.title
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TitleView').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.widgets.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

static_init() ->
    put({?MODULE, 'NAME'}, "None"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, title, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, title}, get(allbinary_java:static_key('TitleView', 'NAME'))).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        TitleTextNode = 'DomSearchHelper':getNode(get({'TitleData':getInstance(), 'TEXT'}), (get({Node, '$class'})):getChildNodes(Node)),
        ValueNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('DomData', 'VALUE')), (get({TitleTextNode, '$class'})):getChildNodes(TitleTextNode)),
        put({This, title}, 'DomNodeHelper':getTextNodeValue(ValueNode)),
        case (fun(Target_N66521) -> (get({Target_N66521, '$class'})):isEmpty(Target_N66521, get({This, title})) end)('StringValidationUtil':getInstance()) of
            true ->
            put({This, title}, get(allbinary_java:static_key('TitleView', 'NAME')));
            false -> ok
        end,
        case (fun(Target_N66606) -> (get({Target_N66606, '$class'})):contains(Target_N66606, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Title: ", (get({This, '$class'})):getTitle(This)]), This, "Consructor()");
            false -> ok
        end
% unreachable Java constructor overload with the same guards as an earlier clause
.


getTitle(This) ->
        get({This, title}).

getFormData(This, HashMap) ->
        put({This, title}, (get({HashMap, '$class'})):get(HashMap, get({'TitleData':getInstance(), 'TEXT'}))),
        case (fun(Target_N67097) -> (get({Target_N67097, '$class'})):isEmpty(Target_N67097, get({This, title})) end)('StringValidationUtil':getInstance()) of
            true ->
            put({This, title}, get(allbinary_java:static_key('TitleView', 'NAME')));
            false -> ok
        end.

toHashMap(This) ->
        HashMap = (fun(Target_N67235) -> (get({Target_N67235, '$class'})):createHashMap(Target_N67235) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({'TitleData':getInstance(), 'TEXT'}), (get({This, '$class'})):getTitle(This)),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({This, '$class'})):toHashMap(This),
        case (fun(Target_N67416) -> (get({Target_N67416, '$class'})):contains(Target_N67416, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["TitleView HashMap: ", (get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode()");
            false -> ok
        end,
        'ModDomHelper':createNameValueNodes(Document, get({'TitleData':getInstance(), 'NAME'}), HashMap).

