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
% package org.allbinary.data
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CamelCaseUtil').
-allbinary_package('org.allbinary.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CamelCaseUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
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
        erlang:get(allbinary_java:static_key('CamelCaseUtil', instance)).

% throws Exception
getAsCamelCase(This, String, StringBuilder) when (is_list(String) orelse String =:= undefined) ->
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
        List = 'BasicArrayListD':new(),
        Tokenizer = 'Tokenizer':new(erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})),
        (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, String, List),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N65940', word}, undefined),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N65940', word}, (erlang:get({List, '$class'})):get(List, I)),
            erlang:put({local, ?MODULE, 'N65940', word}, case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N65940', word})) of true -> erlang:get({local, ?MODULE, 'N65940', word}); false -> (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):toString(Target_N66388) end)((fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):append(Target_N66395, string:lowercase(string:slice(erlang:get({local, ?MODULE, 'N65940', word}), 1))) end)((fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):appendchar(Target_N66402, 'Character':toUpperCase(lists:nth((0) + 1, erlang:get({local, ?MODULE, 'N65940', word})))) end)('StringMaker':new()))) end),
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({local, ?MODULE, 'N65940', word}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuilder, '$class'})):toString(StringBuilder).

