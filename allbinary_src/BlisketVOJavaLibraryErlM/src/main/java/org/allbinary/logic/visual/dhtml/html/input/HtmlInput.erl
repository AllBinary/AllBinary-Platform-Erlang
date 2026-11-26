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
% package org.allbinary.logic.visual.dhtml.html.input
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.HtmlTag

-module('HtmlInput').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HtmlTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HtmlTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'STARTINPUT'}, "<INPUT "),
    erlang:put({This, 'ENDINPUT'}, "</INPUT>"),
    erlang:put({This, 'TYPE'}, "TYPE=\""),
    erlang:put({This, 'NAME'}, "NAME=\""),
    allbinary_java:init_field(This, before, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, 'after', undefined),
    ok.


new(Before, Type, Name, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Type) orelse Type =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(After) orelse After =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Before, Type, Name, After),
    This.

'$init'(This, Before, Type, Name, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Type) orelse Type =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(After) orelse After =:= undefined) ->
    'HtmlTag':'$init'(This),
    init_fields(This),
        erlang:put({This, before}, Before),
        erlang:put({This, type}, Type),
        erlang:put({This, name}, Name),
        erlang:put({This, 'after'}, After).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66194', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        AttributeKeys = (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):toArray(Target_N66306) end)((fun(Target_N66313) -> (erlang:get({Target_N66313, '$class'})):keySet(Target_N66313) end)(erlang:get({This, otherAttributes}))),
        AttributeSize = array:size(AttributeKeys),
        erlang:put({local, ?MODULE, 'N66194', result}, erlang:get({This, before})),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'STARTINPUT'})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'TYPE'})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, type})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), "\" "])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'NAME'})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, name})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), "\" "])),
        lists:foreach(fun(I) ->
            Key = array:get(I, AttributeKeys),
            Value = (fun(Target_N66684) -> (erlang:get({Target_N66684, '$class'})):get(Target_N66684, Key) end)(erlang:get({This, otherAttributes})),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), Key])),
                erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), "=\""])),
                erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), Value])),
                erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), "\" "]));
                false -> ok
            end
        end, lists:seq(0, AttributeSize - 1)),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'END'})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'ENDINPUT'})])),
        erlang:put({local, ?MODULE, 'N66194', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66194', result}), erlang:get({This, 'after'})])),
        erlang:get({local, ?MODULE, 'N66194', result}).

