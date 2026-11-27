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
    erlang:put({?MODULE, 'NAME'}, "None"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, title, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, title}, erlang:get(allbinary_java:static_key('TitleView', 'NAME'))).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N66763'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66299} -> apply(?MODULE, AllBinaryCtor_N66299, [This, Node]);
        false ->
    init_fields(This),
        TitleTextNode = 'DomSearchHelper':getNode(erlang:get({'TitleData':getInstance(), 'TEXT'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        ValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({TitleTextNode, '$class'})):getChildNodes(TitleTextNode)),
        erlang:put({This, title}, 'DomNodeHelper':getTextNodeValue(ValueNode)),
        case (fun(Target_N66521) -> (erlang:get({Target_N66521, '$class'})):isEmpty(Target_N66521, erlang:get({This, title})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({This, title}, erlang:get(allbinary_java:static_key('TitleView', 'NAME')));
            false -> ok
        end,
        case (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):contains(Target_N66606, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):putF(Target_N66665, allbinary_java:string_concat(["Title: ", (erlang:get({This, '$class'})):getTitle(This)]), This, "Consructor()") end)(erlang:get({This, logUtil}));
            false -> ok
        end
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66763'(This, HashMap) ->
    init_fields(This),
        case (fun(Target_N66774) -> (erlang:get({Target_N66774, '$class'})):contains(Target_N66774, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66833) -> (erlang:get({Target_N66833, '$class'})):putF(Target_N66833, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


getTitle(This) ->
        erlang:get({This, title}).

getFormData(This, HashMap) ->
        erlang:put({This, title}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}))),
        case (fun(Target_N67097) -> (erlang:get({Target_N67097, '$class'})):isEmpty(Target_N67097, erlang:get({This, title})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({This, title}, erlang:get(allbinary_java:static_key('TitleView', 'NAME')));
            false -> ok
        end.

toHashMap(This) ->
        HashMap = (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):createHashMap(Target_N67235) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'TitleData':getInstance(), 'TEXT'}), (erlang:get({This, '$class'})):getTitle(This)),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        case (fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):contains(Target_N67416, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):putF(Target_N67475, allbinary_java:string_concat(["TitleView HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        'ModDomHelper':createNameValueNodes(Document, erlang:get({'TitleData':getInstance(), 'NAME'}), HashMap).

