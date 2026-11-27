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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpItem
% import org.allbinary.J2MEUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.IndexedAnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.business.advertisement.GameAdStateFactory
% import org.allbinary.canvas.BaseGameStatistics
% import org.allbinary.canvas.CustomGameMenuUtil
% import org.allbinary.canvas.FullScreenUtil
% import org.allbinary.canvas.GameStatisticsFactory
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.GameAdState
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.init.BasicBuildGameInitializerFactory
% import org.allbinary.game.init.GameInitializationUtil
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.event.DownGameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.midlet.DemoGameMidlet
% import org.allbinary.game.score.HighScoreCommands
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresFactoryInterface
% import org.allbinary.game.score.HighScoresHelper
% import org.allbinary.game.score.HighScoresPaintable
% import org.allbinary.game.score.NullHighScoresSingletonFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.ResizableListenerHandler
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.graphics.form.FormType
% import org.allbinary.graphics.form.FormTypeFactory
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.opengles.CurrentDisplayableFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.graphics.opengles.OpenGLThreadUtil
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.graphics.paint.StatePaintable
% import org.allbinary.graphics.paint.StatePaintableFactory
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory
% import org.allbinary.logic.system.security.licensing.LockableFeature
% import org.allbinary.logic.system.security.licensing.LockableFeatureFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.media.audio.EarlySoundsFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('StartCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameCanvasRunnableInterface
% implements MenuListener
% implements DisplayChangeEventListener
-allbinary_super(['RunnableCanvas']).
-allbinary_implements(['GameCanvasRunnableInterface', 'MenuListener', 'DisplayChangeEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RunnableCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, id}, 0),
    erlang:put({?MODULE, 'BOT_GAME_STATS'}, "Bot Game Statistics: "),
    ok.

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, features}, 'Features':getInstance()),
    erlang:put({This, openGLFeatureFactory}, 'OpenGLFeatureFactory':getInstance()),
    erlang:put({This, myCommandsFactory}, 'MyCommandsFactory':getInstance()),
    erlang:put({This, gameAdStateFactory}, 'GameAdStateFactory':getInstance()),
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    erlang:put({This, formUtil}, 'FormUtil':getInstance()),
    erlang:put({This, basicGameDemoPaintable}, 'StatePaintableFactory':getInstance()),
    erlang:put({This, specialAnimationInterface}, 'SpecialAnimation':getInstance()),
    erlang:put({This, paintedSpecialAnimationInterface}, 'SpecialAnimation':getInstance()),
    erlang:put({This, fullScreenUtil}, 'FullScreenUtil':getInstance()),
    erlang:put({This, highScoresHelper}, 'HighScoresHelper':new()),
    erlang:put({This, realHighScoresPaintable}, 'HighScoresPaintable':new()),
    erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, state}, 0),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(6000)),
    allbinary_java:init_field(This, highScoresFactoryInterface, undefined),
    erlang:put({This, menuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, menuForm}, 'ScrollSelectionForm':getNullScrollSelectionForm()),
    allbinary_java:init_field(This, gameInitializationInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, initialized, false),
    erlang:put({This, defaultPaintableInterface}, 'NullPaintable':getInstance()),
    erlang:put({This, paintableInterface}, 'NullPaintable':getInstance()),
    allbinary_java:init_field(This, overlayPaintable, undefined),
    erlang:put({This, tempWait}, erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'})),
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N69461) -> (erlang:get({Target_N69461, '$class'})):getInputMapping(Target_N69461) end)((fun(Target_N69468) -> (erlang:get({Target_N69468, '$class'})):getPersistentInputMappingInstance(Target_N69468) end)('PlatformInputMappingFactory':getInstance()))),
    erlang:put({This, gameRunnable}, 'NullWaitGameRunnable':getInstance()),
    erlang:put({This, progressPaintable}, 'ProgressCanvasFactory':getLazyInstance()),
    erlang:put({This, isSingleKeyRepeatableProcessing}, (fun(Target_N73309) -> (erlang:get({Target_N73309, '$class'})):isFeature(Target_N73309, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)(erlang:get({This, features}))),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, 'SET_STATE'}, "setState"),
    erlang:put({This, baseGameStatistics}, 'GameStatisticsFactory':getInstance()),
    ok.


