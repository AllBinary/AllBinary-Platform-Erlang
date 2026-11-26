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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationListenerInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings

-module('GameNotificationHud').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.notification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameNotificationListenerInterface
-allbinary_super(['BasicHud']).
-allbinary_implements(['GameNotificationListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_GAME_NOTIFICATION'}, 'GameNotificationHud':new(erlang:get({'BasicHudFactory':getInstance(), 'TOPCENTER'}), erlang:get({'BasicHudFactory':getInstance(), 'HORIZONTAL'}), 0, erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
    ok.

init_fields(This) ->
    erlang:put({This, 'METHOD_NAME'}, "onGameNotificationEvent"),
    erlang:put({This, lastGameNotificationEvent}, erlang:get(allbinary_java:static_key('GameNotification', 'NULL_GAME_NOTIFICATION_EVENT'))),
    ok.


new(Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, Direction, BufferZone, BasicColor),
    This.

'$init'(This, Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
        'BasicHud':'$init'(This, Location, Direction, BufferZone, BasicColor),
        init_fields(This).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onGameNotificationEvent(This, GameNotificationEvent) ->
        case (erlang:get({This, lastGameNotificationEvent}) =/= GameNotificationEvent) of
            true ->
            erlang:put({This, lastGameNotificationEvent}, GameNotificationEvent),
            (fun(Target_N66511) -> (erlang:get({Target_N66511, '$class'})):putF(Target_N66511, (erlang:get({GameNotificationEvent, '$class'})):getString(GameNotificationEvent), This, erlang:get({This, 'METHOD_NAME'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):add(This, (erlang:get({GameNotificationEvent, '$class'})):getString(GameNotificationEvent), (erlang:get({GameNotificationEvent, '$class'})):getSeconds(GameNotificationEvent), (erlang:get({GameNotificationEvent, '$class'})):getBasicColorP(GameNotificationEvent), (erlang:get({GameNotificationEvent, '$class'})):getPermanent(GameNotificationEvent)).

add(This, String, Seconds, BasicColor, Permanent) when (is_list(String) orelse String =:= undefined) ->
        ok;
add(This, Argument1, Argument2, Argument3, Argument4) ->
    'BasicHud':add(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processTick(This) ->
        ok.

paint(This, Graphics) ->
        ok.

clear(This) ->
        ok.

