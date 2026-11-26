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
% package org.allbinary.string
% import jsinterop.annotations.JsType
% import org.allbinary.logic.string.StringMaker
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('CommonSeps').
-allbinary_package('org.allbinary.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonSeps':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NEW_LINE'}, "\n"),
    erlang:put({This, 'SEMICOLON'}, ";"),
    erlang:put({This, 'EQUALS'}, "="),
    erlang:put({This, 'SPACE'}, " "),
    erlang:put({This, 'COMMA'}, ","),
    erlang:put({This, 'COLON'}, ":"),
    erlang:put({This, 'PERIOD'}, "."),
    erlang:put({This, 'UNDERSCORE'}, "_"),
    erlang:put({This, 'COLON_SEP'}, (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):toString(Target_N66194) end)((fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):append(Target_N66201, erlang:get({This, 'SPACE'})) end)((fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):append(Target_N66208, erlang:get({This, 'COLON'})) end)('StringMaker':new())))),
    erlang:put({This, 'COMMA_SEP'}, (fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):toString(Target_N66303) end)((fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):append(Target_N66310, erlang:get({This, 'SPACE'})) end)((fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):append(Target_N66317, erlang:get({This, 'COMMA'})) end)('StringMaker':new())))),
    erlang:put({This, 'PARENTHESIS_OPEN'}, "("),
    erlang:put({This, 'PARENTHESIS_CLOSE'}, ")"),
    erlang:put({This, 'BRACE_OPEN'}, "{"),
    erlang:put({This, 'BRACE_CLOSE'}, "}"),
    erlang:put({This, 'BRACKET_OPEN'}, "["),
    erlang:put({This, 'BRACKET_CLOSE'}, "]"),
    erlang:put({This, 'DASH'}, "-"),
    erlang:put({This, 'PERCENT'}, "%"),
    erlang:put({This, 'AMPERSAND'}, "&"),
    erlang:put({This, 'FORWARD_SLASH'}, "/"),
    erlang:put({This, 'BACK_SLASH'}, "\\"),
    erlang:put({This, 'QUESTION'}, "?"),
    erlang:put({This, 'QUOTE'}, "\""),
    erlang:put({This, 'QUOTE_END'}, "\","),
    erlang:put({This, 'COMMENT'}, "//"),
    erlang:put({This, 'INDENT'}, "    "),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CommonSeps', instance)).

