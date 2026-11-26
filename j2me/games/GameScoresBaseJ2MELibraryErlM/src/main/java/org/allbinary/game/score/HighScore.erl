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
% package org.allbinary.game.score
% import java.io.ByteArrayOutputStream
% import java.io.DataOutputStream
% import org.allbinary.game.GameInfo
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('HighScore').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, gameInfo, undefined),
    allbinary_java:init_field(This, score, 0),
    allbinary_java:init_field(This, scoreString, undefined),
    ok.


new(Id, Name, GameInfo, Score) when is_integer(Id), (is_list(Name) orelse Name =:= undefined), is_integer(Score) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, GameInfo, Score),
    This.

'$init'(This, Id, Name, GameInfo, Score) when is_integer(Id), (is_list(Name) orelse Name =:= undefined), is_integer(Score) ->
    init_fields(This),
        erlang:put({This, id}, Id),
        erlang:put({This, name}, Name),
        erlang:put({This, gameInfo}, GameInfo),
        erlang:put({This, score}, Score),
        erlang:put({This, scoreString}, allbinary_java:to_string(erlang:get({This, score}))).

getId(This) ->
        erlang:get({This, id}).

getName(This) ->
        erlang:get({This, name}).

getScore(This) ->
        erlang:get({This, score}).

% throws Exception
getAsBytes(This) ->
        ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
        OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
        (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({OutputStream, '$class'})):writeLong(OutputStream, (erlang:get({This, '$class'})):getScore(This)),
        (erlang:get({ByteArrayOutputStream, '$class'})):toByteArray(ByteArrayOutputStream).

getGameInfo(This) ->
        erlang:get({This, gameInfo}).

getScoreString(This) ->
        erlang:get({This, scoreString}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        (fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):toString(Target_N66700) end)((fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):append(Target_N66707, erlang:get({This, scoreString})) end)((fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):append(Target_N66714, erlang:get({CommonSeps, 'FORWARD_SLASH'})) end)((fun(Target_N66721) -> (erlang:get({Target_N66721, '$class'})):appendlong(Target_N66721, erlang:get({This, score})) end)((fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):append(Target_N66728, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N66735) -> (erlang:get({Target_N66735, '$class'})):append(Target_N66735, erlang:get({This, name})) end)('StringMaker':new())))))).

