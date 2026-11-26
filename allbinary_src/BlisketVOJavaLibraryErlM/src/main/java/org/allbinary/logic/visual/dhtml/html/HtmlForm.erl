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
% package org.allbinary.logic.visual.dhtml.html
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.input.HtmlInput
% import org.allbinary.logic.visual.dhtml.html.table.HtmlTable

-module('HtmlForm').
-allbinary_package('org.allbinary.logic.visual.dhtml.html').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'FORMBEGIN'}, "<form "),
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'FORMEND'}, "</form>"),
    erlang:put({This, 'ACTION'}, "ACTION=\""),
    erlang:put({This, 'GET'}, "GET\""),
    erlang:put({This, 'POST'}, "POST\""),
    erlang:put({This, 'METHODS'}, array:from_list([erlang:get({This, 'GET'}), erlang:get({This, 'POST'})])),
    erlang:put({This, 'METHOD'}, "METHOD=\""),
    allbinary_java:init_field(This, method, undefined),
    allbinary_java:init_field(This, action, undefined),
    allbinary_java:init_field(This, inputs, undefined),
    ok.


new(Action) when (is_list(Action) orelse Action =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Action),
    This.

'$init'(This, Action) when (is_list(Action) orelse Action =:= undefined) ->
    init_fields(This),
        erlang:put({This, action}, Action),
        erlang:put({This, inputs}, 'BasicArrayListD':new()).

setPost(This) ->
        erlang:put({This, method}, erlang:get({This, 'POST'})).

setGet(This) ->
        erlang:put({This, method}, erlang:get({This, 'GET'})).

addInput(This, HtmlInput) ->
        (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):add(Target_N66434, HtmlInput) end)(erlang:get({This, inputs})).

addTable(This, HtmlTable) ->
        (fun(Target_N66513) -> (erlang:get({Target_N66513, '$class'})):add(Target_N66513, HtmlTable) end)(erlang:get({This, inputs})).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66581', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        InputArray = (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):toArray(Target_N66693) end)(erlang:get({This, inputs})),
        InputSize = array:size(InputArray),
        erlang:put({local, ?MODULE, 'N66581', result}, erlang:get({This, 'FORMBEGIN'})),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, 'METHOD'})])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, method})])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), "\" "])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, 'ACTION'})])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, action})])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), "\" "])),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, 'END'})])),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):toString(Target_N67005) end)(array:get(I, InputArray))])),
            erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), " "]))
        end, lists:seq(0, InputSize - 1)),
        erlang:put({local, ?MODULE, 'N66581', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66581', result}), erlang:get({This, 'FORMEND'})])),
        erlang:get({local, ?MODULE, 'N66581', result}).

