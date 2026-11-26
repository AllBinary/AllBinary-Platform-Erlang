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
% package org.allbinary.game.midlet
% import java.util.Enumeration
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Displayable
% import javax.microedition.lcdui.NullCanvas
% import javax.microedition.midlet.MIDletStateChangeException
% import org.allbinary.J2MEUtil
% import org.allbinary.TsUtil
% import org.allbinary.business.advertisement.GameAdStateFactory
% import org.allbinary.canvas.FullScreenUtil
% import org.allbinary.canvas.GameStatisticsFactory
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.DebugInterface
% import org.allbinary.game.GameAdState
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameMode
% import org.allbinary.game.GameStrings
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.PlayerTypesFactory
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.GameOptionsForm
% import org.allbinary.game.configuration.GameOptionsFormFactory
% import org.allbinary.game.configuration.InGameFeatures
% import org.allbinary.game.configuration.InGameOptionsForm
% import org.allbinary.game.configuration.InGameOptionsFormFactory
% import org.allbinary.game.configuration.LoadGameForm
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.event.GameFeatureEventHandler
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFormUtil
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.configuration.persistance.GamePersistanceSingleton
% import org.allbinary.game.configuration.persistance.KeyValuePersistance
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.BasicPaintablesCanvas
% import org.allbinary.game.displayable.canvas.DemoCanvas
% import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
% import org.allbinary.game.displayable.canvas.GameEventHandlerUtil
% import org.allbinary.game.displayable.canvas.GameInputMappingCanvas
% import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas
% import org.allbinary.game.displayable.canvas.MenuListener
% import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable
% import org.allbinary.game.input.TextNotificationUtil
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.paint.help.HelpPaintable
% import org.allbinary.game.score.HighScoreCommands
% import org.allbinary.game.score.HighScoreCommandsFactory
% import org.allbinary.game.score.displayable.HighScoreTextBox
% import org.allbinary.game.score.displayable.HighScoreUtil
% import org.allbinary.game.score.displayable.HighScoresCanvas
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.graphics.ResizableListenerHandler
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.ColorChangeEventHandler
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.graphics.displayable.screen.AboutCommandProcessor
% import org.allbinary.graphics.displayable.screen.AboutPaintableFactory
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.graphics.displayable.screen.WebCommandProcessor
% import org.allbinary.input.AllBinarySensorManager
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.ClientInformationFactory
% import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory
% import org.allbinary.logic.system.security.licensing.LockableFeature
% import org.allbinary.logic.system.security.licensing.LockableFeatureFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.midlet.MidletStrings
% import org.allbinary.midlet.ProgressMidlet
% import org.allbinary.thread.NullThread
% import org.allbinary.thread.ThreadFactoryUtil
% import org.allbinary.thread.ThreadUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.EnumerationUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('GameMidlet').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CommandListener
-allbinary_super(['ProgressMidlet']).
-allbinary_implements(['CommandListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProgressMidlet', Function, Arguments).

init_fields(This) ->
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, features}, 'Features':getInstance()),
    erlang:put({This, midletStrings}, 'MidletStrings':getInstance()),
    erlang:put({This, myCommandsFactory}, 'MyCommandsFactory':getInstance()),
    erlang:put({This, gameStrings}, 'GameStrings':getInstance()),
    erlang:put({This, gameAdStateFactory}, 'GameAdStateFactory':getInstance()),
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, 'DISPLAYABLE'}, " Displayable: "),
    erlang:put({This, 'COMMAND_NAME'}, "command Name/Label: "),
    erlang:put({This, 'NO_COMMAND'}, "No Command"),
    erlang:put({This, 'NO_DISPLAYABLE'}, "No Displayable"),
    erlang:put({This, 'COMMAND_ACTION'}, (fun(Target_N68959) -> (erlang:get({Target_N68959, '$class'})):toString(Target_N68959) end)((fun(Target_N68966) -> (erlang:get({Target_N68966, '$class'})):append(Target_N68966, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)((fun(Target_N68973) -> (erlang:get({Target_N68973, '$class'})):append(Target_N68973, "GameMidlet::") end)('StringMaker':new())))),
    erlang:put({This, 'PAUSE_APP_BACKGROUND'}, "pauseAppBackground"),
    erlang:put({This, 'UN_PAUSE_APP_BACKGROUND'}, "unPauseAppBackground"),
    erlang:put({This, aboutCommandProcessor}, 'AboutCommandProcessor':getInstance()),
    erlang:put({This, webCommandProcessor}, 'WebCommandProcessor':getInstance()),
    erlang:put({This, gameMidletStateFactory}, 'GameMidletStateFactory':getInstance()),
    erlang:put({This, gameStartTimeHelper}, 'TimeDelayHelper':new(240)),
    erlang:put({This, fullScreenUtil}, 'FullScreenUtil':getInstance()),
    allbinary_java:init_field(This, debugInterface, undefined),
    erlang:put({This, allbinaryGameCanvasRunnableInterface}, erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))),
    erlang:put({This, thread}, erlang:get(allbinary_java:static_key('NullThread', 'NULL_THREAD'))),
    allbinary_java:init_field(This, loadGameForm, undefined),
    allbinary_java:init_field(This, isFullScreen, false),
    allbinary_java:init_field(This, resized, false),
    erlang:put({This, startedBefore}, false),
    ok.


new(ClientInformationFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInformationFactory),
    This.

