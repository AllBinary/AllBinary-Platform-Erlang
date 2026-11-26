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
% package org.allbinary.game.input.motion.action
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameKeyCompleteMotionGestureInputEventFactory').
-allbinary_package('org.allbinary.game.input.motion.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GameKeyCompleteMotionGestureInputEventFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, eventList}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('GameKeyCompleteMotionGestureInputEventFactory', 'SINGLETON')).

add(This, GameKeyCompleteMotionGestureInputEvent) ->
        (fun(Target_N65944) -> (erlang:get({Target_N65944, '$class'})):add(Target_N65944, GameKeyCompleteMotionGestureInputEvent) end)(erlang:get({This, eventList})).

updateAll(This) ->
        (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):putF(Target_N66023, (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):toString(Target_N66043) end)((fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):appendint(Target_N66050, (fun(Target_N66106) -> (erlang:get({Target_N66106, '$class'})):size(Target_N66106) end)(erlang:get({This, eventList}))) end)((fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):append(Target_N66057, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "updateAll") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            GameKeyCompleteMotionGestureInputEvent = array:get(Index, erlang:get({erlang:get({This, eventList}), objectArray})),
            (erlang:get({GameKeyCompleteMotionGestureInputEvent, '$class'})):update(GameKeyCompleteMotionGestureInputEvent)
        end, lists:seq(((fun(Target_N66269) -> (erlang:get({Target_N66269, '$class'})):size(Target_N66269) end)(erlang:get({This, eventList})) - 1), 0, -1)).

