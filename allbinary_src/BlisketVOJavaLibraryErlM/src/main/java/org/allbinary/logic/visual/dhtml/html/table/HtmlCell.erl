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
% package org.allbinary.logic.visual.dhtml.html.table
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.HtmlTag

-module('HtmlCell').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.table').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HtmlTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HtmlTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'START'}, "<td "),
    erlang:put({This, 'ENDTAG'}, "</td>"),
    erlang:put({This, 'HEIGHT'}, "height"),
    erlang:put({This, 'WIDTH'}, "width"),
    allbinary_java:init_field(This, height, undefined),
    allbinary_java:init_field(This, width, undefined),
    allbinary_java:init_field(This, before, undefined),
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, 'after', undefined),
    ok.


new(Before, Width, Height, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Width) orelse Width =:= undefined), (is_list(Height) orelse Height =:= undefined), (is_list(After) orelse After =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Before, Width, Height, After),
    This.

'$init'(This, Before, Width, Height, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Width) orelse Width =:= undefined), (is_list(Height) orelse Height =:= undefined), (is_list(After) orelse After =:= undefined) ->
    'HtmlTag':'$init'(This),
    init_fields(This),
        erlang:put({This, before}, allbinary_java:to_string(Before)),
        erlang:put({This, 'after'}, allbinary_java:to_string(After)),
        erlang:put({This, height}, allbinary_java:to_string(Height)),
        erlang:put({This, width}, allbinary_java:to_string(Width)),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'HEIGHT'}), erlang:get({This, height})),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'WIDTH'}), erlang:get({This, width})).

addText(This, Body) when (is_list(Body) orelse Body =:= undefined) ->
        erlang:put({This, body}, Body);
addText(This, Argument1) ->
    'HtmlTag':addText(This, Argument1).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66431', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        AttributeKeys = (fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):toArray(Target_N66543) end)((fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):keySet(Target_N66550) end)(erlang:get({This, otherAttributes}))),
        AttributeSize = array:size(AttributeKeys),
        erlang:put({local, ?MODULE, 'N66431', result}, erlang:get({This, before})),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), erlang:get({This, 'START'})])),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), " "])),
        lists:foreach(fun(I) ->
            Key = array:get(I, AttributeKeys),
            Value = (fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):get(Target_N66788, Key) end)(erlang:get({This, otherAttributes})),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), Key])),
                erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), "=\""])),
                erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), Value])),
                erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), "\" "]));
                false -> ok
            end
        end, lists:seq(0, AttributeSize - 1)),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), erlang:get({This, 'END'})])),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), erlang:get({This, body})])),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), erlang:get({This, 'ENDTAG'})])),
        erlang:put({local, ?MODULE, 'N66431', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66431', result}), erlang:get({This, 'after'})])),
        erlang:get({local, ?MODULE, 'N66431', result}).

