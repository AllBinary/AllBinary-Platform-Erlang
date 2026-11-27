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
% package org.allbinary.logic.communication.http.request
% import java.util.HashMap
% import java.util.Map
% import java.util.Set
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('RequestParams').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, map, undefined),
    erlang:put({This, 'KEY'}, "Key: "),
    erlang:put({This, 'VALUE'}, " Value: "),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):putF(Target_N66048, "New RequestParams Size: 0", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'PageContext')), '$ctor_N66273'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66111} -> apply(?MODULE, AllBinaryCtor_N66111, [This, Request]);
        false ->
    init_fields(This),
        erlang:put({This, map}, (erlang:get({Request, '$class'})):getParameterMap(Request)),
        (fun(Target_N66158) -> (erlang:get({Target_N66158, '$class'})):putF(Target_N66158, allbinary_java:string_concat(["RequestParams Size: ", (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):size(Target_N66186) end)((fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):keySet(Target_N66193) end)((erlang:get({This, '$class'})):getMap(This)))]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66273'(This, PageContext) ->
    init_fields(This),
        erlang:put({This, map}, (fun(Target_N66299) -> (erlang:get({Target_N66299, '$class'})):getParameterMap(Target_N66299) end)((erlang:get({PageContext, '$class'})):getRequest(PageContext))),
        (fun(Target_N66328) -> (erlang:get({Target_N66328, '$class'})):putF(Target_N66328, allbinary_java:string_concat(["Request Params Size: ", (fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):size(Target_N66356) end)((fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):keySet(Target_N66363) end)((erlang:get({This, '$class'})):getMap(This)))]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).


setMap(This, Map) ->
        erlang:put({This, map}, Map).

getMap(This) ->
        erlang:get({This, map}).

toXmlNode(This, Document) ->
        try
        try
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('RequestData', 'REQUEST'))),
            StringBuffer = 'StringMaker':new(),
            Keys = (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):keySet(Target_N66786) end)(erlang:get({This, map})),
            KeyArray = (erlang:get({Keys, '$class'})):toArray(Keys),
            Size = array:size(KeyArray),
            lists:foreach(fun(I) ->
                Key = array:get(I, KeyArray),
                Values = (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):get(Target_N67003, Key) end)(erlang:get({This, map})),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'KEY'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'VALUE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(0, Values)),
                (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):putF(Target_N67252, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "toXmlNode(document)") end)(erlang:get({This, logUtil})),
                (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('RequestData', 'PARAMETER')), allbinary_java:to_string(Key), allbinary_java:to_string(array:get(0, Values))))
            end, lists:seq(0, Size - 1)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):put(Target_N67511, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode(document)", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toHashMap(This) ->
        HashMap = (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):createHashMap(Target_N67662) end)('StdUtil':getInstance()),
        Keys = (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):keySet(Target_N67713) end)(erlang:get({This, map})),
        KeyArray = (erlang:get({Keys, '$class'})):toArray(Keys),
        Size = array:size(KeyArray),
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(I) ->
            Key = array:get(I, KeyArray),
            Values = (fun(Target_N67955) -> (erlang:get({Target_N67955, '$class'})):get(Target_N67955, Key) end)(erlang:get({This, map})),
            (erlang:get({HashMap, '$class'})):put(HashMap, allbinary_java:to_string(Key), allbinary_java:to_string(array:get(0, Values)))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "RequestParams: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68257) -> (erlang:get({Target_N68257, '$class'})):toString(Target_N68257) end)(erlang:get({This, map}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\ntoHashMap: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({HashMap, '$class'})):toString(HashMap)),
        (fun(Target_N68348) -> (erlang:get({Target_N68348, '$class'})):putF(Target_N68348, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

