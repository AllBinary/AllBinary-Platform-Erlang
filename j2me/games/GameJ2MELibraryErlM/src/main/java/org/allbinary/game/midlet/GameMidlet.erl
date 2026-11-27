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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({This, 'COMMAND_ACTION'}, (fun(Target_N68960) -> (erlang:get({Target_N68960, '$class'})):toString(Target_N68960) end)((fun(Target_N68967) -> (erlang:get({Target_N68967, '$class'})):append(Target_N68967, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)((fun(Target_N68974) -> (erlang:get({Target_N68974, '$class'})):append(Target_N68974, "GameMidlet::") end)('StringMaker':new())))),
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
        (fun(Target_N69608) -> (erlang:get({Target_N69608, '$class'})):initWithRange(Target_N69608, 16#291, 6) end)('SmallIntegerSingletonFactory':getInstance()),
        erlang:put({This, loadGameForm}, 'CommandForm':getNullCommandForm()),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):init(ProgressCanvas, This),
        (fun(Target_N69767) -> (erlang:get({Target_N69767, '$class'})):addListenerInterface(Target_N69767, 'ChangedGameFeatureListener':getInstance()) end)('GameFeatureEventHandler':getInstance()),
        (fun(Target_N69814) -> (erlang:get({Target_N69814, '$class'})):clear(Target_N69814) end)('GamePersistanceSingleton':getInstance()),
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
        GameAdState = (fun(Target_N70247) -> (erlang:get({Target_N70247, '$class'})):getCurrentInstance(Target_N70247) end)(erlang:get({This, gameAdStateFactory})),
        (fun(Target_N70285) -> (erlang:get({Target_N70285, '$class'})):stopAll(Target_N70285) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)).

pauseAppBackground(This, Background) when is_boolean(Background) ->
        (fun(Target_N70349) -> (erlang:get({Target_N70349, '$class'})):putF(Target_N70349, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({This, allbinaryGameCanvasRunnableInterface}) =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):pause(Target_N70499) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface}));
            false ->
            (fun(Target_N70448) -> (erlang:get({Target_N70448, '$class'})):putF(Target_N70448, "<<<<<< Null", This, erlang:get({This, 'PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N70529) -> (erlang:get({Target_N70529, '$class'})):shutdown(Target_N70529) end)('AllBinarySensorManager':getInstance());
pauseAppBackground(This, Argument1) ->
    'ProgressMidlet':pauseAppBackground(This, Argument1).

unPauseApp(This) ->
        (erlang:get({This, '$class'})):unPauseAppBackground(This, true),
        GameAdState = (fun(Target_N70642) -> (erlang:get({Target_N70642, '$class'})):getCurrentInstance(Target_N70642) end)(erlang:get({This, gameAdStateFactory})),
        (fun(Target_N70680) -> (erlang:get({Target_N70680, '$class'})):startAll(Target_N70680) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)).

unPauseAppBackground(This, Background) when is_boolean(Background) ->
        (fun(Target_N70733) -> (erlang:get({Target_N70733, '$class'})):putF(Target_N70733, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'UN_PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N70792) -> (erlang:get({Target_N70792, '$class'})):init(Target_N70792) end)('AllBinarySensorManager':getInstance()),
        GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
        case (GameCanvasRunnableInterface =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (erlang:get({GameCanvasRunnableInterface, '$class'})):unPause(GameCanvasRunnableInterface);
            false ->
            (fun(Target_N70906) -> (erlang:get({Target_N70906, '$class'})):putF(Target_N70906, "<<<<<< Null", This, erlang:get({This, 'UN_PAUSE_APP_BACKGROUND'})) end)(erlang:get({This, logUtil}))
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
            'PreLogUtil':put((fun(Target_N71348) -> (erlang:get({Target_N71348, '$class'})):toString(Target_N71348) end)('GameStatisticsFactory':getInstance()), This, METHOD_NAME),
            GameAdState = (fun(Target_N71404) -> (erlang:get({Target_N71404, '$class'})):getCurrentInstance(Target_N71404) end)(erlang:get({This, gameAdStateFactory})),
            (fun(Target_N71446) -> (erlang:get({Target_N71446, '$class'})):stopAll(Target_N71446) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)),
            case (not (erlang:get({This, '$class'})):isDestroyed(This)) of
                true ->
                (erlang:get({This, '$class'})):stopGameCanvasRunnableInterface(This),
                (erlang:get({This, '$class'})):setGameCanvasRunnableInterface(This, erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))),
                (erlang:get({This, '$class'})):mediaShutdown(This);
                false ->
                (fun(Target_N71498) -> (erlang:get({Target_N71498, '$class'})):putF(Target_N71498, "Midlet Managment Error: Midlet Should Only Be Destroyed Once", This, METHOD_NAME) end)(erlang:get({This, logUtil}))
            end,
            'ProgressMidlet':destroyApp(This, true),
            'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'END'}), This, METHOD_NAME)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71708) -> (erlang:get({Target_N71708, '$class'})):put(Target_N71708, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N71794) -> (erlang:get({Target_N71794, '$class'})):putF(Target_N71794, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, METHOD_NAME) end)(erlang:get({This, logUtil}));
destroyApp(This, Argument1) ->
    'ProgressMidlet':destroyApp(This, Argument1).

% throws MIDletStateChangeException
startApp(This) ->
        try
            GameAdState = (fun(Target_N71925) -> (erlang:get({Target_N71925, '$class'})):getCurrentInstance(Target_N71925) end)(erlang:get({This, gameAdStateFactory})),
            (fun(Target_N71963) -> (erlang:get({Target_N71963, '$class'})):startAll(Target_N71963) end)((erlang:get({GameAdState, '$class'})):getAdvertisements(GameAdState)),
            START_APP = "startApp",
            (fun(Target_N72029) -> (erlang:get({Target_N72029, '$class'})):putF(Target_N72029, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, START_APP) end)(erlang:get({This, logUtil})),
            GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
            case (GameCanvasRunnableInterface =:= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
                true ->
                (fun(Target_N72328) -> (erlang:get({Target_N72328, '$class'})):setCurrentGameState(Target_N72328, erlang:get({erlang:get({This, gameStateFactory}), 'NO_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory})),
                (erlang:get({This, '$class'})):setDemo(This);
                false ->
                (fun(Target_N72171) -> (erlang:get({Target_N72171, '$class'})):putF(Target_N72171, "GameCanvasRunnableInterface is available", This, START_APP) end)(erlang:get({This, logUtil})),
                case (GameCanvasRunnableInterface =:= (erlang:get({This, '$class'})):getCurrentDisplayable(This)) of
                    true ->
                    (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                    false ->
                    (fun(Target_N72244) -> (erlang:get({Target_N72244, '$class'})):putF(Target_N72244, "GameCanvasRunnableInterface is not current displayable", This, START_APP) end)(erlang:get({This, logUtil}))
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72407) -> (erlang:get({Target_N72407, '$class'})):put(Target_N72407, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "startApp", E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):destroyApp(This, false),
            (erlang:get({This, '$class'})):notifyDestroyed(This)
        end.

commandAction(This, Command, Displayable) ->
        try
            erlang:put({local, ?MODULE, 'N72566', displayableAsString}, erlang:get({This, 'NO_DISPLAYABLE'})),
            case (Displayable =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', displayableAsString}, (erlang:get({Displayable, '$class'})):toString(Displayable));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N72566', label}, erlang:get({This, 'NO_COMMAND'})),
            case (Command =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', label}, (erlang:get({Command, '$class'})):getLabel(Command));
                false -> ok
            end,
            'PreLogUtil':put((fun(Target_N72798) -> (erlang:get({Target_N72798, '$class'})):toString(Target_N72798) end)((fun(Target_N72805) -> (erlang:get({Target_N72805, '$class'})):append(Target_N72805, erlang:get({local, ?MODULE, 'N72566', displayableAsString})) end)((fun(Target_N72812) -> (erlang:get({Target_N72812, '$class'})):append(Target_N72812, erlang:get({This, 'DISPLAYABLE'})) end)((fun(Target_N72819) -> (erlang:get({Target_N72819, '$class'})):append(Target_N72819, erlang:get({local, ?MODULE, 'N72566', label})) end)((fun(Target_N72826) -> (erlang:get({Target_N72826, '$class'})):append(Target_N72826, erlang:get({This, 'COMMAND_NAME'})) end)('StringMaker':new()))))), This, erlang:get({This, 'COMMAND_ACTION'})),
            GameCommandsFactory = 'GameCommandsFactory':getInstance(),
            AllbinaryGameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
            GameCanvasRunnableInterface = AllbinaryGameCanvasRunnableInterface,
            case (Command =:= erlang:get({GameCommandsFactory, 'SHOW_GAME_CANVAS'})) of
                true ->
                case (((fun(Target_N80442) -> (erlang:get({Target_N80442, '$class'})):getCurrent(Target_N80442) end)((erlang:get({This, '$class'})):getDisplay(This)) =/= GameCanvasRunnableInterface) andalso ((erlang:get({AllbinaryGameCanvasRunnableInterface, '$class'})):getType(AllbinaryGameCanvasRunnableInterface) =/= (fun(Target_N80490) -> (erlang:get({Target_N80490, '$class'})):getType(Target_N80490) end)(erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))))) of
                    true ->
                    (erlang:get({This, '$class'})):setDisplay(This, GameCanvasRunnableInterface);
                    false -> ok
                end,
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', menuListener}, Displayable),
                (fun(Target_N80346) -> (erlang:get({Target_N80346, '$class'})):close(Target_N80346) end)(erlang:get({local, ?MODULE, 'N72566', menuListener})),
                (erlang:get({This, '$class'})):setDisplay(This, GameCanvasRunnableInterface),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'EXIT_COMMAND'})) of
                true ->
                case ((fun(Target_N80129) -> (erlang:get({Target_N80129, '$class'})):size(Target_N80129) end)((fun(Target_N80136) -> (erlang:get({Target_N80136, '$class'})):getEventListenerInterfaceListP(Target_N80136) end)('GameMidletEventHandler':getInstance())) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):exitProgress(This, true);
                    false -> ok
                end,
                (fun(Target_N80203) -> (erlang:get({Target_N80203, '$class'})):fireEvent(Target_N80203, 'DemoGameMidletEvent':new(This, erlang:get({'DemoGameMidletStateFactory':getInstance(), 'NONE'}))) end)('GameMidletEventHandler':getInstance());
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'EXIT_WITHOUT_PROGRESS_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):exitProgress(This, false);
                false ->
                case (((Command =:= erlang:get({GameCommandsFactory, 'START_COMMAND'})) orelse (Command =:= erlang:get({GameCommandsFactory, 'RESTART_COMMAND'}))) orelse (Command =:= erlang:get({GameCommandsFactory, 'CONTINUE_COMMAND'}))) of
                true ->
                case (((fun(Target_N79664) -> (erlang:get({Target_N79664, '$class'})):getCurrentGameState(Target_N79664) end)(erlang:get({This, gameMidletStateFactory})) =/= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) orelse (Command =:= erlang:get({GameCommandsFactory, 'RESTART_COMMAND'}))) of
                    true ->
                    case (fun(Target_N79792) -> (erlang:get({Target_N79792, '$class'})):isTimeTNT(Target_N79792) end)(erlang:get({This, gameStartTimeHelper})) of
                        true ->
                        case ((Command =:= erlang:get({GameCommandsFactory, 'START_COMMAND'})) andalso (erlang:get({This, '$class'})):isDemoLoading(This)) of
                            true ->
                            (fun(Target_N80022) -> (erlang:get({Target_N80022, '$class'})):putF(Target_N80022, "Trying to Start Game Before Loading Complete", This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}));
                            false ->
                            erlang:put({This, startedBefore}, true),
                            (erlang:get({This, '$class'})):createGame(This),
                            (fun(Target_N79970) -> (erlang:get({Target_N79970, '$class'})):setCurrentGameState(Target_N79970, erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory}))
                        end;
                        false ->
                        (fun(Target_N79819) -> (erlang:get({Target_N79819, '$class'})):putF(Target_N79819, "Starting Game Too Often", This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                    end;
                    false ->
                    (fun(Target_N79741) -> (erlang:get({Target_N79741, '$class'})):putF(Target_N79741, "Already in playing state", This, erlang:get({This, 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil}))
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'BUY_COMMAND'})) of
                true ->
                InApplicationPurchaseFactory = 'InApplicationPurchaseFactory':getInstance(),
                List = (fun(Target_N79390) -> (erlang:get({Target_N79390, '$class'})):getList(Target_N79390) end)('LockableFeatureFactory':getInstance()),
                LockableFeature = (erlang:get({List, '$class'})):get(List, 0),
                case (((erlang:get({List, '$class'})):size(List) > 0) andalso (not (erlang:get({InApplicationPurchaseFactory, '$class'})):isPurchased(InApplicationPurchaseFactory, LockableFeature))) of
                    true ->
                    (erlang:get({InApplicationPurchaseFactory, '$class'})):purchase(InApplicationPurchaseFactory, LockableFeature);
                    false ->
                    (fun(Target_N79572) -> (erlang:get({Target_N79572, '$class'})):fireSuccess(Target_N79572, "Already Purchased") end)('TextNotificationUtil':getInstance())
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})) of
                true ->
                case (fun(Target_N79106) -> (erlang:get({Target_N79106, '$class'})):isTimeTNT(Target_N79106) end)(erlang:get({This, gameStartTimeHelper})) of
                    true ->
                    case allbinary_java:instance_of(Displayable, 'HighScoreTextBox') of
                        true ->
                        erlang:put({local, ?MODULE, 'N72566', menuListener}, Displayable),
                        (fun(Target_N79219) -> (erlang:get({Target_N79219, '$class'})):close(Target_N79219) end)(erlang:get({local, ?MODULE, 'N72566', menuListener}));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):stopGameCanvasRunnableInterface(This),
                    (fun(Target_N79261) -> (erlang:get({Target_N79261, '$class'})):setCurrentGameState(Target_N79261, erlang:get({erlang:get({This, gameStateFactory}), 'NO_GAME_STATE'})) end)(erlang:get({This, gameMidletStateFactory})),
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
                erlang:put({local, ?MODULE, 'N72566', menuListener}, Displayable),
                (fun(Target_N78936) -> (erlang:get({Target_N78936, '$class'})):open(Target_N78936) end)(erlang:get({local, ?MODULE, 'N72566', menuListener})),
                (erlang:get({This, '$class'})):setDisplay(This, Displayable);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'START_TRACE'})) of
                true ->
                (fun(Target_N78693) -> (erlang:get({Target_N78693, '$class'})):start(Target_N78693) end)(erlang:get({This, debugInterface})),
                erlang:put({local, ?MODULE, 'N72566', gameCanvas}, AllbinaryGameCanvasRunnableInterface),
                (fun(Target_N78770) -> (erlang:get({Target_N78770, '$class'})):addCommand(Target_N78770, erlang:get({GameCommandsFactory, 'STOP_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72566', gameCanvas})),
                (fun(Target_N78809) -> (erlang:get({Target_N78809, '$class'})):removeCommand(Target_N78809, erlang:get({GameCommandsFactory, 'START_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72566', gameCanvas}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'STOP_TRACE'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                (fun(Target_N78508) -> (erlang:get({Target_N78508, '$class'})):stop(Target_N78508) end)(erlang:get({This, debugInterface})),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false),
                erlang:put({local, ?MODULE, 'N72566', gameCanvas}, AllbinaryGameCanvasRunnableInterface),
                (fun(Target_N78607) -> (erlang:get({Target_N78607, '$class'})):addCommand(Target_N78607, erlang:get({GameCommandsFactory, 'START_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72566', gameCanvas})),
                (fun(Target_N78646) -> (erlang:get({Target_N78646, '$class'})):removeCommand(Target_N78646, erlang:get({GameCommandsFactory, 'STOP_TRACE'})) end)(erlang:get({local, ?MODULE, 'N72566', gameCanvas}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DEFAULT_OPTIONS'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72566', tempDisplayable}), 'GameOptionsForm') of
                    true ->
                    (fun(Target_N78424) -> (erlang:get({Target_N78424, '$class'})):setDefault(Target_N78424, erlang:get({local, ?MODULE, 'N72566', tempDisplayable})) end)('GameFeatureFormUtil':getInstance());
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'DISPLAY'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72566', tempDisplayable}), 'GameInputMappingCanvas') of
                    true ->
                    erlang:put({local, ?MODULE, 'N72566', gameInputMappingCanvas}, erlang:get({local, ?MODULE, 'N72566', tempDisplayable})),
                    (fun(Target_N78278) -> (erlang:get({Target_N78278, '$class'})):update(Target_N78278) end)(erlang:get({local, ?MODULE, 'N72566', gameInputMappingCanvas}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getInputMappingInstructionsCanvas(This));
                false ->
                case (fun(Target_N73614) -> (erlang:get({Target_N73614, '$class'})):isHighScoreCommand(Target_N73614, Command) end)('HighScoreCommandsFactory':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72566', tempDisplayable}), 'HighScoresCanvas') of
                    true ->
                    HighScoresCanvas = erlang:get({local, ?MODULE, 'N72566', tempDisplayable}),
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
                erlang:put({local, ?MODULE, 'N72566', menuListener}, Displayable),
                (fun(Target_N77864) -> (erlang:get({Target_N77864, '$class'})):close(Target_N77864) end)(erlang:get({local, ?MODULE, 'N72566', menuListener})),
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
                erlang:put({local, ?MODULE, 'N72566', tempDisplayable}, Displayable),
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N72566', tempDisplayable}), 'GameInputMappingCanvas') of
                    true ->
                    erlang:put({local, ?MODULE, 'N72566', gameInputMappingCanvas}, erlang:get({local, ?MODULE, 'N72566', tempDisplayable})),
                    (fun(Target_N77669) -> (erlang:get({Target_N77669, '$class'})):setDefault(Target_N77669) end)(erlang:get({local, ?MODULE, 'N72566', gameInputMappingCanvas}));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DISPLAY'))) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "In Game Options"),
                erlang:put({local, ?MODULE, 'N72566', layerManager}, (erlang:get({This, '$class'})):createGameLayerManager(This)),
                InGameOptionsFormFactory = 'InGameOptionsFormFactory':getInstance(),
                (erlang:get({InGameOptionsFormFactory, '$class'})):init(InGameOptionsFormFactory, This, 'InGameFeatures':new(), "Options In Game", (fun(Target_N77383) -> (erlang:get({Target_N77383, '$class'})):getBackgroundBasicColor(Target_N77383) end)(erlang:get({local, ?MODULE, 'N72566', layerManager})), (fun(Target_N77399) -> (erlang:get({Target_N77399, '$class'})):getForegroundBasicColor(Target_N77399) end)(erlang:get({local, ?MODULE, 'N72566', layerManager}))),
                erlang:put({local, ?MODULE, 'N72566', inGameOptionsForm}, (erlang:get({InGameOptionsFormFactory, '$class'})):get(InGameOptionsFormFactory)),
                (fun(Target_N77471) -> (erlang:get({Target_N77471, '$class'})):setItemStateListener(Target_N77471, AllbinaryGameCanvasRunnableInterface) end)(erlang:get({local, ?MODULE, 'N72566', inGameOptionsForm})),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), erlang:get({local, ?MODULE, 'N72566', inGameOptionsForm}));
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DEFAULT'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', inGameOptionsForm}, (fun(Target_N77050) -> (erlang:get({Target_N77050, '$class'})):get(Target_N77050) end)('InGameOptionsFormFactory':getInstance())),
                (fun(Target_N77102) -> (erlang:get({Target_N77102, '$class'})):setDefault(Target_N77102, erlang:get({local, ?MODULE, 'N72566', inGameOptionsForm})) end)('GameFeatureFormUtil':getInstance());
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DISPLAY_OPTIONS'})) of
                true ->
                'AllBinaryMediaManager':setMuted(true),
                (erlang:get({This, '$class'})):stopAll(This),
                erlang:put({local, ?MODULE, 'N72566', mainFeatureFactory}, 'MainFeatureFactory':getInstance()),
                erlang:put({This, isFullScreen}, (fun(Target_N76875) -> (erlang:get({Target_N76875, '$class'})):isFeature(Target_N76875, erlang:get({erlang:get({local, ?MODULE, 'N72566', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}))),
                (fun(Target_N76918) -> (erlang:get({Target_N76918, '$class'})):fireEvent(Target_N76918, true) end)('ResizableListenerHandler':getInstance()),
                (erlang:get({This, '$class'})):setResized(This, false),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getGameOptionsForm(This));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'CLOSE_OPTIONS'})) of
                true ->
                (fun(Target_N76292) -> (erlang:get({Target_N76292, '$class'})):fireEvent(Target_N76292, false) end)('ResizableListenerHandler':getInstance()),
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'}), Displayable),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Close isFullScreen/change: "),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, erlang:get({This, isFullScreen})),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (fun(Target_N76497) -> (erlang:get({Target_N76497, '$class'})):isScreenChange(Target_N76497, erlang:get({This, isFullScreen})) end)(erlang:get({This, fullScreenUtil}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isResized: "),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isResized(This)),
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'COMMAND_ACTION'})),
                case ((erlang:get({This, '$class'})):isResized(This) orelse (fun(Target_N76665) -> (erlang:get({Target_N76665, '$class'})):isScreenChange(Target_N76665, erlang:get({This, isFullScreen})) end)(erlang:get({This, fullScreenUtil}))) of
                    true ->
                    (erlang:get({This, '$class'})):updateFullScreen(This);
                    false -> ok
                end,
                'AllBinaryMediaManager':setMuted(false);
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DISPLAY_LOAD_FORM'})) of
                true ->
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                erlang:put({local, ?MODULE, 'N72566', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                (fun(Target_N75995) -> (erlang:get({Target_N75995, '$class'})):clear(Target_N75995) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                (fun(Target_N76015) -> (erlang:get({Target_N76015, '$class'})):loadAll(Target_N76015, erlang:get({This, abeClientInformation})) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                case ((erlang:get({This, '$class'})):getLoadGameForm(This) =:= 'CommandForm':getNullCommandForm()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72566', layerManager}, (erlang:get({This, '$class'})):createGameLayerManager(This)),
                    (erlang:get({This, '$class'})):setLoadGameForm(This, 'LoadGameForm':new(This, "Load Game", (fun(Target_N76196) -> (erlang:get({Target_N76196, '$class'})):getBackgroundBasicColor(Target_N76196) end)(erlang:get({local, ?MODULE, 'N72566', layerManager})), (fun(Target_N76212) -> (erlang:get({Target_N76212, '$class'})):getForegroundBasicColor(Target_N76212) end)(erlang:get({local, ?MODULE, 'N72566', layerManager}))));
                    false ->
                    (fun(Target_N76089) -> (erlang:get({Target_N76089, '$class'})):update(Target_N76089) end)((erlang:get({This, '$class'})):getLoadGameForm(This))
                end,
                (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getLoadGameForm(This));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'LOAD_FILE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', loadGameForm}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                erlang:put({local, ?MODULE, 'N72566', index}, (fun(Target_N75519) -> (erlang:get({Target_N75519, '$class'})):getSelectedId(Target_N75519) end)(erlang:get({local, ?MODULE, 'N72566', loadGameForm}))),
                case (erlang:get({local, ?MODULE, 'N72566', index}) =/= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72566', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                    (erlang:get({This, '$class'})):setStartStateHashtable(This, (fun(Target_N75642) -> (erlang:get({Target_N75642, '$class'})):get(Target_N75642, erlang:get({local, ?MODULE, 'N72566', index})) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance}))),
                    erlang:put({local, ?MODULE, 'N72566', menuListener}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                    (fun(Target_N75720) -> (erlang:get({Target_N75720, '$class'})):close(Target_N75720) end)(erlang:get({local, ?MODULE, 'N72566', menuListener})),
                    'PreLogUtil':put((fun(Target_N75757) -> (erlang:get({Target_N75757, '$class'})):toString(Target_N75757) end)('BasicMotionGesturesHandler':getInstance()), This, erlang:get({This, 'COMMAND_ACTION'})),
                    (erlang:get({This, '$class'})):commandAction(This, erlang:get({GameCommandsFactory, 'START_COMMAND'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))),
                    'PreLogUtil':put((fun(Target_N75868) -> (erlang:get({Target_N75868, '$class'})):toString(Target_N75868) end)('BasicMotionGesturesHandler':getInstance()), This, erlang:get({This, 'COMMAND_ACTION'}));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'DELETE_FILE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', loadGameForm}, (erlang:get({This, '$class'})):getLoadGameForm(This)),
                erlang:put({local, ?MODULE, 'N72566', index}, (fun(Target_N75202) -> (erlang:get({Target_N75202, '$class'})):getSelectedText(Target_N75202) end)(erlang:get({local, ?MODULE, 'N72566', loadGameForm}))),
                case (erlang:get({local, ?MODULE, 'N72566', index}) =/= (-1)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72566', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                    (fun(Target_N75313) -> (erlang:get({Target_N75313, '$class'})):delete(Target_N75313, erlang:get({This, abeClientInformation}), erlang:get({local, ?MODULE, 'N72566', index})) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                    (fun(Target_N75355) -> (erlang:get({Target_N75355, '$class'})):clear(Target_N75355) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                    (fun(Target_N75375) -> (erlang:get({Target_N75375, '$class'})):loadAllSize(Target_N75375, erlang:get({This, abeClientInformation}), 1) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                    (fun(Target_N75413) -> (erlang:get({Target_N75413, '$class'})):update(Target_N75413) end)((erlang:get({This, '$class'})):getLoadGameForm(This));
                    false -> ok
                end;
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'SAVE'})) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', keyValuePersistance}, 'GamePersistanceSingleton':getInstance()),
                (erlang:get({This, '$class'})):pauseAppBackground(This, false),
                (fun(Target_N75043) -> (erlang:get({Target_N75043, '$class'})):save(Target_N75043, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getCurrentStateHashtable(This)) end)(erlang:get({local, ?MODULE, 'N72566', keyValuePersistance})),
                (erlang:get({This, '$class'})):unPauseAppBackground(This, false);
                false ->
                case (Command =:= erlang:get(allbinary_java:static_key('HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'))) of
                true ->
                (fun(Target_N74732) -> (erlang:get({Target_N74732, '$class'})):putF(Target_N74732, "Submitted Score", This, erlang:get({This, 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil})),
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
                (fun(Target_N74668) -> (erlang:get({Target_N74668, '$class'})):process(Target_N74668, This, erlang:get({GameCommandsFactory, 'SET_MENU_DISPLAYABLE'}), (erlang:get({This, '$class'})):getAboutCanvas(This)) end)(erlang:get({This, aboutCommandProcessor}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'OPEN_WEB_URL'})) of
                true ->
                (fun(Target_N74599) -> (erlang:get({Target_N74599, '$class'})):process(Target_N74599, This, erlang:get({GameCommandsFactory, 'OPEN_WEB_URL'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) end)(erlang:get({This, webCommandProcessor}));
                false ->
                case (Command =:= erlang:get({GameCommandsFactory, 'TOGGLE_KEYBOARD'})) of
                true ->
                VirtualKeyboardEventHandler = 'VirtualKeyboardEventHandler':getInstance(),
                (erlang:get({VirtualKeyboardEventHandler, '$class'})):fireEvent(VirtualKeyboardEventHandler, erlang:get({VirtualKeyboardEventHandler, 'SHOW_EVENT'}));
                false ->
                case ((fun(Target_N74176) -> (erlang:get({Target_N74176, '$class'})):compareTo(Target_N74176, (erlang:get({Command, '$class'})):getLabel(Command), (fun(Target_N74212) -> (erlang:get({Target_N74212, '$class'})):getLabel(Target_N74212) end)(erlang:get({GameCommandsFactory, 'TOGGLE_FULLSCREEN'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N72566', mainFeatureFactory}, 'MainFeatureFactory':getInstance()),
                IsFullScreen = (fun(Target_N74316) -> (erlang:get({Target_N74316, '$class'})):isFeature(Target_N74316, erlang:get({erlang:get({local, ?MODULE, 'N72566', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features})),
                case IsFullScreen of
                    true ->
                    (fun(Target_N74434) -> (erlang:get({Target_N74434, '$class'})):removeDefault(Target_N74434, erlang:get({erlang:get({local, ?MODULE, 'N72566', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}));
                    false ->
                    (fun(Target_N74385) -> (erlang:get({Target_N74385, '$class'})):addDefault(Target_N74385, erlang:get({erlang:get({local, ?MODULE, 'N72566', mainFeatureFactory}), 'FULL_SCREEN'})) end)(erlang:get({This, features}))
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
            (fun(Target_N80606) -> (erlang:get({Target_N80606, '$class'})):put(Target_N80606, (fun(Target_N80626) -> (erlang:get({Target_N80626, '$class'})):toString(Target_N80626) end)((fun(Target_N80633) -> (erlang:get({Target_N80633, '$class'})):append(Target_N80633, (erlang:get({Command, '$class'})):getLabel(Command)) end)((fun(Target_N80640) -> (erlang:get({Target_N80640, '$class'})):append(Target_N80640, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, midletStrings}), 'COMMAND_ACTION'}), E) end)(erlang:get({This, logUtil})),
            case (Command =/= erlang:get({'GameCommandsFactory':getInstance(), 'EXIT_COMMAND'})) of
                true ->
                (erlang:get({This, '$class'})):exitProgress(This, false);
                false -> ok
            end
        end.

updateFullScreen(This) ->
        MainFeatureFactory = 'MainFeatureFactory':getInstance(),
        IsFullScreen = (fun(Target_N80987) -> (erlang:get({Target_N80987, '$class'})):isFeature(Target_N80987, erlang:get({MainFeatureFactory, 'FULL_SCREEN'})) end)(erlang:get({This, features})),
        Displayable = (fun(Target_N81055) -> (erlang:get({Target_N81055, '$class'})):getCurrent(Target_N81055) end)((erlang:get({This, '$class'})):getDisplay(This)),
        case allbinary_java:instance_of(Displayable, 'MidpCanvas') of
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
        (fun(Target_N81917) -> (erlang:get({Target_N81917, '$class'})):putF(Target_N81917, (fun(Target_N81937) -> (erlang:get({Target_N81937, '$class'})):toString(Target_N81937) end)((fun(Target_N81944) -> (erlang:get({Target_N81944, '$class'})):appendint(Target_N81944, trunc((fun(Target_N81980) -> (erlang:get({Target_N81980, '$class'})):getPriority(Target_N81980) end)(erlang:get({This, thread})))) end)((fun(Target_N81951) -> (erlang:get({Target_N81951, '$class'})):append(Target_N81951, "Thread Priority: ") end)('StringMaker':new()))), This, "startGameCanvasRunnableInterface") end)(erlang:get({This, logUtil})),
        (fun(Target_N82015) -> (erlang:get({Target_N82015, '$class'})):setThread(Target_N82015, erlang:get({This, thread})) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface})),
        (erlang:get({ThreadFactoryUtil, '$class'})):start(ThreadFactoryUtil, erlang:get({This, thread})).

% throws Exception
stopGameCanvasRunnableInterface(This) ->
        (fun(Target_N82126) -> (erlang:get({Target_N82126, '$class'})):putF(Target_N82126, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N82193) -> (erlang:get({Target_N82193, '$class'})):removeAllListeners(Target_N82193) end)('GameNotificationEventHandler':getInstance()),
        (fun(Target_N82221) -> (erlang:get({Target_N82221, '$class'})):removeAllListeners(Target_N82221) end)('ColorChangeEventHandler':getInstance()),
        'GameEventHandlerUtil':removeAllListeners(),
        GameCanvasRunnableInterface = erlang:get({This, allbinaryGameCanvasRunnableInterface}),
        case (GameCanvasRunnableInterface =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            (fun(Target_N82414) -> (erlang:get({Target_N82414, '$class'})):putF(Target_N82414, (fun(Target_N82434) -> (erlang:get({Target_N82434, '$class'})):toString(Target_N82434) end)((fun(Target_N82441) -> (erlang:get({Target_N82441, '$class'})):append(Target_N82441, (erlang:get({GameCanvasRunnableInterface, '$class'})):toString(GameCanvasRunnableInterface)) end)((fun(Target_N82448) -> (erlang:get({Target_N82448, '$class'})):append(Target_N82448, "Set Running False: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})),
            (erlang:get({GameCanvasRunnableInterface, '$class'})):setRunning(GameCanvasRunnableInterface, false);
            false ->
            (fun(Target_N82355) -> (erlang:get({Target_N82355, '$class'})):putF(Target_N82355, "StopGame - Could Not Stop", This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N82554) -> (erlang:get({Target_N82554, '$class'})):join(Target_N82554, erlang:get({This, thread})) end)('ThreadUtil':getInstance()),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        case (fun(Target_N82650) -> (erlang:get({Target_N82650, '$class'})):isFeature(Target_N82650, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ALL'})) end)(erlang:get({This, features})) of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Stopped Game Runnable");
            false ->
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Stopped Main Runnable")
        end,
        (fun(Target_N82776) -> (erlang:get({Target_N82776, '$class'})):putF(Target_N82776, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, gameStrings}), 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'})) end)(erlang:get({This, logUtil})).

getGameCanvasRunnableInterface(This) ->
        erlang:get({This, allbinaryGameCanvasRunnableInterface}).

setGameCanvasRunnableInterface(This, GameCanvasRunnableInterface) ->
        erlang:put({This, allbinaryGameCanvasRunnableInterface}, GameCanvasRunnableInterface).

createGameLayerManager(This) ->
        GameInfo = 'GameInfo':new(erlang:get({'GameTypeFactory':getInstance(), 'SINGLE_PLAYER'}), erlang:get(allbinary_java:static_key('GameMode', 'SERVER')), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 1, 1),
        'AllBinaryGameLayerManager':new(erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'}), GameInfo).

getGameOptionsForm(This) ->
        LayerManager = (erlang:get({This, '$class'})):createGameLayerManager(This),
        (fun(Target_N83269) -> (erlang:get({Target_N83269, '$class'})):init(Target_N83269, This, "Game Options", (erlang:get({LayerManager, '$class'})):getBackgroundBasicColor(LayerManager), (erlang:get({LayerManager, '$class'})):getForegroundBasicColor(LayerManager)) end)('GameOptionsFormFactory':getInstance()).

% throws Exception
save(This) ->
        (fun(Target_N83373) -> (erlang:get({Target_N83373, '$class'})):putF(Target_N83373, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
        Hashtable = (erlang:get({This, '$class'})):getCurrentStateHashtable(This),
        (fun(Target_N83504) -> (erlang:get({Target_N83504, '$class'})):save(Target_N83504, erlang:get({This, abeClientInformation}), Hashtable) end)('GamePersistanceSingleton':getInstance()).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N83590) -> (erlang:get({Target_N83590, '$class'})):putF(Target_N83590, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        Hashtable = (fun(Target_N83657) -> (erlang:get({Target_N83657, '$class'})):createHashtable(Target_N83657) end)('StdUtil':getInstance()),
        case (erlang:get({This, allbinaryGameCanvasRunnableInterface}) =/= erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))) of
            true ->
            CurrentHashtable = (fun(Target_N83774) -> (erlang:get({Target_N83774, '$class'})):getCurrentStateHashtable(Target_N83774) end)(erlang:get({This, allbinaryGameCanvasRunnableInterface})),
            Enumeration = (erlang:get({CurrentHashtable, '$class'})):keys(CurrentHashtable),
            erlang:put({local, ?MODULE, 'N83579', key}, undefined),
            (fun Loop() -> case (fun(Target_N84020) -> (erlang:get({Target_N84020, '$class'})):hasMoreElements(Target_N84020, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
                erlang:put({local, ?MODULE, 'N83579', key}, (fun(Target_N83928) -> (erlang:get({Target_N83928, '$class'})):nextElement(Target_N83928, Enumeration) end)(erlang:get({This, enumerationUtil}))),
                (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({local, ?MODULE, 'N83579', key}), (erlang:get({CurrentHashtable, '$class'})):get(CurrentHashtable, erlang:get({local, ?MODULE, 'N83579', key}))),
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
        Displayable = (fun(Target_N84457) -> (erlang:get({Target_N84457, '$class'})):getCurrent(Target_N84457) end)((erlang:get({This, '$class'})):getDisplay(This)),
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

