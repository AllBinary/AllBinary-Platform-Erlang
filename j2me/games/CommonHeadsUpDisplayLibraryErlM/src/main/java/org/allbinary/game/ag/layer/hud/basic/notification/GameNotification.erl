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
% package org.allbinary.game.ag.layer.hud.basic.notification
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameNotification').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.notification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GAME_NOTIFICATION_EVENT'}, 'GameNotificationEvent':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 0, erlang:get({'BasicColorFactory':getInstance(), 'RED'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
    ok.

init_fields(This) ->
    erlang:put({This, stringList}, 'BasicArrayListD':new()),
    erlang:put({This, timeList}, 'BasicArrayListD':new()),
    erlang:put({This, colorList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


add(This, String, Seconds, BasicColor) when (is_list(String) orelse String =:= undefined) ->
        case (not (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):contains(Target_N66164, String) end)(erlang:get({This, stringList}))) of
            true ->
            (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):add(Target_N66203, String) end)(erlang:get({This, stringList})),
            (fun(Target_N66237) -> (erlang:get({Target_N66237, '$class'})):add(Target_N66237, Seconds) end)(erlang:get({This, timeList})),
            (fun(Target_N66271) -> (erlang:get({Target_N66271, '$class'})):add(Target_N66271, BasicColor) end)(erlang:get({This, colorList}));
            false -> ok
        end.

clear(This) ->
        (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):clear(Target_N66387) end)(erlang:get({This, stringList})),
        (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):clear(Target_N66410) end)(erlang:get({This, timeList})),
        (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):clear(Target_N66433) end)(erlang:get({This, colorList})).

getSize(This) ->
        (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):size(Target_N66481) end)(erlang:get({This, stringList})).