'$init'(This, ClientInformationFactory) ->
        'ProgressMidlet':'$init'(This, ClientInformationFactory),
        init_fields(This),
        (fun(Target_N69607) -> (erlang:get({Target_N69607, '$class'})):initWithRange(Target_N69607, 16#291, 6) end)('SmallIntegerSingletonFactory':getInstance()),
        erlang:put({This, loadGameForm}, 'CommandForm':getNullCommandForm()),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):init(ProgressCanvas, This),
        (fun(Target_N69766) -> (erlang:get({Target_N69766, '$class'})):addListenerInterface(Target_N69766, 'ChangedGameFeatureListener':getInstance()) end)('GameFeatureEventHandler':getInstance()),
        (fun(Target_N69813) -> (erlang:get({Target_N69813, '$class'})):clear(Target_N69813) end)('GamePersistanceSingleton':getInstance()),
        erlang:put({This, debugInterface}, 'DebugFactory':getInstance()),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        ok.

% throws Exception
setDemo(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
createGame(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
mediaShutdown(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

stopAll(This) ->
        ok.

pauseApp(This) ->
        (erlang:get({This, '$class'})):pauseAppBackground(This, true),
        GameAdState = (fun(Target_N70246) -> (erlang:get({Target_N70246, '$class'})):getCurrentInstance(Target_N70246) end)(erlang:get({This, gameAdStateFactory})),
        (fun(Target_N70284) -> (erlang:get({Target_N70284, '$class'})):stopAll(Target_N70284) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)).

pauseAppBackground(This, Background) when is_boolean(Background) ->
        (fun(Target_N70348) -> (erlang:get({Target_N70348, '$class'})):putF(Target_N70348, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({This, allbinaryGameCanvasRunnableInterface}) =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (fun(Target_N70498) -> (erlang:get({Target_N70498, '$class'})):pause(Target_N70498) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface}));
            false ->
            (fun(Target_N70447) -> (erlang:get({Target_N70447, '$class'})):putF(Target_N70447, "<<<<<< Null", This, erlang:get({This, 'PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N70528) -> (erlang:get({Target_N70528, '$class'})):shutdown(Target_N70528) end)('AllBinarySensorManager':getInstance());
pauseAppBackground(This, Argument1) ->
    'ProgressMidlet':pauseAppBackground(This, Argument1).

unPauseApp(This) ->
        (erlang:get({This, '$class'})):unPauseAppBackground(This, true),
        GameAdState = (fun(Target_N70641) -> (erlang:get({Target_N70641, '$class'})):getCurrentInstance(Target_N70641) end)(erlang:get({This, gameAdStateFactory})),
        (fun(Target_N70679) -> (erlang:get({Target_N70679, '$class'})):startAll(Target_N70679) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)).

unPauseAppBackground(This, Background) when is_boolean(Background) ->
        (fun(Target_N70732) -> (erlang:get({Target_N70732, '$class'})):putF(Target_N70732, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'UN_PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N70791) -> (erlang:get({Target_N70791, '$class'})):init(Target_N70791) end)('AllBinarySensorManager':getInstance()),
        GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
        case (GameCanvasRunnableInterface =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (erlang:get({GameCanvasRunnableInterface, '$class'})):unPause(GameCanvasRunnableInterface);
            false ->
            (fun(Target_N70905) -> (erlang:get({Target_N70905, '$class'})):putF(Target_N70905, "<<<<<< Null", This, erlang:get({This, 'UN_PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil}))
        end;
unPauseAppBackground(This, Argument1) ->
    'ProgressMidlet':unPauseAppBackground(This, Argument1).

destroyAppInRunnable(This, Unconditional, IsProgress) when is_boolean(Unconditional), is_boolean(IsProgress) ->
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        case IsProgress of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (erlang:get({This, '$class'})):commandAction(This, erlang:get({erlang:get({This, myCommandsFactory}), 'SET_DISPLAYABLE'}), ProgressCanvas);
            false -> ok
        end,
        (erlang:get({This, '$class'})):destroyApp(This, Unconditional),
        case IsProgress of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):'end'(ProgressCanvas);
            false -> ok
        end;
destroyAppInRunnable(This, Argument1, Argument2) ->
    'ProgressMidlet':destroyAppInRunnable(This, Argument1, Argument2).

destroyApp(This, Unconditional) when is_boolean(Unconditional) ->
        METHOD_NAME = "GameMidlet::destroyApp",
        try
            'PreLogUtil':put((fun(Target_N71347) -> (erlang:get({Target_N71347, '$class'})):toString(Target_N71347) end)('GameStatisticsFactory':getInstance()), This, METHOD_NAME),
            GameAdState = (fun(Target_N71403) -> (erlang:get({Target_N71403, '$class'})):getCurrentInstance(Target_N71403) end)(erlang:get({This, gameAdStateFactory})),
            (fun(Target_N71445) -> (erlang:get({Target_N71445, '$class'})):stopAll(Target_N71445) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)),
            case (not (erlang:get({This, '$class'})):isDestroyed(This)) of
                true ->
                (erlang:get({This, '$class'})):stopGameCanvasRunnableInterface(This),
                (erlang:get({This, '$class'})):setGameCanvasRunnableInterface(This, erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))),
                (erlang:get({This, '$class'})):mediaShutdown(This);
                false ->
                (fun(Target_N71497) -> (erlang:get({Target_N71497, '$class'})):putF(Target_N71497, "Midlet Managment Error: Midlet Should Only Be Destroyed Once", This, METHOD_NAME) end)(erlang:get({This, logUtil}))
            end,
            'ProgressMidlet':destroyApp(This, true),
            'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'END'}), This, METHOD_NAME)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71707) -> (erlang:get({Target_N71707, '$class'})):put(Target_N71707, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N71793) -> (erlang:get({Target_N71793, '$class'})):putF(Target_N71793, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, METHOD_NAME) end)(erlang:get({This, logUtil}));
destroyApp(This, Argument1) ->
    'ProgressMidlet':destroyApp(This, Argument1).

% throws MIDletStateChangeException
startApp(This) ->
        try
            GameAdState = (fun(Target_N71924) -> (erlang:get({Target_N71924, '$class'})):getCurrentInstance(Target_N71924) end)(erlang:get({This, gameAdStateFactory})),
            (fun(Target_N71962) -> (erlang:get({Target_N71962, '$class'})):startAll(Target_N71962) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)),
            START_APP = "startApp",
            (fun(Target_N72028) -> (erlang:get({Target_N72028, '$class'})):putF(Target_N72028, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, START_APP) end)(erlang:get({This, logUtil})),
            GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
            case (GameCanvasRunnableInterface =:= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
                true ->
                (fun(Target_N72327) -> (erlang:get({Target_N72327, '$class'})):setCurrentGameState(Target_N72327, erlang:get({erlang:get({This, gameStateFactory}), 'NO_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory})),
                (erlang:get({This, '$class'})):setDemo(This);
                false ->
                (fun(Target_N72170) -> (erlang:get({Target_N72170, '$class'})):putF(Target_N72170, "GameCanvasRunnableInterface is available", This, START_APP) end)(erlang:get({This, logUtil})),
                case (GameCanvasRunnableInterface =:= (erlang:get({This, '$class'})):getCurrentDisplayable(This)) of
                    true ->
                    (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                    false ->
                    (fun(Target_N72243) -> (erlang:get({Target_N72243, '$class'})):putF(Target_N72243, "GameCanvasRunnableInterface is not current displayable", This, START_APP) end)(erlang:get({This, logUtil}))
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72406) -> (erlang:get({Target_N72406, '$class'})):put(Target_N72406, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "startApp", E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):destroyApp(This, false),
            (erlang:get({This, '$class'})):notifyDestroyed(This)
        end.

commandAction(This, Command, Displayable) ->
        try
            erlang:put({local, ?MODULE, 'N72565', displayableAsString}, erlang:get({This, 'NO_DISPLAYABLE'})),
            case (Displayable =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', displayableAsString}, (erlang:get({Displayable, '$class'})):toString(Displayable));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N72565', label}, erlang:get({This, 'NO_COMMAND'})),
            case (Command =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', label}, (erlang:get({Command, '$class'})):getLabel(Command));
                false -> ok
            end,
            'PreLogUtil':put((fun(Target_N72797) -> (erlang:get({Target_N72797, '$class'})):toString(Target_N72797) end)((fun(Target_N72804) -> (erlang:get({Target_N72804, '$class'})):append(Target_N72804, erlang:get({local, ?MODULE, 'N72565', displayableAsString})) end)((fun(Target_N72811) -> (erlang:get({Target_N72811, '$class'})):append(Target_N72811, erlang:get({This, 'DISPLAYABLE'})) end)((fun(Target_N72818) -> (erlang:get({Target_N72818, '$class'})):append(Target_N72818, erlang:get({local, ?MODULE, 'N72565', label})) end)((fun(Target_N72825) -> (erlang:get({Target_N72825, '$class'})):append(Target_N72825, erlang:get({This, 'COMMAND_NAME'})) end)('StringMaker':new()))))), This, erlang:get({This, 'COMMAND_ACTION'})),
            GameCommandsFactory = 'GameCommandsFactory':getInstance(),
            AllbinaryGameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
            GameCanvasRunnableInterface = AllbinaryGameCanvasRunnableInterface,
            case (Command =:= erlang:get({GameCommandsFactory, 'SHOW_GAME_CANVAS'})) of
                true ->
                case (((fun(Target_N80441) -> (erlang:get({Target_N80441, '$class'})):getCurrent(Target_N80441) end)((erlang:get({This, '$class'})):getDisplay(This)) =/= GameCanvasRunnableInterface) andalso ((erlang:get({AllbinaryGameCanvasRunnableInterface, '$class'})):getType(AllbinaryGameCanvasRunnableInterface) =/= (fun(Target_N80489) -> (erlang:get({Target_N80489, '$class'})):getType(Target_N80489) end)(erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))))) of
                    true ->
                    (erlang:get({This, '$class'})):setDisplay(This, GameCanvasRunnableInterface);
                    false -> ok
                end,
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', menuListener}, Displayable),
                (fun(Target_N80345) -> (erlang:get({Target_N80345, '$class'})):close(Target_N80345) end)(erlang:get({local, ?MODULE, 'N72565', menuListener})),
                (erlang:get({This, '$class'})):setDisplay(This, GameCanvasRunnableInterface),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'EXIT_COMMAND'})) of
                true ->
                case ((fun(Target_N80128) -> (erlang:get({Target_N80128, '$class'})):size(Target_N80128) end)((fun(Target_N80135) -> (erlang:get({Target_N80135, '$class'})):getEventListenerInterfaceListP(Target_N80135) end)('GameMidletEventHandler':getInstance())) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):exitProgress(This, true);
                    false -> ok
                end,
                (fun(Target_N80202) -> (erlang:get({Target_N80202, '$class'})):fireEvent(Target_N80202, 'DemoGameMidletEvent':new(This, erlang:get({'DemoGameMidletStateFactory':getInstance(), 'NONE'}))) end)('GameMidletEventHandler':getInstance());
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'EXIT_WITHOUT_PROGRESS_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):exitProgress(This, false);
                false ->
                case (((Command =:= erlang:get({GameCommandsFactory, 'START_COMMAND'})) orelse (Command =:= erlang:get({GameCommandsFactory, 'RESTART_COMMAND'}))) orelse (Command =:= erlang:get({GameCommandsFactory, 'CONTINUE_COMMAND'}))) of
                true ->
                case (((fun(Target_N79663) -> (erlang:get({Target_N79663, '$class'})):getCurrentGameState(Target_N79663) end)(erlang:get({This, gameMidletStateFactory})) =/= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) orelse (Command =:= erlang:get({GameCommandsFactory, 'RESTART_COMMAND'}))) of
                    true ->
                    case (fun(Target_N79791) -> (erlang:get({Target_N79791, '$class'})):isTimeTNT(Target_N79791) end)(erlang:get({This, gameStartTimeHelper})) of
                        true ->
                        case ((Command =:= erlang:get({GameCommandsFactory, 'START_COMMAND'})) andalso (erlang:get({This, '$class'})):isDemoLoading(This)) of
                            true ->
                            (fun(Target_N80021) -> (erlang:get({Target_N80021, '$class'})):putF(Target_N80021, "Trying to Start Game Before Loading Complete", This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}));
                            false ->
                            erlang:put({This, startedBefore}, true),
                            (erlang:get({This, '$class'})):createGame(This),
                            (fun(Target_N79969) -> (erlang:get({Target_N79969, '$class'})):setCurrentGameState(Target_N79969, erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory}))
                        end;
                        false ->
                        (fun(Target_N79818) -> (erlang:get({Target_N79818, '$class'})):putF(Target_N79818, "Starting Game Too Often", This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                    end;
                    false ->
                    (fun(Target_N79740) -> (erlang:get({Target_N79740, '$class'})):putF(Target_N79740, "Already in playing state", This, erlang:get({This, 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'BUY_COMMAND'})) of
                true ->
                InApplicationPurchaseFactory = 'InApplicationPurchaseFactory':getInstance(),
                List = (fun(Target_N79389) -> (erlang:get({Target_N79389, '$class'})):getList(Target_N79389) end)('LockableFeatureFactory':getInstance()),
                LockableFeature = (erlang:get({List, '$class'})):get(List, 0),
                case (((erlang:get({List, '$class'})):size(List) > 0) andalso (not (erlang:get({InApplicationPurchaseFactory, '$class'})):isPurchased(InApplicationPurchaseFactory, LockableFeature))) of
                    true ->
                    (erlang:get({InApplicationPurchaseFactory, '$class'})):purchase(InApplicationPurchaseFactory, LockableFeature);
                    false ->
                    (fun(Target_N79571) -> (erlang:get({Target_N79571, '$class'})):fireSuccess(Target_N79571, "Already Purchased") end)('TextNotificationUtil':getInstance())
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})) of
                true ->
                case (fun(Target_N79105) -> (erlang:get({Target_N79105, '$class'})):isTimeTNT(Target_N79105) end)(erlang:get({This, gameStartTimeHelper})) of
                    true ->
                    case allbinary_java:instance_of(Displayable, 'HighScoreTextBox') of
                        true ->
                        erlang:put({local, ?MODULE, 'N72565', menuListener}, Displayable),
                        (fun(Target_N79218) -> (erlang:get({Target_N79218, '$class'})):close(Target_N79218) end)(erlang:get({local, ?MODULE, 'N72565', menuListener}));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):stopGameCanvasRunnableInterface(This),
                    (fun(Target_N79260) -> (erlang:get({Target_N79260, '$class'})):setCurrentGameState(Target_N79260, erlang:get({erlang:get({This, gameStateFactory}), 'NO_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory})),
                    (erlang:get({This, '$class'})):setDemo(This);
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({erlang:get({This, myCommandsFactory}), 'RESUME_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({erlang:get({This, myCommandsFactory}), 'PAUSE_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({erlang:get({This, myCommandsFactory}), 'SET_DISPLAYABLE'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                (erlang:get({This, '$class'})):setDisplay(This, Displayable);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                erlang:put({local, ?MODULE, 'N72565', menuListener}, Displayable),
                (fun(Target_N78935) -> (erlang:get({Target_N78935, '$class'})):open(Target_N78935) end)(erlang:get({local, ?MODULE, 'N72565', menuListener})),
                (erlang:get({This, '$class'})):setDisplay(This, Displayable);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'START_TRACE'})) of
                true ->
                (fun(Target_N78692) -> (erlang:get({Target_N78692, '$class'})):start(Target_N78692) end)(erlang:get({This, debugInterface})),
                erlang:put({local, ?MODULE, 'N72565', gameCanvas}, AllbinaryGameCanvasRunnableInterface),
                (fun(Target_N78769) -> (erlang:get({Target_N78769, '$class'})):addCommand(Target_N78769, erlang:get({GameCommandsFactory, 'STOP_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72565', gameCanvas})),
                (fun(Target_N78808) -> (erlang:get({Target_N78808, '$class'})):removeCommand(Target_N78808, erlang:get({GameCommandsFactory, 'START_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72565', gameCanvas}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'STOP_TRACE'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                (fun(Target_N78507) -> (erlang:get({Target_N78507, '$class'})):stop(Target_N78507) end)(erlang:get({This, debugInterface})),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false),
                erlang:put({local, ?MODULE, 'N72565', gameCanvas}, AllbinaryGameCanvasRunnableInterface),
                (fun(Target_N78606) -> (erlang:get({Target_N78606, '$class'})):addCommand(Target_N78606, erlang:get({GameCommandsFactory, 'START_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72565', gameCanvas})),
                (fun(Target_N78645) -> (erlang:get({Target_N78645, '$class'})):removeCommand(Target_N78645, erlang:get({GameCommandsFactory, 'STOP_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72565', gameCanvas}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DEFAULT_OPTIONS'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72565', tempDisplayable}), 'GameOptionsForm') of
                    true ->
                    (fun(Target_N78423) -> (erlang:get({Target_N78423, '$class'})):setDefault(Target_N78423, erlang:get({local, ?MODULE, 'N72565', tempDisplayable})) end)('GameFeatureFormUtil':getInstance());
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'DISPLAY'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72565', tempDisplayable}), 'GameInputMappingCanvas') of
                    true ->
                    erlang:put({local, ?MODULE, 'N72565', gameInputMappingCanvas}, erlang:get({local, ?MODULE, 'N72565', tempDisplayable})),
                    (fun(Target_N78277) -> (erlang:get({Target_N78277, '$class'})):update(Target_N78277) end)(erlang:get({local, ?MODULE, 'N72565', gameInputMappingCanvas}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getInputMappingInstructionsCanvas(This));
                false ->
                case (fun(Target_N73613) -> (erlang:get({Target_N73613, '$class'})):isHighScoreCommand(Target_N73613, Command) end)('HighScoreCommandsFactory':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72565', tempDisplayable}), 'HighScoresCanvas') of
                    true ->
                    HighScoresCanvas = erlang:get({local, ?MODULE, 'N72565', tempDisplayable}),
                    (erlang:get({HighScoresCanvas, '$class'})):updateCommand(HighScoresCanvas, Command);
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({'HighScoreCommands':getInstance(), 'DISPLAY'})) of
                true ->
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):createHighScoresCanvas(This));
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'CLOSE'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', menuListener}, Displayable),
                (fun(Target_N77863) -> (erlang:get({Target_N77863, '$class'})):close(Target_N77863) end)(erlang:get({local, ?MODULE, 'N72565', menuListener})),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY')), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS')));
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY'))) of
                true ->
                case 'J2MEUtil':isHTML() of
                    true ->
                    (erlang:get({This, '$class'})):pauseAppBackground(This, false);
                    false -> ok
                end,
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getInputMappingCanvas(This));
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DEFAULT'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72565', tempDisplayable}), 'GameInputMappingCanvas') of
                    true ->
                    erlang:put({local, ?MODULE, 'N72565', gameInputMappingCanvas}, erlang:get({local, ?MODULE, 'N72565', tempDisplayable})),
                    (fun(Target_N77668) -> (erlang:get({Target_N77668, '$class'})):setDefault(Target_N77668) end)(erlang:get({local, ?MODULE, 'N72565', gameInputMappingCanvas}));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DISPLAY'))) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "In Game Options"),
                erlang:put({local, ?MODULE, 'N72565', layerManager}, (erlang:get({This, '$class'})):createGameLayerManager(This)),
                InGameOptionsFormFactory = 'InGameOptionsFormFactory':getInstance(),
                (erlang:get({InGameOptionsFormFactory, '$class'})):init(InGameOptionsFormFactory, This, 'InGameFeatures':new(), "Options In Game", (fun(Target_N77382) -> (erlang:get({Target_N77382, '$class'})):getBackgroundBasicColor(Target_N77382) end)(erlang:get({local, ?MODULE, 'N72565', layerManager})), (fun(Target_N77398) -> (erlang:get({Target_N77398, '$class'})):getForegroundBasicColor(Target_N77398) end)(erlang:get({local, ?MODULE, 'N72565', layerManager}))),
                erlang:put({local, ?MODULE, 'N72565', inGameOptionsForm}, (erlang:get({InGameOptionsFormFactory, '$class'})):get(InGameOptionsFormFactory)),
                (fun(Target_N77470) -> (erlang:get({Target_N77470, '$class'})):setItemStateListener(Target_N77470, AllbinaryGameCanvasRunnableInterface) end)(erlang:get({local, ?MODULE, 'N72565', inGameOptionsForm})),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), erlang:get({local, ?MODULE, 'N72565', inGameOptionsForm}));
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DEFAULT'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', inGameOptionsForm}, (fun(Target_N77049) -> (erlang:get({Target_N77049, '$class'})):get(Target_N77049) end)('InGameOptionsFormFactory':getInstance())),
                (fun(Target_N77101) -> (erlang:get({Target_N77101, '$class'})):setDefault(Target_N77101, erlang:get({local, ?MODULE, 'N72565', inGameOptionsForm})) end)('GameFeatureFormUtil':getInstance());
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DISPLAY_OPTIONS'})) of
                true ->
                'AllBinaryMediaManager':setMuted(true),
                (erlang:get({This, '$class'})):stopAll(This),
                erlang:put({local, ?MODULE, 'N72565', mainFeatureFactory}, 'MainFeatureFactory':getInstance()),
                erlang:put({This, isFullScreen}, (fun(Target_N76874) -> (erlang:get({Target_N76874, '$class'})):isFeature(Target_N76874, erlang:get({erlang:get({local, ?MODULE, 'N72565', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}))),
                (fun(Target_N76917) -> (erlang:get({Target_N76917, '$class'})):fireEvent(Target_N76917, true) end)('ResizableListenerHandler':getInstance()),
                (erlang:get({This, '$class'})):setResized(This, false),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getGameOptionsForm(This));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'CLOSE_OPTIONS'})) of
                true ->
                (fun(Target_N76291) -> (erlang:get({Target_N76291, '$class'})):fireEvent(Target_N76291, false) end)('ResizableListenerHandler':getInstance()),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'}), Displayable),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Close isFullScreen/change: "),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, erlang:get({This, isFullScreen})),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (fun(Target_N76496) -> (erlang:get({Target_N76496, '$class'})):isScreenChange(Target_N76496, erlang:get({This, isFullScreen})) end)(erlang:get({This, fullScreenUtil}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isResized: "),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isResized(This)),
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'COMMAND_ACTION'})),
                case ((erlang:get({This, '$class'})):isResized(This) orelse (fun(Target_N76664) -> (erlang:get({Target_N76664, '$class'})):isScreenChange(Target_N76664, erlang:get({This, isFullScreen})) end)(erlang:get({This, fullScreenUtil}))) of
                    true ->
                    (erlang:get({This, '$class'})):updateFullScreen(This);
                    false -> ok
                end,
                'AllBinaryMediaManager':setMuted(false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DISPLAY_LOAD_FORM'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                erlang:put({local, ?MODULE, 'N72565', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                (fun(Target_N75994) -> (erlang:get({Target_N75994, '$class'})):clear(Target_N75994) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                (fun(Target_N76014) -> (erlang:get({Target_N76014, '$class'})):loadAll(Target_N76014, erlang:get({This, abeClientInformation})) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                case ((erlang:get({This, '$class'})):getLoadGameForm(This) =:= 'CommandForm':getNullCommandForm()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72565', layerManager}, (erlang:get({This, '$class'})):createGameLayerManager(This)),
                    (erlang:get({This, '$class'})):setLoadGameForm(This, 'LoadGameForm':new(This, "Load Game", (fun(Target_N76195) -> (erlang:get({Target_N76195, '$class'})):getBackgroundBasicColor(Target_N76195) end)(erlang:get({local, ?MODULE, 'N72565', layerManager})), (fun(Target_N76211) -> (erlang:get({Target_N76211, '$class'})):getForegroundBasicColor(Target_N76211) end)(erlang:get({local, ?MODULE, 'N72565', layerManager}))));
                    false ->
                    (fun(Target_N76088) -> (erlang:get({Target_N76088, '$class'})):update(Target_N76088) end)((erlang:get({This, '$class'})):getLoadGameForm(This))
                end,
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getLoadGameForm(This));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'LOAD_FILE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', loadGameForm}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                erlang:put({local, ?MODULE, 'N72565', index}, (fun(Target_N75518) -> (erlang:get({Target_N75518, '$class'})):getSelectedId(Target_N75518) end)(erlang:get({local, ?MODULE, 'N72565', loadGameForm}))),
                case (erlang:get({local, ?MODULE, 'N72565', index}) =/= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72565', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                    (erlang:get({This, '$class'})):setStartStateHashtable(This, (fun(Target_N75641) -> (erlang:get({Target_N75641, '$class'})):get(Target_N75641, erlang:get({local, ?MODULE, 'N72565', index})) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance}))),
                    erlang:put({local, ?MODULE, 'N72565', menuListener}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                    (fun(Target_N75719) -> (erlang:get({Target_N75719, '$class'})):close(Target_N75719) end)(erlang:get({local, ?MODULE, 'N72565', menuListener})),
                    'PreLogUtil':put((fun(Target_N75756) -> (erlang:get({Target_N75756, '$class'})):toString(Target_N75756) end)('BasicMotionGesturesHandler':getInstance()), This, erlang:get({This, 'COMMAND_ACTION'})),
                    (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'START_COMMAND'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))),
                    'PreLogUtil':put((fun(Target_N75867) -> (erlang:get({Target_N75867, '$class'})):toString(Target_N75867) end)('BasicMotionGesturesHandler':getInstance()), This, erlang:get({This, 'COMMAND_ACTION'}));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DELETE_FILE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', loadGameForm}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                erlang:put({local, ?MODULE, 'N72565', index}, (fun(Target_N75201) -> (erlang:get({Target_N75201, '$class'})):getSelectedText(Target_N75201) end)(erlang:get({local, ?MODULE, 'N72565', loadGameForm}))),
                case (erlang:get({local, ?MODULE, 'N72565', index}) =/= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72565', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                    (fun(Target_N75312) -> (erlang:get({Target_N75312, '$class'})):delete(Target_N75312, erlang:get({This, abeClientInformation}), erlang:get({local, ?MODULE, 'N72565', index})) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                    (fun(Target_N75354) -> (erlang:get({Target_N75354, '$class'})):clear(Target_N75354) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                    (fun(Target_N75374) -> (erlang:get({Target_N75374, '$class'})):loadAllSize(Target_N75374, erlang:get({This, abeClientInformation}), 1) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                    (fun(Target_N75412) -> (erlang:get({Target_N75412, '$class'})):update(Target_N75412) end)((erlang:get({This, '$class'})):getLoadGameForm(This));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'SAVE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                (fun(Target_N75042) -> (erlang:get({Target_N75042, '$class'})):save(Target_N75042, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getCurrentStateHashtable(This)) end)(erlang:get({local, ?MODULE, 'N72565', keyValuePersistance})),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'))) of
                true ->
                (fun(Target_N74731) -> (erlang:get({Target_N74731, '$class'})):putF(Target_N74731, "Submitted Score", This, erlang:get({This, 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil})),
                case allbinary_java:instance_of(Displayable, 'HighScoreTextBox') of
                    true ->
                    HighScoreTextBox = Displayable,
                    erlang:put({HighScoreTextBox, submitted}, true);
                    false -> ok
                end,
                (erlang:get({AllbinaryGameCanvasRunnableInterface, '$class'})):setHighScoreSubmitted(AllbinaryGameCanvasRunnableInterface, true),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'}), Displayable);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DISPLAY_ABOUT'})) of
                true ->
                (fun(Target_N74667) -> (erlang:get({Target_N74667, '$class'})):process(Target_N74667, This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getAboutCanvas(This)) end)(erlang:get({This, aboutCommandProcessor}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'OPEN_WEB_URL'})) of
                true ->
                (fun(Target_N74598) -> (erlang:get({Target_N74598, '$class'})):process(Target_N74598, This, erlang:get({GameCommandsFactory, 'OPEN_WEB_URL'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) end)(erlang:get({This, webCommandProcessor}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'TOGGLE_KEYBOARD'})) of
                true ->
                VirtualKeyboardEventHandler = 'VirtualKeyboardEventHandler':getInstance(),
                (erlang:get({VirtualKeyboardEventHandler, '$class'})):fireEvent(VirtualKeyboardEventHandler, erlang:get({VirtualKeyboardEventHandler, 'SHOW_EVENT'}));
                false ->
                case ((fun(Target_N74175) -> (erlang:get({Target_N74175, '$class'})):compareTo(Target_N74175, (erlang:get({Command, '$class'})):getLabel(Command), (fun(Target_N74211) -> (erlang:get({Target_N74211, '$class'})):getLabel(Target_N74211) end)(erlang:get({GameCommandsFactory, 'TOGGLE_FULLSCREEN'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N72565', mainFeatureFactory}, 'MainFeatureFactory':getInstance()),
                IsFullScreen = (fun(Target_N74315) -> (erlang:get({Target_N74315, '$class'})):isFeature(Target_N74315, erlang:get({erlang:get({local, ?MODULE, 'N72565', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features})),
                case IsFullScreen of
                    true ->
                    (fun(Target_N74433) -> (erlang:get({Target_N74433, '$class'})):removeDefault(Target_N74433, erlang:get({erlang:get({local, ?MODULE, 'N72565', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}));
                    false ->
                    (fun(Target_N74384) -> (erlang:get({Target_N74384, '$class'})):addDefault(Target_N74384, erlang:get({erlang:get({local, ?MODULE, 'N72565', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}))
                end,
                (erlang:get({This, '$class'})):updateFullScreen(This);
                false -> ok
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N80605) -> (erlang:get({Target_N80605, '$class'})):put(Target_N80605, (fun(Target_N80625) -> (erlang:get({Target_N80625, '$class'})):toString(Target_N80625) end)((fun(Target_N80632) -> (erlang:get({Target_N80632, '$class'})):append(Target_N80632, (erlang:get({Command, '$class'})):getLabel(Command)) end)((fun(Target_N80639) -> (erlang:get({Target_N80639, '$class'})):append(Target_N80639, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'}), E) end)(erlang:get({This, logUtil})),
            case (Command =/= erlang:get({'GameCommandsFactory':getInstance(), 'EXIT_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):exitProgress(This, false);
                false -> ok
            end
        end.

updateFullScreen(This) ->
        MainFeatureFactory = 'MainFeatureFactory':getInstance(),
        IsFullScreen = (fun(Target_N80986) -> (erlang:get({Target_N80986, '$class'})):isFeature(Target_N80986, erlang:get({MainFeatureFactory, 'FULL_SCREEN'})) end)(erlang:get({This, features})),
        Displayable = (fun(Target_N81054) -> (erlang:get({Target_N81054, '$class'})):getCurrent(Target_N81054) end)((erlang:get({This, '$class'})):getDisplay(This)),
        case allbinary_java:instance_of(Displayable, 'Canvas') of
            true ->
            Canvas = Displayable,
            (erlang:get({Canvas, '$class'})):setFullScreenMode(Canvas, IsFullScreen);
            false -> ok
        end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
getInputMappingInstructionsCanvas(This) ->
        'GameInputMappingInstructionsCanvas':new(This, (erlang:get({This, '$class'})):createGameLayerManager(This)).

% throws Exception
getInputMappingCanvas(This) ->
        'GameInputMappingCanvas':new(erlang:get({This, abeClientInformation}), This, (erlang:get({This, '$class'})):createGameLayerManager(This), (erlang:get({This, '$class'})):getHelpPaintable(This)).

% throws Exception
getAboutCanvas(This) ->
        'BasicPaintablesCanvas':new(This, erlang:get({'CanvasStrings':getInstance(), 'ABOUT'}), (erlang:get({This, '$class'})):createGameLayerManager(This), erlang:get({'AboutPaintableFactory':getInstance(), paintableArray})).

% throws Exception
getHelpPaintable(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
createHighScoresCanvas(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
startGameCanvasRunnableInterface(This) ->
        ThreadFactoryUtil = 'ThreadFactoryUtil':getInstance(),
        erlang:put({This, thread}, (erlang:get({ThreadFactoryUtil, '$class'})):getInstanceGameCanvasRunnable(ThreadFactoryUtil, erlang:get({This, allbinaryGameCanvasRunnableInterface}))),
        (fun(Target_N81913) -> (erlang:get({Target_N81913, '$class'})):putF(Target_N81913, (fun(Target_N81933) -> (erlang:get({Target_N81933, '$class'})):toString(Target_N81933) end)((fun(Target_N81940) -> (erlang:get({Target_N81940, '$class'})):appendint(Target_N81940, trunc((fun(Target_N81976) -> (erlang:get({Target_N81976, '$class'})):getPriority(Target_N81976) end)(erlang:get({This, thread})))) end)((fun(Target_N81947) -> (erlang:get({Target_N81947, '$class'})):append(Target_N81947, "Thread Priority: ") end)('StringMaker':new()))), This, "startGameCanvasRunnableInterface") end)(erlang:get({This, logUtil})),
        (fun(Target_N82011) -> (erlang:get({Target_N82011, '$class'})):setThread(Target_N82011, erlang:get({This, thread})) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface})),
        (erlang:get({ThreadFactoryUtil, '$class'})):start(ThreadFactoryUtil, erlang:get({This, thread})).

% throws Exception
stopGameCanvasRunnableInterface(This) ->
        (fun(Target_N82122) -> (erlang:get({Target_N82122, '$class'})):putF(Target_N82122, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N82189) -> (erlang:get({Target_N82189, '$class'})):removeAllListeners(Target_N82189) end)('GameNotificationEventHandler':getInstance()),
        (fun(Target_N82217) -> (erlang:get({Target_N82217, '$class'})):removeAllListeners(Target_N82217) end)('ColorChangeEventHandler':getInstance()),
        'GameEventHandlerUtil':removeAllListeners(),
        GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
        case (GameCanvasRunnableInterface =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (fun(Target_N82410) -> (erlang:get({Target_N82410, '$class'})):putF(Target_N82410, (fun(Target_N82430) -> (erlang:get({Target_N82430, '$class'})):toString(Target_N82430) end)((fun(Target_N82437) -> (erlang:get({Target_N82437, '$class'})):append(Target_N82437, (erlang:get({GameCanvasRunnableInterface, '$class'})):toString(GameCanvasRunnableInterface)) end)((fun(Target_N82444) -> (erlang:get({Target_N82444, '$class'})):append(Target_N82444, "Set Running False: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})),
            (erlang:get({GameCanvasRunnableInterface, '$class'})):setRunning(GameCanvasRunnableInterface, false);
            false ->
            (fun(Target_N82351) -> (erlang:get({Target_N82351, '$class'})):putF(Target_N82351, "StopGame - Could Not Stop", This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N82550) -> (erlang:get({Target_N82550, '$class'})):join(Target_N82550, erlang:get({This, thread})) end)('ThreadUtil':getInstance()),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        case (fun(Target_N82646) -> (erlang:get({Target_N82646, '$class'})):isFeature(Target_N82646, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ALL'})) end)(erlang:get({This, features})) of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Stopped Game Runnable");
            false ->
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Stopped Main Runnable")
        end,
        (fun(Target_N82772) -> (erlang:get({Target_N82772, '$class'})):putF(Target_N82772, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})).

getGameCanvasRunnableInterface(This) ->
        erlang:get({This, allbinaryGameCanvasRunnableInterface}).

setGameCanvasRunnableInterface(This, GameCanvasRunnableInterface) ->
        erlang:put({This, allbinaryGameCanvasRunnableInterface}, GameCanvasRunnableInterface).

createGameLayerManager(This) ->
        GameInfo = 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'SINGLE_PLAYER'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 1, 1),
        'AllBinaryGameLayerManager':new(erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'}), GameInfo).

getGameOptionsForm(This) ->
        LayerManager = (erlang:get({This, '$class'})):createGameLayerManager(This),
        (fun(Target_N83265) -> (erlang:get({Target_N83265, '$class'})):init(Target_N83265, This, "Game Options", (erlang:get({LayerManager, '$class'})):getBackgroundBasicColor(LayerManager), (erlang:get({LayerManager, '$class'})):getForegroundBasicColor(LayerManager)) end)('GameOptionsFormFactory':getInstance()).

% throws Exception
save(This) ->
        (fun(Target_N83369) -> (erlang:get({Target_N83369, '$class'})):putF(Target_N83369, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
        Hashtable = (erlang:get({This, '$class'})):getCurrentStateHashtable(This),
        (fun(Target_N83500) -> (erlang:get({Target_N83500, '$class'})):save(Target_N83500, erlang:get({This, abeClientInformation}), Hashtable) end)('GamePersistanceSingleton':getInstance()).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N83586) -> (erlang:get({Target_N83586, '$class'})):putF(Target_N83586, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        Hashtable = (fun(Target_N83653) -> (erlang:get({Target_N83653, '$class'})):createHashtable(Target_N83653) end)('StdUtil':getInstance()),
        case (erlang:get({This, allbinaryGameCanvasRunnableInterface}) =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            CurrentHashtable = (fun(Target_N83770) -> (erlang:get({Target_N83770, '$class'})):getCurrentStateHashtable(Target_N83770) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface})),
            Enumeration = (erlang:get({CurrentHashtable, '$class'})):keys(CurrentHashtable),
            erlang:put({local, ?MODULE, 'N83575', key}, undefined),
            (fun Loop() -> case (fun(Target_N84016) -> (erlang:get({Target_N84016, '$class'})):hasMoreElements(Target_N84016, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
                erlang:put({local, ?MODULE, 'N83575', key}, (fun(Target_N83924) -> (erlang:get({Target_N83924, '$class'})):nextElement(Target_N83924, Enumeration) end)(erlang:get({This, enumerationUtil}))),
                (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({local, ?MODULE, 'N83575', key}), (erlang:get({CurrentHashtable, '$class'})):get(CurrentHashtable, erlang:get({local, ?MODULE, 'N83575', key}))),
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        Hashtable.

setLoadGameForm(This, LoadGameForm) ->
        erlang:put({This, loadGameForm}, LoadGameForm).

getLoadGameForm(This) ->
        erlang:get({This, loadGameForm}).

setResized(This, Resized) when is_boolean(Resized) ->
        erlang:put({This, resized}, Resized);
setResized(This, Argument1) ->
    'ProgressMidlet':setResized(This, Argument1).

isResized(This) ->
        erlang:get({This, resized}).

isDemoLoading(This) ->
        try
        case erlang:get({This, startedBefore}) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Displayable = (fun(Target_N84453) -> (erlang:get({Target_N84453, '$class'})):getCurrent(Target_N84453) end)((erlang:get({This, '$class'})):getDisplay(This)),
        case allbinary_java:instance_of(Displayable, 'DemoCanvas') of
            true ->
            DemoCanvas = Displayable,
            case (erlang:get({DemoCanvas, '$class'})):isDemoLoading(DemoCanvas) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