new(AbeClientInformation, CommandListener, HighScoresFactoryInterface, Paintable, OverlayPaintable, GameInitializationInterfaceFactoryInterface, IsContinue) when is_boolean(IsContinue) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener, HighScoresFactoryInterface, Paintable, OverlayPaintable, GameInitializationInterfaceFactoryInterface, IsContinue),
    This.

'$init'(This, AbeClientInformation, CommandListener, HighScoresFactoryInterface, Paintable, OverlayPaintable, GameInitializationInterfaceFactoryInterface, IsContinue) when is_boolean(IsContinue) ->
        'RunnableCanvas':'$init'(This, CommandListener, erlang:get({'CurrentDisplayableFactory':getInstance(), 'DEFAULT_CHILD_NAME_LIST'}), true),
        init_fields(This),
        (erlang:get({This, '$class'})):setWait(This, erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'})),
        erlang:put({This, gameInitializationInterfaceFactoryInterface}, GameInitializationInterfaceFactoryInterface),
        (fun(Target_N69729) -> (erlang:get({Target_N69729, '$class'})):initDemo(Target_N69729, AbeClientInformation, This, GameInitializationInterfaceFactoryInterface) end)('GameInitializationUtil':getInstance()),
        (fun(Target_N69779) -> (erlang:get({Target_N69779, '$class'})):fireEvent(Target_N69779, false) end)('ResizableListenerHandler':getInstance()),
        erlang:put({This, overlayPaintable}, OverlayPaintable),
        erlang:put({This, highScoresFactoryInterface}, HighScoresFactoryInterface),
        (erlang:get({This, '$class'})):setDefaultPaintableInterface(This, Paintable),
        (erlang:get({This, '$class'})):setPaintableInterface(This, (erlang:get({This, '$class'})):getDefaultPaintableInterface(This)),
        case IsContinue of
            true ->
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CONTINUE_COMMAND'}));
            false -> ok
        end,
        case (fun(Target_N69990) -> (erlang:get({Target_N69990, '$class'})):isChangedFeature(Target_N69990, erlang:get({'GameFeatureFactory':getInstance(), 'SOUND'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):mediaInit(This);
            false -> ok
        end,
        (fun(Target_N70067) -> (erlang:get({Target_N70067, '$class'})):addListenerInterface(Target_N70067, This) end)('DisplayChangeEventHandler':getInstance()).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            ScrollSelectionForm = (erlang:get({This, '$class'})):getMenuForm(This),
            case (ScrollSelectionForm =/= undefined) of
                true ->
                FormType = (fun(Target_N70493) -> (erlang:get({Target_N70493, '$class'})):getFormType(Target_N70493) end)('FormTypeFactory':getInstance()),
                Rectangle = (fun(Target_N70544) -> (erlang:get({Target_N70544, '$class'})):createFormRectangle(Target_N70544) end)(erlang:get({This, formUtil})),
                (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle, FormType);
                false -> ok
            end,
            (fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):init(Target_N70625) end)(erlang:get({This, overlayPaintable}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70660) -> (erlang:get({Target_N70660, '$class'})):put(Target_N70660, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end.

getCustomCommands(This) ->
        try
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        case 'J2MEUtil':isHTML() of
            true ->
            erlang:put({local, ?MODULE, 'N70802', commandArray}, array:from_list([erlang:get({GameCommandsFactory, 'START_COMMAND'}), erlang:get({'HighScoreCommands':getInstance(), 'DISPLAY'}), erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY')), erlang:get({GameCommandsFactory, 'DISPLAY_ABOUT'})])),
            throw({'$return', erlang:get({local, ?MODULE, 'N70802', commandArray})});
            false ->
            CommandList = 'BasicArrayListD':new(),
            (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'START_COMMAND'})),
            InApplicationPurchaseFactory = 'InApplicationPurchaseFactory':getInstance(),
            case (erlang:get({InApplicationPurchaseFactory, '$class'})):isEnabled(InApplicationPurchaseFactory) of
                true ->
                List = (fun(Target_N71061) -> (erlang:get({Target_N71061, '$class'})):getList(Target_N71061) end)('LockableFeatureFactory':getInstance()),
                case (((erlang:get({List, '$class'})):size(List) > 0) andalso (not (erlang:get({InApplicationPurchaseFactory, '$class'})):isPurchased(InApplicationPurchaseFactory, (erlang:get({List, '$class'})):get(List, 0)))) of
                    true ->
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'BUY_COMMAND'}));
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({'HighScoreCommands':getInstance(), 'DISPLAY'})),
            try
                IsOverScan = (fun(Target_N71316) -> (erlang:get({Target_N71316, '$class'})):isOverScan(Target_N71316) end)((fun(Target_N71323) -> (erlang:get({Target_N71323, '$class'})):getOperatingSystemInstance(Target_N71323) end)('OperatingSystemFactory':getInstance())),
                case erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) of
                    true ->
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY')));
                    false ->
                    case (not IsOverScan) of
                    true ->
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'DISPLAY_OPTIONS'})),
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'DISPLAY_LOAD_FORM'})),
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY')));
                    false -> ok
                end
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                ok
            end,
            (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'DISPLAY_ABOUT'})),
            erlang:put({local, ?MODULE, 'N70802', commandArray}, (erlang:get({CommandList, '$class'})):toArray(CommandList)),
            throw({'$return', erlang:get({local, ?MODULE, 'N70802', commandArray})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        CommandArray = (erlang:get({This, '$class'})):getCustomCommands(This),
        Size = array:size(CommandArray),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):addCommand(This, array:get(Index, CommandArray))
        end, lists:seq(0, Size - 1)),
        'CustomGameMenuUtil':add(This),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
