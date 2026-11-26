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
% import javax.microedition.lcdui.Item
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
% import org.allbinary.game.GameInfo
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
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.HighScoresPaintable
% import org.allbinary.game.score.NullHighScoresSingletonFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.graphics.Rectangle
% import org.allbinary.graphics.ResizableListenerHandler
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory
% import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory
% import org.allbinary.graphics.form.FormType
% import org.allbinary.graphics.form.FormTypeFactory
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory
% import org.allbinary.graphics.form.item.CommandTextItemArrayFactory
% import org.allbinary.graphics.form.item.ABCustomItem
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
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory
% import org.allbinary.logic.system.security.licensing.LockableFeature
% import org.allbinary.logic.system.security.licensing.LockableFeatureFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.media.audio.EarlySoundsFactory
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.thread.NullThread
% import org.allbinary.thread.ThreadFactoryUtil
% import org.allbinary.thread.ThreadUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DemoCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameCanvasRunnableInterface
% implements MenuListener
% implements DisplayChangeEventListener
% implements DemoPaintableInterface
-allbinary_super(['RunnableCanvas']).
-allbinary_implements(['GameCanvasRunnableInterface', 'MenuListener', 'DisplayChangeEventListener', 'DemoPaintableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RunnableCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, id}, 0),
    erlang:put({?MODULE, 'BOT_GAME_STATS'}, "Bot Game Statistics: "),
    erlang:put({?MODULE, 'TYPE'}, 3),
    ok.

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, myCommandsFactory}, 'MyCommandsFactory':getInstance()),
    erlang:put({This, gameAdStateFactory}, 'GameAdStateFactory':getInstance()),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    erlang:put({This, threadFactoryUtil}, 'ThreadFactoryUtil':getInstance()),
    erlang:put({This, formUtil}, 'FormUtil':getInstance()),
    erlang:put({This, fullscreenPaintable}, erlang:get({'FullScreenPaintableFactory':getInstance(), paintable})),
    erlang:put({This, basicGameDemoPaintable}, 'StatePaintableFactory':getInstance()),
    erlang:put({This, specialAnimationInterface}, 'SpecialAnimation':getInstance()),
    erlang:put({This, paintedSpecialAnimationInterface}, 'SpecialAnimation':getInstance()),
    erlang:put({This, fullScreenUtil}, 'FullScreenUtil':getInstance()),
    erlang:put({This, gameCanvas}, 'NullGameCanvas':getInstance()),
    erlang:put({This, highScoresHelper}, 'HighScoresHelper':new()),
    erlang:put({This, realHighScoresPaintable}, 'HighScoresPaintable':new()),
    erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, state}, 0),
    erlang:put({This, canvasThread}, erlang:get(allbinary_java:static_key('NullThread', 'NULL_THREAD'))),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(6000)),
    erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'RED'})),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, highScoresFactoryInterface, undefined),
    erlang:put({This, menuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, menuForm}, 'ScrollSelectionForm':getNullScrollSelectionForm()),
    allbinary_java:init_field(This, gameInitializationInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, initialized, false),
    allbinary_java:init_field(This, demoGameRunnable, undefined),
    erlang:put({This, defaultPaintableInterface}, 'NullPaintable':getInstance()),
    erlang:put({This, paintableInterface}, 'NullPaintable':getInstance()),
    allbinary_java:init_field(This, overlayPaintable, undefined),
    erlang:put({This, progressPaintable}, 'ProgressCanvasFactory':getLazyInstance()),
    erlang:put({This, tempWait}, erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'})),
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N70125) -> (erlang:get({Target_N70125, '$class'})):getInputMapping(Target_N70125) end)((fun(Target_N70132) -> (erlang:get({Target_N70132, '$class'})):getPersistentInputMappingInstance(Target_N70132) end)('PlatformInputMappingFactory':getInstance()))),
    erlang:put({This, gameRunnable}, 'NullWaitGameRunnable':getInstance()),
    erlang:put({This, isSingleKeyRepeatableProcessing}, (fun(Target_N74960) -> (erlang:get({Target_N74960, '$class'})):isFeature(Target_N74960, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance())),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, lastKeyNotMapped}, (-1)),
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
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        (erlang:get({This, '$class'})):setWait(This, erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'})),
        erlang:put({This, gameInitializationInterfaceFactoryInterface}, GameInitializationInterfaceFactoryInterface),
        (fun(Target_N70379) -> (erlang:get({Target_N70379, '$class'})):initDemo(Target_N70379, AbeClientInformation, This, GameInitializationInterfaceFactoryInterface) end)('GameInitializationUtil':getInstance()),
        (fun(Target_N70429) -> (erlang:get({Target_N70429, '$class'})):fireEvent(Target_N70429, false) end)('ResizableListenerHandler':getInstance()),
        erlang:put({This, overlayPaintable}, OverlayPaintable),
        erlang:put({This, highScoresFactoryInterface}, HighScoresFactoryInterface),
        (erlang:get({This, '$class'})):setDefaultPaintableInterface(This, Paintable),
        (erlang:get({This, '$class'})):setPaintableInterface(This, (erlang:get({This, '$class'})):getDefaultPaintableInterface(This)),
        case IsContinue of
            true ->
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CONTINUE_COMMAND'}));
            false -> ok
        end,
        case (fun(Target_N70640) -> (erlang:get({Target_N70640, '$class'})):isChangedFeature(Target_N70640, erlang:get({'GameFeatureFactory':getInstance(), 'SOUND'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):mediaInit(This);
            false -> ok
        end,
        erlang:put({This, demoGameRunnable}, 'DemoGameStartupRunnable':new(This)),
        (fun(Target_N70755) -> (erlang:get({Target_N70755, '$class'})):addListenerInterface(Target_N70755, This) end)('DisplayChangeEventHandler':getInstance()).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (fun(Target_N71103) -> (erlang:get({Target_N71103, '$class'})):putF(Target_N71103, (fun(Target_N71123) -> (erlang:get({Target_N71123, '$class'})):toString(Target_N71123) end)((fun(Target_N71130) -> (erlang:get({Target_N71130, '$class'})):append(Target_N71130, (fun(Target_N71181) -> (erlang:get({Target_N71181, '$class'})):toString(Target_N71181) end)(erlang:get({This, displayInfo}))) end)((fun(Target_N71137) -> (erlang:get({Target_N71137, '$class'})):append(Target_N71137, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'})) end)(erlang:get({This, logUtil})),
            ScrollSelectionForm = (erlang:get({This, '$class'})):getMenuForm(This),
            case (ScrollSelectionForm =/= undefined) of
                true ->
                FormType = (fun(Target_N71319) -> (erlang:get({Target_N71319, '$class'})):getFormType(Target_N71319) end)('FormTypeFactory':getInstance()),
                Rectangle = (fun(Target_N71377) -> (erlang:get({Target_N71377, '$class'})):createFormRectangle(Target_N71377) end)(erlang:get({This, formUtil})),
                (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle, FormType);
                false -> ok
            end,
            (fun(Target_N71457) -> (erlang:get({Target_N71457, '$class'})):init(Target_N71457) end)(erlang:get({This, overlayPaintable}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71492) -> (erlang:get({Target_N71492, '$class'})):put(Target_N71492, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end.

getCustomCommands(This) ->
        try
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        case 'J2MEUtil':isHTML() of
            true ->
            erlang:put({local, ?MODULE, 'N71634', commandArray}, array:from_list([erlang:get({GameCommandsFactory, 'START_COMMAND'}), erlang:get({'HighScoreCommands':getInstance(), 'DISPLAY'}), erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DISPLAY')), erlang:get({GameCommandsFactory, 'DISPLAY_ABOUT'})])),
            throw({'$return', erlang:get({local, ?MODULE, 'N71634', commandArray})});
            false ->
            CommandList = 'BasicArrayListD':new(),
            (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'START_COMMAND'})),
            InApplicationPurchaseFactory = 'InApplicationPurchaseFactory':getInstance(),
            case (erlang:get({InApplicationPurchaseFactory, '$class'})):isEnabled(InApplicationPurchaseFactory) of
                true ->
                List = (fun(Target_N71893) -> (erlang:get({Target_N71893, '$class'})):getList(Target_N71893) end)('LockableFeatureFactory':getInstance()),
                case (((erlang:get({List, '$class'})):size(List) > 0) andalso (not (erlang:get({InApplicationPurchaseFactory, '$class'})):isPurchased(InApplicationPurchaseFactory, (erlang:get({List, '$class'})):get(List, 0)))) of
                    true ->
                    (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({GameCommandsFactory, 'BUY_COMMAND'}));
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({CommandList, '$class'})):add(CommandList, erlang:get({'HighScoreCommands':getInstance(), 'DISPLAY'})),
            try
                IsOverScan = (fun(Target_N72148) -> (erlang:get({Target_N72148, '$class'})):isOverScan(Target_N72148) end)((fun(Target_N72155) -> (erlang:get({Target_N72155, '$class'})):getOperatingSystemInstance(Target_N72155) end)('OperatingSystemFactory':getInstance())),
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
            erlang:put({local, ?MODULE, 'N71634', commandArray}, (erlang:get({CommandList, '$class'})):toArray(CommandList)),
            throw({'$return', erlang:get({local, ?MODULE, 'N71634', commandArray})})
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
        CommandTextItemArrayFactory = (fun(Target_N73317) -> (erlang:get({Target_N73317, '$class'})):getCommandTextItemArrayFactory(Target_N73317) end)('DemoLimitedCommandTextItemArrayFactory':getInstance()),
        Items = (erlang:get({CommandTextItemArrayFactory, '$class'})):getInstance(CommandTextItemArrayFactory, (erlang:get({This, '$class'})):getCommandStack(This), erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'})),
        FormType = (fun(Target_N73482) -> (erlang:get({Target_N73482, '$class'})):getFormType(Target_N73482) end)('FormTypeFactory':getInstance()),
        Rectangle = (fun(Target_N73540) -> (erlang:get({Target_N73540, '$class'})):createFormRectangle(Target_N73540) end)(erlang:get({This, formUtil})),
        'PreLogUtil':put((fun(Target_N73595) -> (erlang:get({Target_N73595, '$class'})):toString(Target_N73595) end)((fun(Target_N73602) -> (erlang:get({Target_N73602, '$class'})):append(Target_N73602, (fun(Target_N73653) -> (erlang:get({Target_N73653, '$class'})):toString(Target_N73653) end)(erlang:get({This, displayInfo}))) end)((fun(Target_N73609) -> (erlang:get({Target_N73609, '$class'})):append(Target_N73609, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, "initMenu"),
        ScrollSelectionForm = 'CommandCurrentSelectionFormFactory':getInstance(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), Items, Rectangle, FormType, 15, true, erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'})),
        (erlang:get({This, '$class'})):setMenuForm(This, ScrollSelectionForm),
        FormType2 = (fun(Target_N73876) -> (erlang:get({Target_N73876, '$class'})):getFormType(Target_N73876) end)('FormTypeFactory':getInstance()),
        Rectangle2 = (fun(Target_N73934) -> (erlang:get({Target_N73934, '$class'})):createFormRectangle(Target_N73934) end)(erlang:get({This, formUtil})),
        (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle2, FormType2),
        case ((erlang:get({This, '$class'})):getMenuForm(This) =/= 'ScrollSelectionFormNoneFactory':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):setMenuInputProcessor(This, 'CommandFormInputProcessor':new('BasicArrayListD':new(), (-1), This, (erlang:get({This, '$class'})):getMenuForm(This)));
            false -> ok
        end,
        (erlang:get({This, '$class'})):open(This).

open(This) ->
        (fun(Target_N74177) -> (erlang:get({Target_N74177, '$class'})):addListenerInterface(Target_N74177, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N74219) -> (erlang:get({Target_N74219, '$class'})):addListener(Target_N74219, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()).

close(This) ->
        (fun(Target_N74297) -> (erlang:get({Target_N74297, '$class'})):removeListener(Target_N74297, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N74339) -> (erlang:get({Target_N74339, '$class'})):removeListener(Target_N74339, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()).

getSourceId(This) ->
        erlang:get(allbinary_java:static_key('DemoCanvas', id)).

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
            GameKey = (fun(Target_N75313) -> (erlang:get({Target_N75313, '$class'})):getInstanceForCanvas(Target_N75313, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N75596) -> (erlang:get({Target_N75596, '$class'})):getInstanceForInput(Target_N75596, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N75648) -> (erlang:get({Target_N75648, '$class'})):fireEvent(Target_N75648, GameKeyEvent) end)('DownGameKeyEventHandler':getInstance());
                false ->
                case (erlang:get({This, lastKeyNotMapped}) =/= KeyCode) of
                    true ->
                    erlang:put({This, lastKeyNotMapped}, KeyCode),
                    (fun(Target_N75461) -> (erlang:get({Target_N75461, '$class'})):putF(Target_N75461, (fun(Target_N75481) -> (erlang:get({Target_N75481, '$class'})):toString(Target_N75481) end)((fun(Target_N75488) -> (erlang:get({Target_N75488, '$class'})):appendint(Target_N75488, KeyCode) end)((fun(Target_N75495) -> (erlang:get({Target_N75495, '$class'})):append(Target_N75495, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75710) -> (erlang:get({Target_N75710, '$class'})):put(Target_N75710, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
addGameKeyEvent(This, Argument1, Argument2) ->
    'RunnableCanvas':addGameKeyEvent(This, Argument1, Argument2).

removeGameKeyEvent(This, KeyCode, Repeated) when is_integer(KeyCode), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N75862) -> (erlang:get({Target_N75862, '$class'})):getInstanceForCanvas(Target_N75862, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N76082) -> (erlang:get({Target_N76082, '$class'})):getInstanceForInput(Target_N76082, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N76134) -> (erlang:get({Target_N76134, '$class'})):fireEvent(Target_N76134, GameKeyEvent) end)('UpGameKeyEventHandler':getInstance());
                false ->
                (fun(Target_N75950) -> (erlang:get({Target_N75950, '$class'})):putF(Target_N75950, (fun(Target_N75970) -> (erlang:get({Target_N75970, '$class'})):toString(Target_N75970) end)((fun(Target_N75977) -> (erlang:get({Target_N75977, '$class'})):appendint(Target_N75977, KeyCode) end)((fun(Target_N75984) -> (erlang:get({Target_N75984, '$class'})):append(Target_N75984, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76196) -> (erlang:get({Target_N76196, '$class'})):put(Target_N76196, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2) ->
    'RunnableCanvas':removeGameKeyEvent(This, Argument1, Argument2).

pause(This) ->
        (erlang:get({This, '$class'})):close(This),
        (erlang:get({This, '$class'})):setPaused(This, true),
        erlang:put({This, gameRunnable}, 'NullWaitGameRunnable':getInstance()),
        (fun(Target_N76405) -> (erlang:get({Target_N76405, '$class'})):pause(Target_N76405) end)(erlang:get({This, gameCanvas})).

unPause(This) ->
        (erlang:get({This, '$class'})):open(This),
        (fun(Target_N76483) -> (erlang:get({Target_N76483, '$class'})):unPause(Target_N76483) end)(erlang:get({This, gameCanvas})),
        erlang:put({This, gameRunnable}, erlang:get({erlang:get({This, gameCanvas}), gameRunnable})),
        (erlang:get({This, '$class'})):setPaused(This, false).

isPausable(This) ->
        try
        case ((fun(Target_N76611) -> (erlang:get({Target_N76611, '$class'})):getUsedRunnable(Target_N76611) end)('CurrentDisplayableFactory':getInstance()) =:= 'NullWaitGameRunnable':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isGameOver(This) ->
        (fun(Target_N76727) -> (erlang:get({Target_N76727, '$class'})):putF(Target_N76727, (fun(Target_N76747) -> (erlang:get({Target_N76747, '$class'})):toString(Target_N76747) end)((fun(Target_N76754) -> (erlang:get({Target_N76754, '$class'})):append(Target_N76754, " since not a game") end)((fun(Target_N76761) -> (erlang:get({Target_N76761, '$class'})):append(Target_N76761, erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})) end)('StringMaker':new()))), This, "isGameOver") end)(erlang:get({This, logUtil})),
        false.

% throws Exception
setLoadStateHashtable(This, Hashtable) ->
        (fun(Target_N76870) -> (erlang:get({Target_N76870, '$class'})):putF(Target_N76870, "Trying to continue a demo lol - only continue a game canvas not the demo", This, "setLoadStateHashtable") end)(erlang:get({This, logUtil})).

% throws Exception
getLoadStateHashtable(This) ->
        (fun(Target_N76993) -> (erlang:get({Target_N76993, '$class'})):putF(Target_N76993, "Trying to continue a demo lol - only continue a game canvas not the demo", This, "getLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({erlang:get({This, stdUtil}), 'NULL_TABLE'}).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N77124) -> (erlang:get({Target_N77124, '$class'})):putF(Target_N77124, "Trying to save the AI lol", This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({erlang:get({This, stdUtil}), 'NULL_TABLE'}).

setHighScoreSubmitted(This, IsNotUsed) when is_boolean(IsNotUsed) ->
        ok;
setHighScoreSubmitted(This, Argument1) ->
    'RunnableCanvas':setHighScoreSubmitted(This, Argument1).

paint(This, Graphics) ->
        (fun(Target_N77303) -> (erlang:get({Target_N77303, '$class'})):paint(Target_N77303, Graphics) end)(erlang:get({This, paintableInterface})),
        (fun(Target_N77341) -> (erlang:get({Target_N77341, '$class'})):paintXY(Target_N77341, Graphics, 0, 0) end)(erlang:get({This, paintedSpecialAnimationInterface})),
        (fun(Target_N77387) -> (erlang:get({Target_N77387, '$class'})):paint(Target_N77387, Graphics) end)(erlang:get({This, highScoresPaintable})),
        (fun(Target_N77425) -> (erlang:get({Target_N77425, '$class'})):paint(Target_N77425, Graphics) end)((erlang:get({This, '$class'})):getBasicGameDemoPaintable(This)),
        (fun(Target_N77463) -> (erlang:get({Target_N77463, '$class'})):paint(Target_N77463, Graphics) end)(erlang:get({This, overlayPaintable})),
        (fun(Target_N77497) -> (erlang:get({Target_N77497, '$class'})):paint(Target_N77497, Graphics) end)(erlang:get({This, fullscreenPaintable})),
        (fun(Target_N77531) -> (erlang:get({Target_N77531, '$class'})):paint(Target_N77531, Graphics) end)(erlang:get({This, progressPaintable})).

paintThreed(This, Graphics) ->
        (fun(Target_N77628) -> (erlang:get({Target_N77628, '$class'})):paintThreed(Target_N77628, Graphics) end)(erlang:get({This, paintableInterface})),
        (fun(Target_N77662) -> (erlang:get({Target_N77662, '$class'})):paintThreedXYZ(Target_N77662, Graphics, 0, 0, 0) end)(erlang:get({This, paintedSpecialAnimationInterface})).

processGameOver(This) ->
        (fun(Target_N77775) -> (erlang:get({Target_N77775, '$class'})):putF(Target_N77775, "Not Implemented since not a game", This, "setGameOver") end)(erlang:get({This, logUtil})).

demoStateChange(This) ->
        erlang:put({local, ?MODULE, 'N77841', newState}, (erlang:get({This, state}) + 1)),
        case (erlang:get({local, ?MODULE, 'N77841', newState}) > 2) of
            true ->
            erlang:put({local, ?MODULE, 'N77841', newState}, 0);
            false ->
            case (erlang:get({local, ?MODULE, 'N77841', newState}) =:= 2) of
            true ->
            case (not (fun(Target_N77944) -> (erlang:get({Target_N77944, '$class'})):isAnyHighScores(Target_N77944) end)(erlang:get({This, highScoresHelper}))) of
                true ->
                erlang:put({local, ?MODULE, 'N77841', newState}, 0);
                false ->
                HighScores = (fun(Target_N77987) -> (erlang:get({Target_N77987, '$class'})):getNextHighScores(Target_N77987) end)(erlang:get({This, highScoresHelper})),
                case (HighScores =:= 'NullHighScoresSingletonFactory':getInstance()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N77841', newState}, 0);
                    false ->
                    (fun(Target_N78062) -> (erlang:get({Target_N78062, '$class'})):setHighScores(Target_N78062, HighScores) end)((erlang:get({This, '$class'})):getRealHighScoresPaintable(This))
                end
            end;
            false -> ok
        end
        end,
        (erlang:get({This, '$class'})):setState(This, erlang:get({local, ?MODULE, 'N77841', newState})),
        (erlang:get({This, '$class'})):updateDemoState(This).

updateDemoState(This) ->
        'PreLogUtil':put((fun(Target_N78315) -> (erlang:get({Target_N78315, '$class'})):toString(Target_N78315) end)((fun(Target_N78322) -> (erlang:get({Target_N78322, '$class'})):createInstance(Target_N78322, erlang:get({This, state})) end)('SmallIntegerSingletonFactory':getInstance())), This, erlang:get({This, 'SET_STATE'})),
        (fun(Target_N78381) -> (erlang:get({Target_N78381, '$class'})):setState(Target_N78381, erlang:get({This, state})) end)((erlang:get({This, '$class'})):getBasicGameDemoPaintable(This)),
        case (erlang:get({This, state}) =:= 0) of
            true ->
            erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
            erlang:put({This, paintedSpecialAnimationInterface}, (erlang:get({This, '$class'})):getSpecialAnimationInterface(This)),
            case ((not (fun(Target_N78662) -> (erlang:get({Target_N78662, '$class'})):isRunning(Target_N78662) end)(erlang:get({This, demoGameRunnable}))) andalso (fun(Target_N78682) -> (erlang:get({Target_N78682, '$class'})):isInitialized(Target_N78682) end)(erlang:get({This, gameCanvas}))) of
                true ->
                (fun(Target_N78710) -> (erlang:get({Target_N78710, '$class'})):reset(Target_N78710) end)((erlang:get({This, '$class'})):getSpecialAnimationInterface(This));
                false -> ok
            end;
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
        GameAdState = (fun(Target_N78751) -> (erlang:get({Target_N78751, '$class'})):getCurrentInstance(Target_N78751) end)(erlang:get({This, gameAdStateFactory})),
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
create(This) ->
        'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "create"),
        erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
        RandomLevel = (erlang:get({This, '$class'})):getNextRandom(This),
        erlang:put({This, gameCanvas}, (erlang:get({This, '$class'})):createRunnable(This, RandomLevel)),
        erlang:put({This, basicColor}, (fun(Target_N79287) -> (erlang:get({Target_N79287, '$class'})):getForegroundBasicColor(Target_N79287) end)((fun(Target_N79294) -> (erlang:get({Target_N79294, '$class'})):getLayerManager(Target_N79294) end)(erlang:get({This, gameCanvas})))),
        (fun(Target_N79319) -> (erlang:get({Target_N79319, '$class'})):setBasicColorP(Target_N79319, erlang:get({This, basicColor})) end)((erlang:get({This, '$class'})):getRealHighScoresPaintable(This)),
        (fun(Target_N79356) -> (erlang:get({Target_N79356, '$class'})):setGameCanvasStartListener(Target_N79356, This) end)(erlang:get({This, gameCanvas})),
        GameInfo = (fun(Target_N79400) -> (erlang:get({Target_N79400, '$class'})):getGameInfo(Target_N79400) end)((fun(Target_N79407) -> (erlang:get({Target_N79407, '$class'})):getLayerManager(Target_N79407) end)(erlang:get({This, gameCanvas}))),
        (fun(Target_N79446) -> (erlang:get({Target_N79446, '$class'})):fetchHighScores(Target_N79446, GameInfo, erlang:get({This, highScoresHelper})) end)((erlang:get({This, '$class'})):getHighScoresFactoryInterface(This)).

% throws Exception
start(This) ->
        GameCanvas = erlang:get({This, gameCanvas}),
        'PreLogUtil':put((fun(Target_N79593) -> (erlang:get({Target_N79593, '$class'})):toString(Target_N79593) end)((fun(Target_N79600) -> (erlang:get({Target_N79600, '$class'})):append(Target_N79600, (fun(Target_N79636) -> (erlang:get({Target_N79636, '$class'})):toString(Target_N79636, GameCanvas) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N79607) -> (erlang:get({Target_N79607, '$class'})):append(Target_N79607, "Game Thread in DemoCanvas: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'START'})),
        erlang:put({This, canvasThread}, (fun(Target_N79712) -> (erlang:get({Target_N79712, '$class'})):getInstanceGameCanvasRunnable(Target_N79712, GameCanvas) end)(erlang:get({This, threadFactoryUtil}))),
        (fun(Target_N79751) -> (erlang:get({Target_N79751, '$class'})):setThread(Target_N79751, erlang:get({This, canvasThread})) end)(erlang:get({This, gameCanvas})),
        (fun(Target_N79788) -> (erlang:get({Target_N79788, '$class'})):start(Target_N79788, erlang:get({This, canvasThread})) end)(erlang:get({This, threadFactoryUtil})),
        case ((erlang:get({This, '$class'})):getWait(This) =:= erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'})) of
            true ->
            (erlang:get({This, '$class'})):setWait(This, (erlang:get({This, '$class'})):getTempWait(This));
            false -> ok
        end.

preDemoProcess(This) ->
        case ((not (fun(Target_N79953) -> (erlang:get({Target_N79953, '$class'})):isInitialized(Target_N79953) end)(erlang:get({This, gameCanvas}))) orelse ((fun(Target_N79977) -> (erlang:get({Target_N79977, '$class'})):getTitle(Target_N79977) end)(erlang:get({This, gameCanvas})) =:= erlang:get(allbinary_java:static_key('NullGameCanvas', 'NO_GAME')))) of
            true ->
            case 'AllBinaryMediaManager':update() of
                true ->
                case (not (fun(Target_N80050) -> (erlang:get({Target_N80050, '$class'})):process(Target_N80050) end)('PrimaryPlayerQueueFactory':getInstance())) of
                    true ->
                    (fun(Target_N80083) -> (erlang:get({Target_N80083, '$class'})):process(Target_N80083) end)('SecondaryPlayerQueueFactory':getInstance());
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N80120) -> (erlang:get({Target_N80120, '$class'})):update(Target_N80120) end)(erlang:get({This, overlayPaintable})).

% throws Exception
process(This) ->
        'RunnableCanvas':process(This),
        (fun(Target_N80187) -> (erlang:get({Target_N80187, '$class'})):processInputList(Target_N80187) end)((erlang:get({This, '$class'})):getMenuInputProcessor(This)),
        (erlang:get({This, '$class'})):preDemoProcess(This),
        case (erlang:get({This, state}) =:= 0) of
            true ->
            IndexedAnimationBehavior = ((fun(Target_N80274) -> (erlang:get({Target_N80274, '$class'})):getAnimationBehavior(Target_N80274) end)((erlang:get({This, '$class'})):getSpecialAnimationInterface(This))),
            case (erlang:get({IndexedAnimationBehavior, loopIndex}) < 1) of
                true ->
                (fun(Target_N80359) -> (erlang:get({Target_N80359, '$class'})):setStartTimeTNT(Target_N80359) end)(erlang:get({This, timeDelayHelper}));
                false -> ok
            end,
            DemoGameMidlet = (erlang:get({This, '$class'})):getCustomCommandListener(This),
            case ((erlang:get({This, gameCanvas}) =/= 'NullGameCanvas':getInstance()) andalso (fun(Target_N80471) -> (erlang:get({Target_N80471, '$class'})):isGameOver(Target_N80471) end)(erlang:get({This, gameCanvas}))) of
                true ->
                (erlang:get({This, '$class'})):stopGameDemo(This),
                RandomLevel = (erlang:get({This, '$class'})):getNextRandom(This),
                GameInfo = (fun(Target_N80847) -> (erlang:get({Target_N80847, '$class'})):getGameInfo(Target_N80847) end)((fun(Target_N80854) -> (erlang:get({Target_N80854, '$class'})):getLayerManager(Target_N80854) end)(erlang:get({This, gameCanvas}))),
                (erlang:get({GameInfo, '$class'})):setCurrentLevel(GameInfo, RandomLevel),
                (fun(Target_N80928) -> (erlang:get({Target_N80928, '$class'})):setGameOver(Target_N80928, false) end)(erlang:get({This, gameCanvas})),
                (erlang:get({This, '$class'})):start(This);
                false ->
                case ((erlang:get({This, gameCanvas}) =:= 'NullGameCanvas':getInstance()) andalso (erlang:get({DemoGameMidlet, '$class'})):isReady(DemoGameMidlet)) of
                true ->
                case (not (fun(Target_N80559) -> (erlang:get({Target_N80559, '$class'})):isRunning(Target_N80559) end)(erlang:get({This, demoGameRunnable}))) of
                    true ->
                    (erlang:get({This, '$class'})):startDemoGame(This),
                    (fun(Target_N80606) -> (erlang:get({Target_N80606, '$class'})):setRunning(Target_N80606, true) end)(erlang:get({This, demoGameRunnable})),
                    Thread = (fun(Target_N80651) -> (erlang:get({Target_N80651, '$class'})):getInstanceForRunnable(Target_N80651, erlang:get({This, demoGameRunnable})) end)(erlang:get({This, threadFactoryUtil})),
                    (fun(Target_N80703) -> (erlang:get({Target_N80703, '$class'})):setThread(Target_N80703, Thread) end)(erlang:get({This, demoGameRunnable})),
                    (fun(Target_N80737) -> (erlang:get({Target_N80737, '$class'})):start(Target_N80737, Thread) end)(erlang:get({This, threadFactoryUtil}));
                    false -> ok
                end;
                false -> ok
            end
            end;
            false -> ok
        end.

% throws Exception
startDemoGame(This) ->
        'DemoCanvasProgressUtil':showProgress(This).

% throws Exception
stopGameDemo(This) ->
        case (erlang:get({This, gameCanvas}) =/= 'NullGameCanvas':getInstance()) of
            true ->
            (fun(Target_N81144) -> (erlang:get({Target_N81144, '$class'})):putF(Target_N81144, "Set Running False", This, "stopGameDemo") end)(erlang:get({This, logUtil})),
            (fun(Target_N81185) -> (erlang:get({Target_N81185, '$class'})):setRunning(Target_N81185, false) end)(erlang:get({This, gameCanvas}));
            false -> ok
        end,
        (fun(Target_N81218) -> (erlang:get({Target_N81218, '$class'})):join(Target_N81218, erlang:get({This, canvasThread})) end)('ThreadUtil':getInstance()).

showGamePaintable(This) ->
        METHOD_NAME = "showGamePaintable",
        'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'START'}), This, METHOD_NAME),
        IsDefault = 'J2MEUtil':isHTML(),
        case (((erlang:get({This, gameCanvas}) =/= 'NullGameCanvas':getInstance()) andalso ((((fun(Target_N81484) -> (erlang:get({Target_N81484, '$class'})):isRunning(Target_N81484) end)(erlang:get({This, gameCanvas})) orelse IsDefault) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))))) andalso (not ((fun(Target_N81542) -> (erlang:get({Target_N81542, '$class'})):getType(Target_N81542) end)(erlang:get({This, gameCanvas})) =:= erlang:get(allbinary_java:static_key('NullGameCanvas', 'TYPE'))))) of
            true ->
            erlang:put({This, gameRunnable}, erlang:get({erlang:get({This, gameCanvas}), gameRunnable})),
            'PreLogUtil':put("Showing Game", This, METHOD_NAME),
            (erlang:get({This, '$class'})):setPaintableInterface(This, erlang:get({This, gameCanvas}));
            false ->
            erlang:put({This, gameRunnable}, 'NullWaitGameRunnable':getInstance()),
            'PreLogUtil':put("Not Showing Game", This, METHOD_NAME),
            (erlang:get({This, '$class'})):setPaintableInterface(This, (erlang:get({This, '$class'})):getDefaultPaintableInterface(This))
        end.

isReadyForStateChange(This) ->
        ((not (fun(Target_N81852) -> (erlang:get({Target_N81852, '$class'})):isRunning(Target_N81852) end)(erlang:get({This, demoGameRunnable}))) andalso (fun(Target_N81872) -> (erlang:get({Target_N81872, '$class'})):isInitialized(Target_N81872) end)(erlang:get({This, gameCanvas}))).

% throws Exception
processGame(This) ->
        (fun(Target_N81922) -> (erlang:get({Target_N81922, '$class'})):run(Target_N81922) end)(erlang:get({This, gameRunnable})),
        case ((not (fun(Target_N81957) -> (erlang:get({Target_N81957, '$class'})):isComplete(Target_N81957) end)(erlang:get({This, specialAnimationInterface}))) andalso (erlang:get({This, '$class'})):isReadyForStateChange(This)) of
            true ->
            (fun(Target_N81997) -> (erlang:get({Target_N81997, '$class'})):nextFrame(Target_N81997) end)(erlang:get({This, specialAnimationInterface}));
            false -> ok
        end,
        case ((fun(Target_N82031) -> (erlang:get({Target_N82031, '$class'})):isTimeTNT(Target_N82031) end)(erlang:get({This, timeDelayHelper})) andalso (erlang:get({This, '$class'})):isReadyForStateChange(This)) of
            true ->
            (erlang:get({This, '$class'})):demoStateChange(This);
            false ->
            (erlang:get({This, '$class'})):process(This)
        end.

run(This) ->
        (fun(Target_N82154) -> (erlang:get({Target_N82154, '$class'})):putF(Target_N82154, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        try
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            Features = 'Features':getInstance(),
            OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Demo Thread"),
            (erlang:get({This, '$class'})):setCurrentThread(This),
            (erlang:get({This, '$class'})):setRunning(This, true),
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'})) of
                true ->
                (erlang:get({ProgressCanvas, '$class'})):'end'(ProgressCanvas);
                false ->
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Demo Thread Running")
            end,
            (fun(Target_N82563) -> (erlang:get({Target_N82563, '$class'})):initOnRun(Target_N82563, This, (erlang:get({This, '$class'})):getCustomCommandListener(This)) end)(erlang:get({This, fullScreenUtil})),
            (erlang:get({This, '$class'})):initMenu(This),
            (erlang:get({This, '$class'})):initPostPaint(This),
            (erlang:get({This, '$class'})):updateDemoState(This),
            case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'})) of
                true ->
                (fun Loop() -> case ((erlang:get({This, gameCanvas}) =:= 'NullGameCanvas':getInstance()) orelse (not (fun(Target_N82795) -> (erlang:get({Target_N82795, '$class'})):isInitialized(Target_N82795) end)(erlang:get({This, gameCanvas})))) of true ->
                    (fun(Target_N82699) -> (erlang:get({Target_N82699, '$class'})):setStartTimeTNT(Target_N82699) end)(erlang:get({This, loopTimeHelper})),
                    (erlang:get({This, '$class'})):processGame(This),
                    (erlang:get({This, '$class'})):processLoopSleep(This),
                    Loop();
                false -> ok end end)(),
                erlang:put({local, ?MODULE, 'N82143', demoGameRunnable}, 'DemoGameRunnable':new(This)),
                erlang:put({local, ?MODULE, 'N82143', currentDisplayableFactory}, 'CurrentDisplayableFactory':getInstance()),
                (fun(Target_N82930) -> (erlang:get({Target_N82930, '$class'})):setRunnable(Target_N82930, erlang:get({local, ?MODULE, 'N82143', demoGameRunnable})) end)(erlang:get({local, ?MODULE, 'N82143', currentDisplayableFactory})),
                (fun(Target_N82961) -> (erlang:get({Target_N82961, '$class'})):setMyCanvas(Target_N82961, This) end)(erlang:get({local, ?MODULE, 'N82143', currentDisplayableFactory})),
                (fun(Target_N82987) -> (erlang:get({Target_N82987, '$class'})):onResume(Target_N82987) end)('OpenGLThreadUtil':getInstance());
                false -> ok
            end,
            case ((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'})) orelse 'J2MEUtil':isHTML()) of
                true ->
                erlang:put({local, ?MODULE, 'N82143', demoGameRunnable}, 'DemoGameRunnable':new(This)),
                erlang:put({local, ?MODULE, 'N82143', currentDisplayableFactory}, 'CurrentDisplayableFactory':getInstance()),
                (fun(Target_N83259) -> (erlang:get({Target_N83259, '$class'})):setRunnable(Target_N83259, erlang:get({local, ?MODULE, 'N82143', demoGameRunnable})) end)(erlang:get({local, ?MODULE, 'N82143', currentDisplayableFactory})),
                (fun(Target_N83290) -> (erlang:get({Target_N83290, '$class'})):setMyCanvas(Target_N83290, This) end)(erlang:get({local, ?MODULE, 'N82143', currentDisplayableFactory}));
                false ->
                (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                    (erlang:get({This, '$class'})):run3(This),
                    Loop();
                false -> ok end end)(),
                (erlang:get({This, '$class'})):'end'(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N83331) -> (erlang:get({Target_N83331, '$class'})):put(Target_N83331, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N83428) -> (erlang:get({Target_N83428, '$class'})):putF(Target_N83428, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

% throws Exception
run3(This) ->
        (fun(Target_N83531) -> (erlang:get({Target_N83531, '$class'})):setStartTimeTNT(Target_N83531) end)(erlang:get({This, loopTimeHelper})),
        (erlang:get({This, '$class'})):processGame(This),
        (erlang:get({This, '$class'})):processLoopSleep(This).

setRunning(This, Running) when is_boolean(Running) ->
        'RunnableCanvas':setRunning(This, Running),
        try
            Features = 'Features':getInstance(),
            OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
            case Running of
                true ->
                ok;
                false ->
                case ((((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'})) orelse 'J2MEUtil':isHTML())) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))) of
                    true ->
                    CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
                    (erlang:get({CurrentDisplayableFactory, '$class'})):clearRunnable(CurrentDisplayableFactory),
                    (erlang:get({This, '$class'})):'end'(This);
                    false -> ok
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N83973) -> (erlang:get({Target_N83973, '$class'})):put(Target_N83973, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'SET_RUNNING'}), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) ->
    'RunnableCanvas':setRunning(This, Argument1).

% throws Exception
'end'(This) ->
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        Features = 'Features':getInstance(),
        (fun(Target_N84306) -> (erlang:get({Target_N84306, '$class'})):add(Target_N84306, (fun(Target_N84326) -> (erlang:get({Target_N84326, '$class'})):toString(Target_N84326) end)((fun(Target_N84333) -> (erlang:get({Target_N84333, '$class'})):append(Target_N84333, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N84340) -> (erlang:get({Target_N84340, '$class'})):append(Target_N84340, (fun(Target_N84388) -> (erlang:get({Target_N84388, '$class'})):toString(Target_N84388) end)(erlang:get({This, baseGameStatistics}))) end)((fun(Target_N84347) -> (erlang:get({Target_N84347, '$class'})):append(Target_N84347, erlang:get(allbinary_java:static_key('DemoCanvas', 'BOT_GAME_STATS'))) end)('StringMaker':new()))))) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N84444) -> (erlang:get({Target_N84444, '$class'})):init(Target_N84444) end)(erlang:get({This, baseGameStatistics})),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'})) of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas);
            false -> ok
        end,
        (fun(Target_N84541) -> (erlang:get({Target_N84541, '$class'})):putF(Target_N84541, "Demo End", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):close(This),
        (fun(Target_N84608) -> (erlang:get({Target_N84608, '$class'})):removeListener(Target_N84608, This) end)('DisplayChangeEventHandler':getInstance()),
        (erlang:get({This, '$class'})):stopGameDemo(This).

setGameState(This, GameState) ->
        ok.

getGameState(This) ->
        erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'}).

getGameCanvasRunnableInterface(This) ->
        erlang:get({This, gameCanvas}).

isDemoLoading(This) ->
        try
        GameCanvas = erlang:get({This, gameCanvas}),
        case (GameCanvas =:= 'NullGameCanvas':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            case (erlang:get({GameCanvas, '$class'})):isInitialized(GameCanvas) of
            true ->
            throw({'$return', false});
            false -> ok
        end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getState(This) ->
        erlang:get({This, state}).

setState(This, State) when is_integer(State) ->
        erlang:put({This, state}, State);
setState(This, Argument1) ->
    'RunnableCanvas':setState(This, Argument1).

isHighScoreSubmitted(This) ->
        (fun(Target_N85119) -> (erlang:get({Target_N85119, '$class'})):putF(Target_N85119, "Wow the AI got a high score!", This, "isHighScoreSubmitted") end)(erlang:get({This, logUtil})),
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
        ((fun(Target_N86257) -> (erlang:get({Target_N86257, '$class'})):isAnyThreed(Target_N86257) end)('OpenGLFeatureUtil':getInstance()) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))).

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

getType(This) ->
        erlang:get(allbinary_java:static_key('DemoCanvas', 'TYPE')).

getTitle(This) ->
        'RunnableCanvas':getTitle(This).

isPaused(This) ->
        'RunnableCanvas':isPaused(This).

