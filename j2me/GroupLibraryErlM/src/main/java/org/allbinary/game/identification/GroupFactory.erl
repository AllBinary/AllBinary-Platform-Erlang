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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GroupFactory').
-allbinary_package('org.allbinary.game.identification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GroupFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NULL_GROUP_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, index}, 0),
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
        erlang:get(allbinary_java:static_key('GroupFactory', instance)).

getNextGroup(This) ->
        Group = array:get(erlang:get({This, index}), erlang:get({erlang:get({This, list}), objectArray})),
        erlang:put({This, index}, erlang:get({This, index}) + 1),
        Group.

getNextGroupByName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        Group = (erlang:get({This, '$class'})):getNextGroup(This),
        (erlang:get({Group, '$class'})):setName(Group, Name),
        Group.

init(This, Groups, NameArray) when is_integer(Groups), (is_tuple(NameArray) orelse NameArray =:= undefined) ->
        StringMaker = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        TEAM = "Team ",
        (fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):clear(Target_N66471) end)(erlang:get({This, list})),
        erlang:put({This, index}, 0),
        erlang:put({local, ?MODULE, 'N66326', size}, (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):size(Target_N66526) end)(erlang:get({This, list}))),
        erlang:put({local, ?MODULE, 'N66326', name}, undefined),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66326', size}) < Groups) of true ->
            erlang:put({local, ?MODULE, 'N66326', name}, erlang:get({StringUtil, 'EMPTY_STRING'})),
            case (erlang:get({local, ?MODULE, 'N66326', size}) < array:size(NameArray)) of
                true ->
                erlang:put({local, ?MODULE, 'N66326', name}, array:get(erlang:get({local, ?MODULE, 'N66326', size}), NameArray));
                false ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                erlang:put({local, ?MODULE, 'N66326', name}, (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):toString(Target_N66720) end)((fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):appendint(Target_N66727, erlang:get({local, ?MODULE, 'N66326', size})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, TEAM))))
            end,
            (fun(Target_N66826) -> (erlang:get({Target_N66826, '$class'})):add(Target_N66826, 'GameGroup':new(erlang:get({local, ?MODULE, 'N66326', name}), ((erlang:get({local, ?MODULE, 'N66326', size}) + 3)))) end)(erlang:get({This, list})),
            erlang:put({local, ?MODULE, 'N66326', size}, erlang:get({local, ?MODULE, 'N66326', size}) + 1),
            Loop();
        false -> ok end end)().

