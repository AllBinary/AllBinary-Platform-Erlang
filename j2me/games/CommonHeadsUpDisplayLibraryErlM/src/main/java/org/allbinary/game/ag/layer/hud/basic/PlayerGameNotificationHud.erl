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
% package org.allbinary.game.ag.layer.hud.basic
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.business.advertisement.GameAdStateFactory
% import org.allbinary.canvas.Processor
% import org.allbinary.game.GameAdState
% import org.allbinary.game.ag.layer.hud.basic.notification.GameNotification
% import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.graphics.CustomGPoint
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.CircularIndexUtil

-module('PlayerGameNotificationHud').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['GameNotificationHud']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameNotificationHud', Function, Arguments).

init_fields(This) ->
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(0)),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    erlang:put({This, gameNotification}, 'GameNotification':new()),
    erlang:put({This, permanentGameNotification}, 'GameNotification':new()),
    erlang:put({This, setAndRemoveProcessor}, 'SetAndRemoveProcessor':new(This)),
    erlang:put({This, nextUnremoveableProcessor}, 'NextUnremoveableProcessor':new(This)),
    erlang:put({This, processor}, 'Processor':getInstance()),
    erlang:put({This, 'PERMANENT_GAME_NOTIFICATION'}, "Permanent Game Notification: "),
    erlang:put({This, lastString}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, string}, erlang:get({This, 'EMPTY_STRING'})),
    erlang:put({This, point}, erlang:get(allbinary_java:static_key('CustomGPoint', 'NULL_CUSTOM_POINT'))),
    allbinary_java:init_field(This, width, 0),
    ok.


new(Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, Direction, BufferZone, BasicColor),
    This.

'$init'(This, Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
        'GameNotificationHud':'$init'(This, Location, Direction, BufferZone, BasicColor),
        init_fields(This),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(0)),
        GameNotificationEventHandler = 'GameNotificationEventHandler':getInstance(),
        (erlang:get({GameNotificationEventHandler, '$class'})):removeAllListeners(GameNotificationEventHandler),
        (erlang:get({GameNotificationEventHandler, '$class'})):addListenerInterface(GameNotificationEventHandler, This).

updateMeasurement(This, Graphics) ->
        try
            'GameNotificationHud':updateMeasurement(This, Graphics),
            Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
            erlang:put({This, width}, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, string}))),
            (fun(Target_N67381) -> (erlang:get({Target_N67381, '$class'})):process(Target_N67381) end)(erlang:get({This, processor})),
            erlang:put({This, processor}, 'Processor':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            LogUtil = 'LogUtil':getInstance(),
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'UPDATE'}), E)
        end.

