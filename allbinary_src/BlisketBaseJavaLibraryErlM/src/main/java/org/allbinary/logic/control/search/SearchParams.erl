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
% package org.allbinary.logic.control.search
% import java.util.HashMap
% import java.util.Set
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.ToDomHelper
% import org.allbinary.logic.StdUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('SearchParams').
-allbinary_package('org.allbinary.logic.control.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, columnsAndSearchValues, undefined),
    allbinary_java:init_field(This, order, undefined),
    allbinary_java:init_field(This, sortBy, undefined),
    allbinary_java:init_field(This, listLength, undefined),
    allbinary_java:init_field(This, startPage, undefined),
    allbinary_java:init_field(This, endPage, undefined),
    ok.


new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    init_fields(This),
        erlang:put({This, columnsAndSearchValues}, (fun(Target_N66004) -> (erlang:get({Target_N66004, '$class'})):createHashMap(Target_N66004) end)('StdUtil':getInstance())),
        (erlang:get({This, '$class'})):setLength(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('SearchData', 'LENGTH')))),
        (erlang:get({This, '$class'})):setOrder(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('SearchData', 'ORDER')))),
        Page = (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('SearchData', 'PAGE'))),
        (erlang:get({This, '$class'})):setStartPage(This, Page),
        (erlang:get({This, '$class'})):setEndPage(This, Page),
        (erlang:get({This, '$class'})):setSortBy(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('SearchData', 'SORTBY')))),
        erlang:put({local, ?MODULE, 'N65978', index}, 0),
        erlang:put({local, ?MODULE, 'N65978', columnName}, (erlang:get({Request, '$class'})):getParameter(Request, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('SearchData', 'COLUMNNAME')), "[0]"]))),
        erlang:put({local, ?MODULE, 'N65978', columnValue}, (erlang:get({Request, '$class'})):getParameter(Request, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('SearchData', 'COLUMNVALUE')), "[0]"]))),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65978', columnName}) =/= undefined) of true ->
            (erlang:get({This, '$class'})):add(This, erlang:get({local, ?MODULE, 'N65978', columnName}), erlang:get({local, ?MODULE, 'N65978', columnValue})),
            erlang:put({local, ?MODULE, 'N65978', index}, erlang:get({local, ?MODULE, 'N65978', index}) + 1),
            erlang:put({local, ?MODULE, 'N65978', columnName}, (erlang:get({Request, '$class'})):getParameter(Request, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('SearchData', 'COLUMNNAME')), "["]), erlang:get({local, ?MODULE, 'N65978', index})]), "]"]))),
            erlang:put({local, ?MODULE, 'N65978', columnValue}, (erlang:get({Request, '$class'})):getParameter(Request, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('SearchData', 'COLUMNVALUE')), "["]), erlang:get({local, ?MODULE, 'N65978', index})]), "]"]))),
            Loop();
        false -> ok end end)().

add(This, Column, Value) when (is_list(Column) orelse Column =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):put(Target_N66765, Column, Value) end)(erlang:get({This, columnsAndSearchValues})).

setOrder(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, order}, Value).

setSortBy(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, sortBy}, Value).

setLength(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, listLength}, Value).

setStartPage(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, startPage}, Value).

setEndPage(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, endPage}, Value).

get(This) ->
        erlang:get({This, columnsAndSearchValues}).

getOrder(This) ->
        erlang:get({This, order}).

getSortBy(This) ->
        erlang:get({This, sortBy}).

getLength(This) ->
        erlang:get({This, listLength}).

getLengthInt(This) ->
        try
        case (erlang:get({This, listLength}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({This, listLength})});
            false ->
            throw({'$return', 0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getStartPage(This) ->
        erlang:get({This, startPage}).

getEndPage(This) ->
        erlang:get({This, endPage}).

getStartPageInt(This) ->
        try
        case (erlang:get({This, startPage}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({This, startPage})});
            false ->
            throw({'$return', 0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getEndPageInt(This) ->
        try
        case (erlang:get({This, endPage}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({This, endPage})});
            false ->
            throw({'$return', 0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getParamsNode(This, Document) ->
        ParamsNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'PARAMS')), erlang:get(allbinary_java:static_key('SearchData', 'PARAMS'))),
        (erlang:get({ParamsNode, '$class'})):appendChild(ParamsNode, (erlang:get({This, '$class'})):getFieldsNode(This, Document)),
        (erlang:get({ParamsNode, '$class'})):appendChild(ParamsNode, (erlang:get({This, '$class'})):getOrderNode(This, Document)),
        (erlang:get({ParamsNode, '$class'})):appendChild(ParamsNode, (erlang:get({This, '$class'})):getSortByNode(This, Document)),
        (erlang:get({ParamsNode, '$class'})):appendChild(ParamsNode, (erlang:get({This, '$class'})):getLengthNode(This, Document)),
        ParamsNode.

% throws Exception
getFieldsNode(This, Document) ->
        FieldsNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'FIELDS')), (fun(Target_N68243) -> (erlang:get({Target_N68243, '$class'})):toString(Target_N68243) end)((fun(Target_N68263) -> (erlang:get({Target_N68263, '$class'})):size(Target_N68263) end)(erlang:get({This, columnsAndSearchValues})))),
        Set = (fun(Target_N68314) -> (erlang:get({Target_N68314, '$class'})):keySet(Target_N68314) end)(erlang:get({This, columnsAndSearchValues})),
        SearchValueArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(SearchValueArray),
        lists:foreach(fun(Index) ->
            Key = array:get(Index, SearchValueArray),
            SearchValue = (fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):get(Target_N68531, Key) end)(erlang:get({This, columnsAndSearchValues})),
            (erlang:get({FieldsNode, '$class'})):appendChild(FieldsNode, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'FIELD')), Key, 'ToDomHelper':convertNull(SearchValue)))
        end, lists:seq(0, Size - 1)),
        FieldsNode.

% throws Exception
getOrderNode(This, Document) ->
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'ORDER')), 'ToDomHelper':convertNull((erlang:get({This, '$class'})):getOrder(This))).

% throws Exception
getSortByNode(This, Document) ->
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'SORTBY')), 'ToDomHelper':convertNull((erlang:get({This, '$class'})):getSortBy(This))).

% throws Exception
getLengthNode(This, Document) ->
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'LENGTH')), 'ToDomHelper':convertNull((erlang:get({This, '$class'})):getLength(This))).