initPostPaint(This) ->
        ok.

% throws Exception
mediaInit(This) ->
        'AllBinaryMediaManager':init('EarlySoundsFactory':getInstance()).

itemStateChanged(This, Item) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

% throws Exception
initMenu(This) ->
        (erlang:get({This, '$class'})):close(This),
        (erlang:get({This, '$class'})):open(This).

open(This) ->
        (fun(Target_N72526) -> (erlang:get({Target_N72526, '$class'})):addListenerInterface(Target_N72526, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N72568) -> (erlang:get({Target_N72568, '$class'})):addListener(Target_N72568, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()).

close(This) ->
        (fun(Target_N72646) -> (erlang:get({Target_N72646, '$class'})):removeListener(Target_N72646, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N72688) -> (erlang:get({Target_N72688, '$class'})):removeListener(Target_N72688, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()).

getSourceId(This) ->
        erlang:get(allbinary_java:static_key('StartCanvas', id)).

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyPressedByDevice(This, KeyCode, 0);
keyPressed(This, Argument1) ->
    'RunnableCanvas':keyPressed(This, Argument1).

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyReleasedByDevice(This, KeyCode, 0);
keyReleased(This, Argument1) ->
    'RunnableCanvas':keyReleased(This, Argument1).

keyRepeated(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyRepeatedByDevice(This, KeyCode, 0);
keyRepeated(This, Argument1) ->
    'RunnableCanvas':keyRepeated(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):addGameKeyEvent(This, KeyCode, false);
keyPressedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):removeGameKeyEvent(This, KeyCode, false);
keyReleasedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyReleasedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        case erlang:get({This, isSingleKeyRepeatableProcessing}) of
            true ->
            (erlang:get({This, '$class'})):addGameKeyEvent(This, KeyCode, true);
            false -> ok
        end;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyRepeatedByDevice(This, Argument1, Argument2).

addGameKeyEvent(This, KeyCode, Repeated) when is_integer(KeyCode), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N73622) -> (erlang:get({Target_N73622, '$class'})):getInstanceForCanvas(Target_N73622, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N73842) -> (erlang:get({Target_N73842, '$class'})):getInstanceForInput(Target_N73842, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N73894) -> (erlang:get({Target_N73894, '$class'})):fireEvent(Target_N73894, GameKeyEvent) end)('DownGameKeyEventHandler':getInstance());
                false ->
                (fun(Target_N73710) -> (erlang:get({Target_N73710, '$class'})):putF(Target_N73710, (fun(Target_N73730) -> (erlang:get({Target_N73730, '$class'})):toString(Target_N73730) end)((fun(Target_N73737) -> (erlang:get({Target_N73737, '$class'})):appendint(Target_N73737, KeyCode) end)((fun(Target_N73744) -> (erlang:get({Target_N73744, '$class'})):append(Target_N73744, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73956) -> (erlang:get({Target_N73956, '$class'})):put(Target_N73956, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
addGameKeyEvent(This, Argument1, Argument2) ->
    'RunnableCanvas':addGameKeyEvent(This, Argument1, Argument2).

removeGameKeyEvent(This, KeyCode, Repeated) when is_integer(KeyCode), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N74108) -> (erlang:get({Target_N74108, '$class'})):getInstanceForCanvas(Target_N74108, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N74328) -> (erlang:get({Target_N74328, '$class'})):getInstanceForInput(Target_N74328, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N74380) -> (erlang:get({Target_N74380, '$class'})):fireEvent(Target_N74380, GameKeyEvent) end)('UpGameKeyEventHandler':getInstance());
                false ->
                (fun(Target_N74196) -> (erlang:get({Target_N74196, '$class'})):putF(Target_N74196, (fun(Target_N74216) -> (erlang:get({Target_N74216, '$class'})):toString(Target_N74216) end)((fun(Target_N74223) -> (erlang:get({Target_N74223, '$class'})):appendint(Target_N74223, KeyCode) end)((fun(Target_N74230) -> (erlang:get({Target_N74230, '$class'})):append(Target_N74230, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74442) -> (erlang:get({Target_N74442, '$class'})):put(Target_N74442, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2) ->
    'RunnableCanvas':removeGameKeyEvent(This, Argument1, Argument2).

pause(This) ->
        (erlang:get({This, '$class'})):close(This),
        (erlang:get({This, '$class'})):setPaused(This, true).

unPause(This) ->
        (erlang:get({This, '$class'})):open(This),
        (erlang:get({This, '$class'})):setPaused(This, false).

isPausable(This) ->
        try
        case ((fun(Target_N74736) -> (erlang:get({Target_N74736, '$class'})):getUsedRunnable(Target_N74736) end)('CurrentDisplayableFactory':getInstance()) =:= 'NullWaitGameRunnable':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isGameOver(This) ->
        (fun(Target_N74852) -> (erlang:get({Target_N74852, '$class'})):putF(Target_N74852, (fun(Target_N74872) -> (erlang:get({Target_N74872, '$class'})):toString(Target_N74872) end)((fun(Target_N74879) -> (erlang:get({Target_N74879, '$class'})):append(Target_N74879, " since not a game") end)((fun(Target_N74886) -> (erlang:get({Target_N74886, '$class'})):append(Target_N74886, erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})) end)('StringMaker':new()))), This, "isGameOver") end)(erlang:get({This, logUtil})),
        false.

% throws Exception
setLoadStateHashtable(This, Hashtable) ->
        (fun(Target_N74995) -> (erlang:get({Target_N74995, '$class'})):putF(Target_N74995, "Trying to continue a demo lol - only continue a game canvas not the demo", This, "setLoadStateHashtable") end)(erlang:get({This, logUtil})).

% throws Exception
getLoadStateHashtable(This) ->
        (fun(Target_N75118) -> (erlang:get({Target_N75118, '$class'})):putF(Target_N75118, "Trying to continue a demo lol - only continue a game canvas not the demo", This, "getLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({erlang:get({This, stdUtil}), 'NULL_TABLE'}).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N75249) -> (erlang:get({Target_N75249, '$class'})):putF(Target_N75249, "Trying to save the AI lol", This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({erlang:get({This, stdUtil}), 'NULL_TABLE'}).

setHighScoreSubmitted(This, IsNotUsed) when is_boolean(IsNotUsed) ->
        ok;
setHighScoreSubmitted(This, Argument1) ->
    'RunnableCanvas':setHighScoreSubmitted(This, Argument1).

paint(This, Graphics) ->
        (fun(Target_N75428) -> (erlang:get({Target_N75428, '$class'})):paint(Target_N75428, Graphics) end)(erlang:get({This, paintableInterface})),
        (fun(Target_N75466) -> (erlang:get({Target_N75466, '$class'})):paintXY(Target_N75466, Graphics, 0, 0) end)(erlang:get({This, paintedSpecialAnimationInterface})),
        (fun(Target_N75512) -> (erlang:get({Target_N75512, '$class'})):paint(Target_N75512, Graphics) end)(erlang:get({This, highScoresPaintable})),
        (fun(Target_N75550) -> (erlang:get({Target_N75550, '$class'})):paint(Target_N75550, Graphics) end)((erlang:get({This, '$class'})):getBasicGameDemoPaintable(This)),
        (fun(Target_N75588) -> (erlang:get({Target_N75588, '$class'})):paint(Target_N75588, Graphics) end)(erlang:get({This, overlayPaintable})),
        (fun(Target_N75622) -> (erlang:get({Target_N75622, '$class'})):paint(Target_N75622, Graphics) end)(erlang:get({This, progressPaintable})).

paintThreed(This, Graphics) ->
        (fun(Target_N75712) -> (erlang:get({Target_N75712, '$class'})):paintThreed(Target_N75712, Graphics) end)(erlang:get({This, paintableInterface})),
        (fun(Target_N75746) -> (erlang:get({Target_N75746, '$class'})):paintThreedXYZ(Target_N75746, Graphics, 0, 0, 0) end)(erlang:get({This, paintedSpecialAnimationInterface})).

processGameOver(This) ->
        (fun(Target_N75852) -> (erlang:get({Target_N75852, '$class'})):putF(Target_N75852, "Not Implemented since not a game", This, "setGameOver") end)(erlang:get({This, logUtil})).

demoStateChange(This) ->
        erlang:put({local, ?MODULE, 'N75918', newState}, (erlang:get({This, state}) + 1)),
        case (erlang:get({local, ?MODULE, 'N75918', newState}) > 2) of
            true ->
            erlang:put({local, ?MODULE, 'N75918', newState}, 0);
            false ->
            case (erlang:get({local, ?MODULE, 'N75918', newState}) =:= 2) of
            true ->
            case (not (fun(Target_N76021) -> (erlang:get({Target_N76021, '$class'})):isAnyHighScores(Target_N76021) end)(erlang:get({This, highScoresHelper}))) of
                true ->
                erlang:put({local, ?MODULE, 'N75918', newState}, 0);
                false ->
                HighScores = (fun(Target_N76064) -> (erlang:get({Target_N76064, '$class'})):getNextHighScores(Target_N76064) end)(erlang:get({This, highScoresHelper})),
                case (HighScores =:= 'NullHighScoresSingletonFactory':getInstance()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N75918', newState}, 0);
                    false ->
                    (fun(Target_N76139) -> (erlang:get({Target_N76139, '$class'})):setHighScores(Target_N76139, HighScores) end)((erlang:get({This, '$class'})):getRealHighScoresPaintable(This))
                end
            end;
            false -> ok
        end
        end,
        (erlang:get({This, '$class'})):setState(This, erlang:get({local, ?MODULE, 'N75918', newState})),
        (erlang:get({This, '$class'})):updateDemoState(This).

updateDemoState(This) ->
        'PreLogUtil':put((fun(Target_N76392) -> (erlang:get({Target_N76392, '$class'})):toString(Target_N76392) end)((fun(Target_N76399) -> (erlang:get({Target_N76399, '$class'})):createInstance(Target_N76399, erlang:get({This, state})) end)('SmallIntegerSingletonFactory':getInstance())), This, erlang:get({This, 'SET_STATE'})),
        (fun(Target_N76458) -> (erlang:get({Target_N76458, '$class'})):setState(Target_N76458, erlang:get({This, state})) end)((erlang:get({This, '$class'})):getBasicGameDemoPaintable(This)),
        case (erlang:get({This, state}) =:= 0) of
            true ->
            erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
            erlang:put({This, paintedSpecialAnimationInterface}, (erlang:get({This, '$class'})):getSpecialAnimationInterface(This)),
            (fun(Target_N76731) -> (erlang:get({Target_N76731, '$class'})):reset(Target_N76731) end)((erlang:get({This, '$class'})):getSpecialAnimationInterface(This));
            false ->
            case (erlang:get({This, state}) =:= 1) of
            true ->
            erlang:put({This, paintedSpecialAnimationInterface}, 'SpecialAnimation':getInstance());
            false ->
            case (erlang:get({This, state}) =:= 2) of
            true ->
            erlang:put({This, highScoresPaintable}, (erlang:get({This, '$class'})):getRealHighScoresPaintable(This));
            false -> ok
        end
        end
        end,
        GameAdState = (fun(Target_N76769) -> (erlang:get({Target_N76769, '$class'})):getCurrentInstance(Target_N76769) end)(erlang:get({This, gameAdStateFactory})),
        (erlang:get({GameAdState, '$class'})):processPageAdState(GameAdState).

% throws Exception
getNextRandom(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
createGameLayerManager(This, RandomValue) when is_integer(RandomValue) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})});
createGameLayerManager(This, Argument1) ->
    'RunnableCanvas':createGameLayerManager(This, Argument1).

% throws Exception
createRunnable(This, RandomLevel) when is_integer(RandomLevel) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})});
createRunnable(This, Argument1) ->
    'RunnableCanvas':createRunnable(This, Argument1).

% throws Exception
createCanvas(This) ->
        erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
        RandomLevel = (erlang:get({This, '$class'})):getNextRandom(This).

% throws Exception
start(This) ->
        ok.

preDemoProcess(This) ->
        (fun(Target_N77259) -> (erlang:get({Target_N77259, '$class'})):update(Target_N77259) end)(erlang:get({This, overlayPaintable})).

% throws Exception
process(This) ->
        (fun(Target_N77311) -> (erlang:get({Target_N77311, '$class'})):processInputList(Target_N77311) end)((erlang:get({This, '$class'})):getMenuInputProcessor(This)),
        (erlang:get({This, '$class'})):preDemoProcess(This),
        case (erlang:get({This, state}) =:= 0) of
            true ->
            IndexedAnimationBehavior = (fun(Target_N77395) -> (erlang:get({Target_N77395, '$class'})):getAnimationBehavior(Target_N77395) end)((erlang:get({This, '$class'})):getSpecialAnimationInterface(This)),
            case (erlang:get({IndexedAnimationBehavior, loopIndex}) < 1) of
                true ->
                (fun(Target_N77479) -> (erlang:get({Target_N77479, '$class'})):setStartTimeTNT(Target_N77479) end)(erlang:get({This, timeDelayHelper}));
                false -> ok
            end,
            DemoGameMidlet = (erlang:get({This, '$class'})):getCustomCommandListener(This);
            false -> ok
        end.

% throws Exception
startDemoGame(This) ->
        ok.

% throws Exception
processGame(This) ->
        (fun(Target_N77645) -> (erlang:get({Target_N77645, '$class'})):run(Target_N77645) end)(erlang:get({This, gameRunnable})),
        (fun(Target_N77672) -> (erlang:get({Target_N77672, '$class'})):nextFrame(Target_N77672) end)(erlang:get({This, specialAnimationInterface})),
        (erlang:get({This, '$class'})):process(This).

run(This) ->
        (fun(Target_N77758) -> (erlang:get({Target_N77758, '$class'})):putF(Target_N77758, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        try
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Demo Thread"),
            (erlang:get({This, '$class'})):setCurrentThread(This),
            (erlang:get({This, '$class'})):setRunning(This, true),
            case (fun(Target_N77951) -> (erlang:get({Target_N77951, '$class'})):isFeature(Target_N77951, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'})) end)(erlang:get({This, features})) of
                true ->
                (erlang:get({ProgressCanvas, '$class'})):'end'(ProgressCanvas);
                false ->
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Demo Thread Running")
            end,
            (fun(Target_N78070) -> (erlang:get({Target_N78070, '$class'})):initOnRun(Target_N78070, This, (erlang:get({This, '$class'})):getCustomCommandListener(This)) end)(erlang:get({This, fullScreenUtil})),
            (erlang:get({This, '$class'})):initMenu(This),
            (erlang:get({This, '$class'})):initPostPaint(This),
            (erlang:get({This, '$class'})):updateDemoState(This),
            case (fun(Target_N78155) -> (erlang:get({Target_N78155, '$class'})):isDefault(Target_N78155, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AS_GAME_THREAD'})) end)(erlang:get({This, features})) of
                true ->
                (fun(Target_N78204) -> (erlang:get({Target_N78204, '$class'})):onResume(Target_N78204) end)('OpenGLThreadUtil':getInstance());
                false -> ok
            end,
            case ((fun(Target_N78247) -> (erlang:get({Target_N78247, '$class'})):isDefault(Target_N78247, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AS_GAME_THREAD'})) end)(erlang:get({This, features})) orelse 'J2MEUtil':isHTML()) of
                true ->
                ok;
                false ->
                (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                    (fun(Target_N78321) -> (erlang:get({Target_N78321, '$class'})):setStartTimeTNT(Target_N78321) end)(erlang:get({This, loopTimeHelper})),
                    (erlang:get({This, '$class'})):processGame(This),
                    (erlang:get({This, '$class'})):processLoopSleep(This),
                    Loop();
                false -> ok end end)(),
                (erlang:get({This, '$class'})):'end'(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78425) -> (erlang:get({Target_N78425, '$class'})):put(Target_N78425, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N78522) -> (erlang:get({Target_N78522, '$class'})):putF(Target_N78522, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

setRunning(This, Running) when is_boolean(Running) ->
        'RunnableCanvas':setRunning(This, Running),
        try
            case ((((fun(Target_N78670) -> (erlang:get({Target_N78670, '$class'})):isDefault(Target_N78670, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) end)(erlang:get({This, features})) orelse 'J2MEUtil':isHTML())) andalso (not Running)) of
                true ->
                CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
                (erlang:get({CurrentDisplayableFactory, '$class'})):clearRunnable(CurrentDisplayableFactory),
                (erlang:get({This, '$class'})):'end'(This);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78855) -> (erlang:get({Target_N78855, '$class'})):put(Target_N78855, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'SET_RUNNING'}), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) ->
    'RunnableCanvas':setRunning(This, Argument1).

% throws Exception
'end'(This) ->
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (fun(Target_N79138) -> (erlang:get({Target_N79138, '$class'})):add(Target_N79138, (fun(Target_N79158) -> (erlang:get({Target_N79158, '$class'})):toString(Target_N79158) end)((fun(Target_N79165) -> (erlang:get({Target_N79165, '$class'})):append(Target_N79165, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N79172) -> (erlang:get({Target_N79172, '$class'})):append(Target_N79172, (fun(Target_N79220) -> (erlang:get({Target_N79220, '$class'})):toString(Target_N79220) end)(erlang:get({This, baseGameStatistics}))) end)((fun(Target_N79179) -> (erlang:get({Target_N79179, '$class'})):append(Target_N79179, erlang:get(allbinary_java:static_key('StartCanvas', 'BOT_GAME_STATS'))) end)('StringMaker':new()))))) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N79276) -> (erlang:get({Target_N79276, '$class'})):init(Target_N79276) end)(erlang:get({This, baseGameStatistics})),
        case (fun(Target_N79299) -> (erlang:get({Target_N79299, '$class'})):isFeature(Target_N79299, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'})) end)(erlang:get({This, features})) of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas);
            false -> ok
        end,
        (fun(Target_N79376) -> (erlang:get({Target_N79376, '$class'})):putF(Target_N79376, "Demo End", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):close(This),
        (fun(Target_N79443) -> (erlang:get({Target_N79443, '$class'})):removeListener(Target_N79443, This) end)('DisplayChangeEventHandler':getInstance()).

setGameState(This, GameState) ->
        ok.

getGameState(This) ->
        erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'}).

getState(This) ->
        erlang:get({This, state}).

setState(This, State) when is_integer(State) ->
        erlang:put({This, state}, State);
setState(This, Argument1) ->
    'RunnableCanvas':setState(This, Argument1).

isHighScoreSubmitted(This) ->
        (fun(Target_N79743) -> (erlang:get({Target_N79743, '$class'})):putF(Target_N79743, "Wow the AI got a high score!", This, "isHighScoreSubmitted") end)(erlang:get({This, logUtil})),
        false.

getRealHighScoresPaintable(This) ->
        erlang:get({This, realHighScoresPaintable}).

setSpecialAnimationInterface(This, SpecialAnimationInterface) ->
        (erlang:get({SpecialAnimationInterface, '$class'})):setFrame(SpecialAnimationInterface, 0),
        erlang:put({This, specialAnimationInterface}, SpecialAnimationInterface).

getSpecialAnimationInterface(This) ->
        erlang:get({This, specialAnimationInterface}).

setPaintableInterface(This, PaintableInterface) ->
        erlang:put({This, paintableInterface}, PaintableInterface).

getPaintableInterface(This) ->
        erlang:get({This, paintableInterface}).

setDefaultPaintableInterface(This, DefaultPaintableInterface) ->
        erlang:put({This, defaultPaintableInterface}, DefaultPaintableInterface).

getDefaultPaintableInterface(This) ->
        erlang:get({This, defaultPaintableInterface}).

getHighScoresFactoryInterface(This) ->
        erlang:get({This, highScoresFactoryInterface}).

setMenuInputProcessor(This, MenuInputProcessor) ->
        erlang:put({This, menuInputProcessor}, MenuInputProcessor).

getMenuInputProcessor(This) ->
        erlang:get({This, menuInputProcessor}).

getMenuForm(This) ->
        erlang:get({This, menuForm}).

setMenuForm(This, MenuForm) ->
        erlang:put({This, menuForm}, MenuForm).

isInitialized(This) ->
        erlang:get({This, initialized}).

getOverlayPaintable(This) ->
        erlang:get({This, overlayPaintable}).

setBasicGameDemoPaintable(This, BasicGameDemoPaintable) ->
        erlang:put({This, basicGameDemoPaintable}, BasicGameDemoPaintable).

getBasicGameDemoPaintable(This) ->
        erlang:get({This, basicGameDemoPaintable}).

setTempWait(This, TempWait) when is_integer(TempWait) ->
        erlang:put({This, tempWait}, TempWait);
setTempWait(This, Argument1) ->
    'RunnableCanvas':setTempWait(This, Argument1).

getTempWait(This) ->
        erlang:get({This, tempWait}).

isSingleThread(This) ->
        ((fun(Target_N80885) -> (erlang:get({Target_N80885, '$class'})):isAnyThreed(Target_N80885) end)('OpenGLFeatureUtil':getInstance()) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))).

isRunningInAnotherThread(This) ->
        try
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):isRunning(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getGameInitializationInterfaceFactoryInterface(This) ->
        erlang:get({This, gameInitializationInterfaceFactoryInterface}).

getTitle(This) ->
        'RunnableCanvas':getTitle(This).

isPaused(This) ->
        'RunnableCanvas':isPaused(This).

getType(This) ->
        'RunnableCanvas':getType(This).

