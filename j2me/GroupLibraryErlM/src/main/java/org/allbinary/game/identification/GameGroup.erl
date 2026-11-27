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
% package org.allbinary.game.identification
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('GameGroup').
-allbinary_package('org.allbinary.game.identification').
-allbinary_java_name('Group').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GroupInterface
-allbinary_implements(['GroupInterface']).

init_fields(This) ->
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, teamId, 0),
    erlang:put({This, string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(TeamName, TeamId) when (is_list(TeamName) orelse TeamName =:= undefined), is_integer(TeamId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TeamName, TeamId),
    This.

'$init'(This, TeamName, TeamId) when (is_list(TeamName) orelse TeamName =:= undefined), is_integer(TeamId) ->
    init_fields(This),
        erlang:put({This, teamId}, TeamId),
        (erlang:get({This, '$class'})):setName(This, TeamName).

getGroupName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name),
        GroupCommonFactory = 'GroupCommonFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({GroupCommonFactory, 'GROUP_NAME_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({GroupCommonFactory, 'ID_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendshort(StringBuffer, erlang:get({This, teamId})),
        erlang:put({This, string}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

getGroupId(This) ->
        erlang:get({This, teamId}).

toString(This) ->
        erlang:get({This, string}).