getPoint(This, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({This, point}, 'CustomGPoint':getInstance3(0, 0)),
        (fun(Target_N67750) -> (erlang:get({Target_N67750, '$class'})):setX(Target_N67750, X) end)(erlang:get({This, point})),
        (fun(Target_N67784) -> (erlang:get({Target_N67784, '$class'})):setY(Target_N67784, Y) end)(erlang:get({This, point})),
        erlang:get({This, point});
getPoint(This, Argument1, Argument2) ->
    'GameNotificationHud':getPoint(This, Argument1, Argument2).

add(This, String, Seconds, BasicColor, Permanent) when (is_list(String) orelse String =:= undefined) ->
        case (erlang:get({Permanent, '$class'})):booleanValue(Permanent) of
            true ->
            case (erlang:get({This, lastString}) =/= String) of
                true ->
                erlang:put({This, lastString}, String),
                (fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):putF(Target_N68048, (fun(Target_N68068) -> (erlang:get({Target_N68068, '$class'})):toString(Target_N68068) end)((fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):append(Target_N68075, String) end)((fun(Target_N68082) -> (erlang:get({Target_N68082, '$class'})):append(Target_N68082, erlang:get({This, 'PERMANENT_GAME_NOTIFICATION'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N68160) -> (erlang:get({Target_N68160, '$class'})):add(Target_N68160, String, Seconds, BasicColor) end)(erlang:get({This, permanentGameNotification})),
            (fun(Target_N68210) -> (erlang:get({Target_N68210, '$class'})):setSize(Target_N68210, (fun(Target_N68230) -> (erlang:get({Target_N68230, '$class'})):getSize(Target_N68230) end)(erlang:get({This, permanentGameNotification}))) end)(erlang:get({This, circularIndexUtil}));
            false ->
            (fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):add(Target_N67927, String, Seconds, BasicColor) end)(erlang:get({This, gameNotification}))
        end;
add(This, Argument1, Argument2, Argument3, Argument4) ->
    'GameNotificationHud':add(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processTick(This) ->
        case (fun(Target_N68397) -> (erlang:get({Target_N68397, '$class'})):isTime(Target_N68397, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            GameAdState = (fun(Target_N68461) -> (erlang:get({Target_N68461, '$class'})):getCurrentInstance(Target_N68461) end)('GameAdStateFactory':getInstance()),
            case (erlang:get({GameAdState, '$class'})):isShowingAtLocation(GameAdState, (erlang:get({This, '$class'})):getLocation(This)) of
                true ->
                erlang:put({This, offsetY}, (-54));
                false ->
                erlang:put({This, offsetY}, 0)
            end,
            case ((fun(Target_N68613) -> (erlang:get({Target_N68613, '$class'})):getSize(Target_N68613) end)(erlang:get({This, gameNotification})) > 0) of
                true ->
                (erlang:get({This, '$class'})):setAndRemove(This);
                false ->
                case ((fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):getSize(Target_N68644) end)(erlang:get({This, permanentGameNotification})) > 0) of
                true ->
                (erlang:get({This, '$class'})):setNextUnremoveable(This);
                false ->
                erlang:put({This, string}, erlang:get({This, 'EMPTY_STRING'}))
            end
            end;
            false -> ok
        end.

% throws Exception
setAndRemove(This) ->
        erlang:put({This, string}, (fun(Target_N68823) -> (erlang:get({Target_N68823, '$class'})):removeAt(Target_N68823, 0) end)(erlang:get({erlang:get({This, gameNotification}), stringList}))),
        erlang:put({This, processor}, erlang:get({This, setAndRemoveProcessor})).

% throws Exception
setAndRemoveProcess(This) ->
        (erlang:get({This, '$class'})):setX(This, ((((fun(Target_N68961) -> (erlang:get({Target_N68961, '$class'})):getLastWidth(Target_N68961) end)(erlang:get({This, displayInfo})) - erlang:get({This, width}))) bsr 1)),
        (fun(Target_N69004) -> (erlang:get({Target_N69004, '$class'})):setX(Target_N69004, (erlang:get({This, '$class'})):getX(This)) end)(erlang:get({This, point})),
        (fun(Target_N69045) -> (erlang:get({Target_N69045, '$class'})):setY(Target_N69045, (erlang:get({This, '$class'})):getY(This)) end)(erlang:get({This, point})),
        Time = (fun(Target_N69100) -> (erlang:get({Target_N69100, '$class'})):removeAt(Target_N69100, 0) end)(erlang:get({erlang:get({This, gameNotification}), timeList})),
        erlang:put({local, ?MODULE, 'N68927', iTime}, ((erlang:get({Time, '$class'})):intValue(Time) * 1000)),
        case (erlang:get({local, ?MODULE, 'N68927', iTime}) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68927', iTime}, 500);
            false -> ok
        end,
        erlang:put({erlang:get({This, timeDelayHelper}), delay}, erlang:get({local, ?MODULE, 'N68927', iTime})),
        (erlang:get({This, '$class'})):setBasicColorP(This, (fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):removeAt(Target_N69310, 0) end)(erlang:get({erlang:get({This, gameNotification}), colorList}))).

% throws Exception
setNextUnremoveable(This) ->
        Index = (fun(Target_N69403) -> (erlang:get({Target_N69403, '$class'})):getIndex(Target_N69403) end)(erlang:get({This, circularIndexUtil})),
        erlang:put({This, string}, array:get(Index, erlang:get({erlang:get({erlang:get({This, permanentGameNotification}), stringList}), objectArray}))),
        erlang:put({This, processor}, erlang:get({This, nextUnremoveableProcessor})).

% throws Exception
setNextUnremoveableProcess(This) ->
        Index = (fun(Target_N69590) -> (erlang:get({Target_N69590, '$class'})):getIndex(Target_N69590) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setX(This, ((((fun(Target_N69647) -> (erlang:get({Target_N69647, '$class'})):getLastWidth(Target_N69647) end)(erlang:get({This, displayInfo})) - erlang:get({This, width}))) bsr 1)),
        (fun(Target_N69690) -> (erlang:get({Target_N69690, '$class'})):setX(Target_N69690, (erlang:get({This, '$class'})):getX(This)) end)(erlang:get({This, point})),
        (fun(Target_N69731) -> (erlang:get({Target_N69731, '$class'})):setY(Target_N69731, (erlang:get({This, '$class'})):getY(This)) end)(erlang:get({This, point})),
        Time = array:get(Index, erlang:get({erlang:get({erlang:get({This, permanentGameNotification}), timeList}), objectArray})),
        erlang:put({erlang:get({This, timeDelayHelper}), delay}, ((erlang:get({Time, '$class'})):intValue(Time) * 1000)),
        (erlang:get({This, '$class'})):setBasicColorP(This, array:get(Index, erlang:get({erlang:get({erlang:get({This, permanentGameNotification}), colorList}), objectArray}))),
        (fun(Target_N69968) -> (erlang:get({Target_N69968, '$class'})):next(Target_N69968) end)(erlang:get({This, circularIndexUtil})).

clear(This) ->
        (fun(Target_N70020) -> (erlang:get({Target_N70020, '$class'})):clear(Target_N70020) end)(erlang:get({This, gameNotification})),
        (fun(Target_N70043) -> (erlang:get({Target_N70043, '$class'})):clear(Target_N70043) end)(erlang:get({This, permanentGameNotification})).

paint(This, Graphics) ->
        (fun(Target_N70102) -> (erlang:get({Target_N70102, '$class'})):process(Target_N70102, Graphics) end)(erlang:get({This, myFontProcessor})),
        'GameNotificationHud':paintString(This, Graphics, erlang:get({This, string})).

