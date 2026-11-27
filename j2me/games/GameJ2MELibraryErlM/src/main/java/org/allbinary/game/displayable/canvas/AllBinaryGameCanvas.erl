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
% import javax.microedition.lcdui.ChoiceGroup
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpItem
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.business.advertisement.GameAdStateFactory
% import org.allbinary.canvas.BaseGameStatistics
% import org.allbinary.canvas.GameStatisticsFactory
% import org.allbinary.canvas.Processor
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.game.GameAdState
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameStrings
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.Intermission
% import org.allbinary.game.IntermissionCompositeInterface
% import org.allbinary.game.IntermissionEnableListenerInterface
% import org.allbinary.game.IntermissionInterface
% import org.allbinary.game.PlayerTypesFactory
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.InGameFeatures
% import org.allbinary.game.configuration.InGameOptionsForm
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.event.GameInitializedEvent
% import org.allbinary.game.configuration.event.GameInitializedEventHandler
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.configuration.feature.GameFeatureUtil
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.configuration.feature.SensorFeatureFactory
% import org.allbinary.game.configuration.feature.TouchFeatureFactory
% import org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory
% import org.allbinary.game.init.BasicBuildGameInitializerFactory
% import org.allbinary.game.init.GameInitializationUtil
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.InputProcessor
% import org.allbinary.game.input.NoPlayerGameInput
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.paint.ColorFillBasePaintable
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.game.resource.ResourceLoadingLevel
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoresHelperBaseInterface
% import org.allbinary.game.score.HighScoresFactoryInterface
% import org.allbinary.game.score.HighScoresPaintable
% import org.allbinary.game.score.NullHighScoresSingletonFactory
% import org.allbinary.game.score.displayable.HighScoreTextBox
% import org.allbinary.game.state.GameState
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.ScreenCapture
% import org.allbinary.graphics.ScreenCaptureFactory
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory
% import org.allbinary.graphics.form.FormPaintable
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
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.image.opengles.OpenGLImageSpecificFactory
% import org.allbinary.input.gyro.SensorGameUpdateProcessor
% import org.allbinary.input.gyro.SingleSensorGameUpdateProcessor
% import org.allbinary.input.motion.button.BaseTouchInput
% import org.allbinary.input.motion.button.NoButtonsTouchInputFactory
% import org.allbinary.input.motion.button.TouchButtonFactory
% import org.allbinary.input.motion.button.TouchButtonsPaintableFactory
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.SecondaryThreadPool
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('AllBinaryGameCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinaryGameCanvasInterface
% implements GameCanvasRunnableInterface
% implements MenuListener
% implements IntermissionCompositeInterface
% implements IntermissionEnableListenerInterface
% implements PopupMenuInterface
% implements DisplayChangeEventListener
% implements UpdateMyFontInterface
-allbinary_super(['RunnableCanvas']).
-allbinary_implements(['AllBinaryGameCanvasInterface', 'GameCanvasRunnableInterface', 'MenuListener', 'IntermissionCompositeInterface', 'IntermissionEnableListenerInterface', 'PopupMenuInterface', 'DisplayChangeEventListener', 'UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RunnableCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, id}, 0),
    erlang:put({?MODULE, 'TYPE'}, 2),
    ok.

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, touchFeatureFactory}, 'TouchFeatureFactory':getInstance()),
    erlang:put({This, openGLFeatureFactory}, 'OpenGLFeatureFactory':getInstance()),
    erlang:put({This, touchButtonFactory}, 'TouchButtonFactory':getInstance()),
    erlang:put({This, gameAdStateFactory}, 'GameAdStateFactory':getInstance()),
    erlang:put({This, gameStrings}, 'GameStrings':getInstance()),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, gameTickDisplayInfoSingleton}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, gameRunnable}, 'GameCanvasRunnable':new(This)),
    erlang:put({This, gamePauseRunnable}, 'GameCanvasPauseRunnable':new(This)),
    erlang:put({This, formUtil}, 'FormUtil':getInstance()),
    erlang:put({This, myFormUtil}, 'MyFormUtil':getInstance()),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, gameSpecificPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, sensorGameUpdateProcessor}, 'SingleSensorGameUpdateProcessor':new()),
    erlang:put({This, endGameInfo}, 'EndGameInfo':new()),
    erlang:put({This, startIntermissionInterface}, 'Intermission':new()),
    erlang:put({This, endLevelIntermissionInterface}, 'Intermission':new()),
    erlang:put({This, gameLayerManager}, 'AllBinaryGameLayerManager':getNullInstance()),
    erlang:put({This, gameState}, erlang:get({erlang:get({This, gameStateFactory}), 'NO_GAME_STATE'})),
    allbinary_java:init_field(This, gameOver, false),
    allbinary_java:init_field(This, initialized, false),
    erlang:put({This, gameStateTimeHelper}, 'TimeDelayHelper':new(0)),
    allbinary_java:init_field(This, highScoresHelper, undefined),
    allbinary_java:init_field(This, highScoreSubmitted, false),
    erlang:put({This, realHighScoresPaintable}, 'HighScoresPaintable':new()),
    erlang:put({This, highScoresPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, localPlayerGameInputList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, isCheating, false),
    erlang:put({This, hashtable}, erlang:get({erlang:get({This, stdUtil}), 'NULL_TABLE'})),
    allbinary_java:init_field(This, isSingleKeyRepeatableProcessing, false),
    erlang:put({This, gameInitializationInterfaceFactoryInterface}, erlang:get(allbinary_java:static_key('BasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY'))),
    erlang:put({This, touchButtonsPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, touchPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, cheatProcessor}, 'NoPlayerGameInput':getInstance()),
    erlang:put({This, gameInputProcessor}, 'Processor':getInstance()),
    erlang:put({This, endGameProcessor}, 'Processor':getInstance()),
    erlang:put({This, realEndGameProcessor}, 'Processor':getInstance()),
    erlang:put({This, startIntermissionProcessor}, 'Processor':getInstance()),
    erlang:put({This, realStartIntermissionProcessor}, 'Processor':getInstance()),
    erlang:put({This, endGamePaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, endGameStatePaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, nonBotPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, intermissionPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, startIntermissionPaintable}, 'NullInitUpdatePaintable':getInstance()),
    erlang:put({This, mainStateProcessor}, 'Processor':getInstance()),
    erlang:put({This, processGameProcessor}, 'Processor':getInstance()),
    allbinary_java:init_field(This, highScoresFactoryInterface, undefined),
    allbinary_java:init_field(This, startLevel, 0),
    erlang:put({This, mainMenuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, popupMenuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, menuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, menuForm}, 'ScrollSelectionForm':getNullScrollSelectionForm()),
    erlang:put({This, formPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, openMenuPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, menuPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, currentTouchInputFactory}, 'NoButtonsTouchInputFactory':getInstance()),
    erlang:put({This, colorFillPaintable}, (fun(Target_N72322) -> (erlang:get({Target_N72322, '$class'})):getInstance(Target_N72322, erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), true) end)('ColorFillPaintableFactory':getInstance())),
    erlang:put({This, baseGameStatistics}, 'GameStatisticsFactory':getInstance()),
    erlang:put({This, primaryPlayerQueue}, 'PrimaryPlayerQueueFactory':getInstance()),
    erlang:put({This, secondaryPlayerQueue}, 'SecondaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'BUILD_GAME'}, "buildGame"),
    erlang:put({This, gameTypeFactory}, 'GameTypeFactory':getInstance()),
    erlang:put({This, screenCapture}, 'ScreenCaptureFactory':getInstance()),
    erlang:put({This, basicMotionGesturesHandler}, 'BasicMotionGesturesHandler':getInstance()),
    erlang:put({This, gameKeyEventHandler}, 'GameKeyEventHandler':getInstance()),
    allbinary_java:init_field(This, gameBehavior, undefined),
    allbinary_java:init_field(This, menuBehavior, undefined),
    erlang:put({This, progressPaintable}, 'ProgressCanvasFactory':getLazyInstance()),
    allbinary_java:init_field(This, fontHeightP, 0),
    erlang:put({This, gameCanvasStartListener}, erlang:get(allbinary_java:static_key('NullDemoPaintable', 'NULL_DEMO_PAINTABLE'))),
    erlang:put({This, rawGameInputProcessor}, 'GameCanvasInputProcessor':new(This)),
    erlang:put({This, rawInputProcessor}, 'FormInputProcessor':new(This)),
    erlang:put({This, inputProcessor}, (erlang:get({This, '$class'})):getRawGameInputProcessor(This)),
    erlang:put({This, 'YIELD_SLEEP'}, 100),
    ok.


new(CommandListener, GameLayerManager, HighScoresFactoryInterface, GameInitializationInterfaceFactoryInterface, Buffered) when is_boolean(Buffered) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, GameLayerManager, HighScoresFactoryInterface, GameInitializationInterfaceFactoryInterface, Buffered),
    This.

'$init'(This, CommandListener, GameLayerManager, HighScoresFactoryInterface, GameInitializationInterfaceFactoryInterface, Buffered) when is_boolean(Buffered) ->
        'RunnableCanvas':'$init'(This, CommandListener, erlang:get({'CanvasStrings':getInstance(), 'EMPTY_CHILD_NAME_LIST'}), true),
        init_fields(This),
        erlang:put({This, highScoresHelper}, (erlang:get({HighScoresFactoryInterface, '$class'})):createHighScoresHelper(HighScoresFactoryInterface)),
        erlang:put({This, gameInitializationInterfaceFactoryInterface}, GameInitializationInterfaceFactoryInterface),
        (erlang:get({This, '$class'})):init(This, GameLayerManager, Buffered),
        erlang:put({This, highScoresFactoryInterface}, HighScoresFactoryInterface),
        case (((fun(Target_N73104) -> (erlang:get({Target_N73104, '$class'})):getGameType(Target_N73104) end)((fun(Target_N73111) -> (erlang:get({Target_N73111, '$class'})):getGameInfo(Target_N73111) end)(erlang:get({This, gameLayerManager}))) =:= erlang:get({erlang:get({This, gameTypeFactory}), 'BOT'})) orelse ((fun(Target_N73155) -> (erlang:get({Target_N73155, '$class'})):getGameType(Target_N73155) end)((fun(Target_N73162) -> (erlang:get({Target_N73162, '$class'})):getGameInfo(Target_N73162) end)(erlang:get({This, gameLayerManager}))) =:= erlang:get({erlang:get({This, gameTypeFactory}), 'NONE'}))) of
            true ->
            erlang:put({This, gameBehavior}, 'DemoGameBehavior':getInstance()),
            erlang:put({This, menuBehavior}, 'BaseMenuBehavior':getInstance());
            false ->
            erlang:put({This, gameBehavior}, 'BaseGameBehavior':getInstance()),
            erlang:put({This, menuBehavior}, (erlang:get({This, '$class'})):getInGameMenuBehavior(This))
        end,
        (erlang:get({This, '$class'})):initPopupMenu(This),
        (erlang:get({This, '$class'})):initMenu(This),
        (erlang:get({This, '$class'})):initSpecialPaint(This),
        (fun(Target_N73405) -> (erlang:get({Target_N73405, '$class'})):addListenerInterface(Target_N73405, This) end)('DisplayChangeEventHandler':getInstance()).

updateMeasurement(This, Graphics) ->
        try
            Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
            (fun(Target_N73650) -> (erlang:get({Target_N73650, '$class'})):putF(Target_N73650, (fun(Target_N73670) -> (erlang:get({Target_N73670, '$class'})):toString(Target_N73670) end)((fun(Target_N73677) -> (erlang:get({Target_N73677, '$class'})):appendint(Target_N73677, trunc((erlang:get({Font, '$class'})):getHeight(Font))) end)((fun(Target_N73684) -> (erlang:get({Target_N73684, '$class'})):append(Target_N73684, erlang:get({erlang:get({This, canvasStrings}), 'FD_HEIGHT'})) end)((fun(Target_N73691) -> (erlang:get({Target_N73691, '$class'})):appendint(Target_N73691, trunc('MyFontProcessor':defaultCharWidth(Font))) end)((fun(Target_N73698) -> (erlang:get({Target_N73698, '$class'})):append(Target_N73698, erlang:get({erlang:get({This, canvasStrings}), 'FD_WIDTH'})) end)((fun(Target_N73705) -> (erlang:get({Target_N73705, '$class'})):append(Target_N73705, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, fontHeightP}, (erlang:get({Font, '$class'})):getHeight(Font)),
            (fun(Target_N73909) -> (erlang:get({Target_N73909, '$class'})):updateMeasurement(Target_N73909, Graphics) end)(erlang:get({This, myFormUtil})),
            PopupMenuRectangle = (fun(Target_N73958) -> (erlang:get({Target_N73958, '$class'})):getPopupMenuRectangle(Target_N73958) end)(erlang:get({This, myFormUtil})),
            BasicPopupMenuPaintable = ((erlang:get({This, '$class'})):getOpenMenuPaintable(This)),
            (erlang:get({BasicPopupMenuPaintable, '$class'})):init(BasicPopupMenuPaintable, PopupMenuRectangle),
            case ((erlang:get({This, '$class'})):getPopupMenuInputProcessor(This) =/= 'NoMenuInputProcessor':getInstance()) of
                true ->
                PopupMenuInputProcessor = ((erlang:get({This, '$class'})):getPopupMenuInputProcessor(This)),
                (erlang:get({PopupMenuInputProcessor, '$class'})):init(PopupMenuInputProcessor, PopupMenuRectangle);
                false -> ok
            end,
            erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74276) -> (erlang:get({Target_N74276, '$class'})):put(Target_N74276, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end.

getInGameMenuBehavior(This) ->
        'InGameMenuBehavior':getInstance().

setCurrentThread(This) ->
        case 'J2MEUtil':isHTML() of
            true ->
            'RunnableCanvas':setCurrentThreadFake(This);
            false ->
            'RunnableCanvas':setCurrentThread(This)
        end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (fun(Target_N74707) -> (erlang:get({Target_N74707, '$class'})):putF(Target_N74707, (fun(Target_N74727) -> (erlang:get({Target_N74727, '$class'})):toString(Target_N74727) end)((fun(Target_N74734) -> (erlang:get({Target_N74734, '$class'})):append(Target_N74734, (fun(Target_N74785) -> (erlang:get({Target_N74785, '$class'})):toString(Target_N74785) end)('DisplayInfoSingleton':getInstance())) end)((fun(Target_N74741) -> (erlang:get({Target_N74741, '$class'})):append(Target_N74741, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
            (fun(Target_N74871) -> (erlang:get({Target_N74871, '$class'})):onDisplayChangeEvent(Target_N74871, This, DisplayChangeEvent) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74920) -> (erlang:get({Target_N74920, '$class'})):put(Target_N74920, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateMenuFromEvent(This, DisplayChangeEvent) ->
        FormType = (fun(Target_N75095) -> (erlang:get({Target_N75095, '$class'})):getFormType(Target_N75095) end)('FormTypeFactory':getInstance()),
        Rectangle = (fun(Target_N75157) -> (erlang:get({Target_N75157, '$class'})):createFormRectangle(Target_N75157) end)(erlang:get({This, formUtil})),
        (fun(Target_N75196) -> (erlang:get({Target_N75196, '$class'})):init(Target_N75196, Rectangle, FormType) end)(erlang:get({This, menuForm})),
        case (erlang:get({This, currentTouchInputFactory}) =/= 'NoButtonsTouchInputFactory':getInstance()) of
            true ->
            (fun(Target_N75278) -> (erlang:get({Target_N75278, '$class'})):toggle(Target_N75278, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N75309) -> (erlang:get({Target_N75309, '$class'})):getList(Target_N75309) end)(erlang:get({This, currentTouchInputFactory}))) end)(erlang:get({This, touchButtonFactory}));
            false -> ok
        end,
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

% throws Exception
processSleep(This) ->
        'RunnableCanvas':processSleep(This),
        case 'AllBinaryMediaManager':update() of
            true ->
            case (not (fun(Target_N75486) -> (erlang:get({Target_N75486, '$class'})):process(Target_N75486) end)(erlang:get({This, primaryPlayerQueue}))) of
                true ->
                (fun(Target_N75514) -> (erlang:get({Target_N75514, '$class'})):process(Target_N75514) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end;
            false -> ok
        end,
        case ((fun(Target_N75547) -> (erlang:get({Target_N75547, '$class'})):processInputList(Target_N75547) end)(erlang:get({This, menuInputProcessor})) =/= (-1)) of
            true ->
            (fun(Target_N75584) -> (erlang:get({Target_N75584, '$class'})):process(Target_N75584) end)(erlang:get({This, runnableCanvasRefreshHelper}));
            false -> ok
        end.

% throws Exception
initPopupMenu(This) ->
        case (erlang:get({This, popupMenuInputProcessor}) =:= 'NoMenuInputProcessor':getInstance()) of
            true ->
            Features = 'Features':getInstance(),
            PopupMenuRectangle = (fun(Target_N75773) -> (erlang:get({Target_N75773, '$class'})):getPopupMenuRectangle(Target_N75773) end)(erlang:get({This, myFormUtil})),
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'TOUCH_ENABLED'})) of
                true ->
                (erlang:get({This, '$class'})):setOpenMenuPaintable(This, 'BasicPopupMenuPaintable':new(PopupMenuRectangle, (fun(Target_N75895) -> (erlang:get({Target_N75895, '$class'})):getBackgroundBasicColor(Target_N75895) end)(erlang:get({This, gameLayerManager})), (fun(Target_N75914) -> (erlang:get({Target_N75914, '$class'})):getForegroundBasicColor(Target_N75914) end)(erlang:get({This, gameLayerManager})))),
                (erlang:get({This, '$class'})):setPopupMenuInputProcessor(This, 'PopupMenuInputProcessor':new('BasicArrayListD':new(), (-1), This, PopupMenuRectangle));
                false -> ok
            end;
            false ->
            ok
        end.

initMenu(This) ->
        try
            (fun(Target_N76064) -> (erlang:get({Target_N76064, '$class'})):initMenu(Target_N76064, This) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76109) -> (erlang:get({Target_N76109, '$class'})):put(Target_N76109, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initMenu", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
initMenu2(This) ->
        (erlang:get({This, '$class'})):closeMenu(This),
        FormType = (fun(Target_N76250) -> (erlang:get({Target_N76250, '$class'})):getFormType(Target_N76250) end)('FormTypeFactory':getInstance()),
        GameLimitedCommandTextItemArrayFactory = 'GameLimitedCommandTextItemArrayFactory':getInstance(),
        CommandTextItemArrayFactory = (erlang:get({GameLimitedCommandTextItemArrayFactory, '$class'})):getCommandTextItemArrayFactory(GameLimitedCommandTextItemArrayFactory),
        Items = (erlang:get({CommandTextItemArrayFactory, '$class'})):getInstance(CommandTextItemArrayFactory, (erlang:get({This, '$class'})):getCommandStack(This), (fun(Target_N76436) -> (erlang:get({Target_N76436, '$class'})):getBackgroundBasicColor(Target_N76436) end)(erlang:get({This, gameLayerManager})), (fun(Target_N76455) -> (erlang:get({Target_N76455, '$class'})):getForegroundBasicColor(Target_N76455) end)(erlang:get({This, gameLayerManager}))),
        Rectangle = (fun(Target_N76515) -> (erlang:get({Target_N76515, '$class'})):createFormRectangle(Target_N76515) end)(erlang:get({This, formUtil})),
        (erlang:get({This, '$class'})):setMenuForm(This, 'CommandCurrentSelectionFormFactory':getInstance(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), Items, Rectangle, FormType, 25, false, (fun(Target_N76639) -> (erlang:get({Target_N76639, '$class'})):getBackgroundBasicColor(Target_N76639) end)(erlang:get({This, gameLayerManager})), (fun(Target_N76658) -> (erlang:get({Target_N76658, '$class'})):getForegroundBasicColor(Target_N76658) end)(erlang:get({This, gameLayerManager})))),
        ScrollSelectionForm = (erlang:get({This, '$class'})):getMenuForm(This),
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'TOUCH_ENABLED'})) of
            true ->
            erlang:put({This, mainMenuInputProcessor}, 'PopupCommandFormInputProcessor':new('BasicArrayListD':new(), (-1), This, ScrollSelectionForm, (erlang:get({This, '$class'})):getPopupMenuInputProcessor(This)));
            false ->
            ok
        end,
        (erlang:get({This, '$class'})):setMenuInputProcessor(This, (erlang:get({This, '$class'})):getPopupMenuInputProcessor(This)),
        case (ScrollSelectionForm =/= 'ScrollSelectionFormNoneFactory':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):setFormPaintable(This, 'FormPaintable':new(ScrollSelectionForm));
            false ->
            ok
        end,
        (erlang:get({This, '$class'})):closeMenu(This).

updateMenu(This) ->
        try
            (fun(Target_N77106) -> (erlang:get({Target_N77106, '$class'})):updateMenu(Target_N77106, This) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77147) -> (erlang:get({Target_N77147, '$class'})):put(Target_N77147, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initMenu", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateMenu2(This) ->
        ScrollSelectionForm = (erlang:get({This, '$class'})):getMenuForm(This),
        (erlang:get({ScrollSelectionForm, '$class'})):deleteAll(ScrollSelectionForm),
        GameLimitedCommandTextItemArrayFactory = 'GameLimitedCommandTextItemArrayFactory':getInstance(),
        CommandTextItemArrayFactory = (erlang:get({GameLimitedCommandTextItemArrayFactory, '$class'})):getCommandTextItemArrayFactory(GameLimitedCommandTextItemArrayFactory),
        Items = (erlang:get({CommandTextItemArrayFactory, '$class'})):getInstance(CommandTextItemArrayFactory, (erlang:get({This, '$class'})):getCommandStack(This), (fun(Target_N77462) -> (erlang:get({Target_N77462, '$class'})):getBackgroundBasicColor(Target_N77462) end)(erlang:get({This, gameLayerManager})), (fun(Target_N77481) -> (erlang:get({Target_N77481, '$class'})):getForegroundBasicColor(Target_N77481) end)(erlang:get({This, gameLayerManager}))),
        Size = array:size(Items),
        lists:foreach(fun(Index) ->
            (erlang:get({ScrollSelectionForm, '$class'})):append(ScrollSelectionForm, array:get(Index, Items))
        end, lists:seq(0, Size - 1)),
        FormType = (fun(Target_N77704) -> (erlang:get({Target_N77704, '$class'})):getFormType(Target_N77704) end)('FormTypeFactory':getInstance()),
        Rectangle = (fun(Target_N77762) -> (erlang:get({Target_N77762, '$class'})):createFormRectangle(Target_N77762) end)(erlang:get({This, formUtil})),
        (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle, FormType).

pause(This) ->
        (fun(Target_N77876) -> (erlang:get({Target_N77876, '$class'})):pause(Target_N77876, This) end)(erlang:get({This, gameBehavior})),
        (erlang:get({This, '$class'})):closeMenu(This),
        'RunnableCanvas':pause(This),
        (fun(Target_N77939) -> (erlang:get({Target_N77939, '$class'})):toggle(Target_N77939, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N77970) -> (erlang:get({Target_N77970, '$class'})):getImmutableInstance(Target_N77970) end)('BasicArrayListUtil':getInstance())) end)(erlang:get({This, touchButtonFactory})),
        (fun(Target_N78000) -> (erlang:get({Target_N78000, '$class'})):gc(Target_N78000) end)(erlang:get({This, tsUtil})).

unPause(This) ->
        (fun(Target_N78063) -> (erlang:get({Target_N78063, '$class'})):putF(Target_N78063, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'UNPAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):closeMenu(This),
        (fun(Target_N78149) -> (erlang:get({Target_N78149, '$class'})):gc(Target_N78149) end)(erlang:get({This, tsUtil})),
        'RunnableCanvas':unPause(This),
        (fun(Target_N78187) -> (erlang:get({Target_N78187, '$class'})):toggle(Target_N78187, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N78218) -> (erlang:get({Target_N78218, '$class'})):getImmutableInstance(Target_N78218) end)('BasicArrayListUtil':getInstance())) end)(erlang:get({This, touchButtonFactory})),
        (fun(Target_N78248) -> (erlang:get({Target_N78248, '$class'})):unPause(Target_N78248, This) end)(erlang:get({This, gameBehavior})).

isPausable(This) ->
        try
        case ((fun(Target_N78321) -> (erlang:get({Target_N78321, '$class'})):getUsedRunnable(Target_N78321) end)('CurrentDisplayableFactory':getInstance()) =:= 'NullWaitGameRunnable':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
popupMenu(This) ->
        (fun(Target_N78437) -> (erlang:get({Target_N78437, '$class'})):popupMenu(Target_N78437, This) end)(erlang:get({This, menuBehavior})).

% throws Exception
popupMenu2(This) ->
        (fun(Target_N78513) -> (erlang:get({Target_N78513, '$class'})):add(Target_N78513, 'SelectSound':getInstance()) end)(erlang:get({This, primaryPlayerQueue})),
        (erlang:get({This, '$class'})):setMenuPaintable(This, (erlang:get({This, '$class'})):getFormPaintable(This)),
        (erlang:get({This, '$class'})):setMenuInputProcessor(This, erlang:get({This, mainMenuInputProcessor})),
        (fun(Target_N78617) -> (erlang:get({Target_N78617, '$class'})):addListenerInterface(Target_N78617, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N78654) -> (erlang:get({Target_N78654, '$class'})):addListener(Target_N78654, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})).

% throws Exception
toggleMenu(This) ->
        (fun(Target_N78727) -> (erlang:get({Target_N78727, '$class'})):putF(Target_N78727, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'TOGGLE_MENU'})) end)(erlang:get({This, logUtil})),
        case ((erlang:get({This, '$class'})):getMenuPaintable(This) =:= (erlang:get({This, '$class'})):getOpenMenuPaintable(This)) of
            true ->
            (erlang:get({This, '$class'})):pause(This),
            (erlang:get({This, '$class'})):updateMenu(This),
            (erlang:get({This, '$class'})):popupMenu(This);
            false ->
            case ((erlang:get({This, '$class'})):getMenuPaintable(This) =:= (erlang:get({This, '$class'})):getFormPaintable(This)) of
            true ->
            (fun(Target_N78859) -> (erlang:get({Target_N78859, '$class'})):add(Target_N78859, 'SelectSound':getInstance()) end)(erlang:get({This, primaryPlayerQueue})),
            (erlang:get({This, '$class'})):unPause(This);
            false -> ok
        end
        end.

closeMenu(This) ->
        (fun(Target_N79019) -> (erlang:get({Target_N79019, '$class'})):closeMenu(Target_N79019, This) end)(erlang:get({This, menuBehavior})).

closeMenu2(This) ->
        (erlang:get({This, '$class'})):setMenuPaintable(This, (erlang:get({This, '$class'})):getOpenMenuPaintable(This)),
        (fun(Target_N79117) -> (erlang:get({Target_N79117, '$class'})):removeListener(Target_N79117, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79154) -> (erlang:get({Target_N79154, '$class'})):removeListener(Target_N79154, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (erlang:get({This, '$class'})):setMenuInputProcessor(This, (erlang:get({This, '$class'})):getPopupMenuInputProcessor(This)).

open(This) ->
        (fun(Target_N79245) -> (erlang:get({Target_N79245, '$class'})):addListenerInterface(Target_N79245, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79286) -> (erlang:get({Target_N79286, '$class'})):addListener(Target_N79286, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})).

close(This) ->
        (fun(Target_N79359) -> (erlang:get({Target_N79359, '$class'})):removeListener(Target_N79359, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79400) -> (erlang:get({Target_N79400, '$class'})):removeListener(Target_N79400, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (fun(Target_N79437) -> (erlang:get({Target_N79437, '$class'})):clear(Target_N79437) end)(erlang:get({This, primaryPlayerQueue})),
        (fun(Target_N79460) -> (erlang:get({Target_N79460, '$class'})):clear(Target_N79460) end)(erlang:get({This, secondaryPlayerQueue})).

% throws Exception
processorInit(This) ->
        (erlang:get({This, '$class'})):setMainStateProcessor(This, 'Processor':getInstance()),
        (erlang:get({This, '$class'})):setProcessGameProcessorInit(This).

setProcessGameProcessorInit(This) ->
        (erlang:get({This, '$class'})):setProcessGameProcessor(This, 'GameProcessor':new(This)).

initSpecialPaint(This) ->
        (fun(Target_N79665) -> (erlang:get({Target_N79665, '$class'})):initSpecialPaint(Target_N79665, This) end)(erlang:get({This, menuBehavior})).

% throws Exception
init(This, GameLayerManager, Buffered) when is_boolean(Buffered) ->
        (fun(Target_N79719) -> (erlang:get({Target_N79719, '$class'})):setStartTimeTNT(Target_N79719) end)(erlang:get({This, gameStateTimeHelper})),
        (erlang:get({This, '$class'})):setHighScoreSubmitted(This, false),
        (erlang:get({This, '$class'})):setLayerManager(This, GameLayerManager),
        case (not Buffered) of
            true ->
            BUFF_MESSAGE = "XXX Not Buffering Causes Concurrency Issues XXX",
            (fun(Target_N79883) -> (erlang:get({Target_N79883, '$class'})):putF(Target_N79883, BUFF_MESSAGE, This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false ->
            erlang:error({'Exception', "Buffering is disabled"})
        end,
        (erlang:get({This, '$class'})):setGameInputProcessor(This, 'Processor':getInstance()),
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GameFeatureFactory':getInstance(), 'CHEATING'})) of
            true ->
            erlang:put({This, isCheating}, true),
            erlang:put({This, cheatProcessor}, 'CheatGameInputProcessor':new(This)),
            (fun(Target_N80214) -> (erlang:get({Target_N80214, '$class'})):addListener(Target_N80214, erlang:get({This, cheatProcessor})) end)(erlang:get({This, gameKeyEventHandler}));
            false ->
            erlang:put({This, isCheating}, false),
            erlang:put({This, cheatProcessor}, 'NoPlayerGameInput':getInstance())
        end,
        erlang:put({This, realEndGameProcessor}, 'EndGameProcessor':new(This)),
        (erlang:get({This, '$class'})):setEndGameProcessor(This, 'Processor':getInstance()),
        erlang:put({This, realStartIntermissionProcessor}, 'StartIntermissionProcessor':new(This)),
        erlang:put({This, startIntermissionProcessor}, 'Processor':getInstance()),
        (erlang:get({This, '$class'})):setEndGameStatePaintable(This, 'EndGamePaintable':new(This)),
        (erlang:get({This, '$class'})):setEndGamePaintable(This, 'NullPaintable':getInstance()),
        (erlang:get({This, '$class'})):setIntermissionPaintable(This, 'NullPaintable':getInstance()),
        (fun(Target_N80504) -> (erlang:get({Target_N80504, '$class'})):setListener(Target_N80504, This) end)((erlang:get({This, '$class'})):getStartIntermissionInterface(This));
init(This, Argument1, Argument2) ->
    'RunnableCanvas':init(This, Argument1, Argument2).

notifyIntermission(This, Enable) when is_boolean(Enable) ->
        case Enable of
            true ->
            erlang:put({This, startIntermissionProcessor}, erlang:get({This, realStartIntermissionProcessor}));
            false ->
            erlang:put({This, startIntermissionProcessor}, 'Processor':getInstance())
        end,
        case Enable of
            true ->
            (erlang:get({This, '$class'})):setIntermissionPaintable(This, (erlang:get({This, '$class'})):getStartIntermissionPaintable(This));
            false ->
            (erlang:get({This, '$class'})):setIntermissionPaintable(This, 'NullPaintable':getInstance())
        end;
notifyIntermission(This, Argument1) ->
    'RunnableCanvas':notifyIntermission(This, Argument1).

% throws Exception
mediaInit(This) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

% throws Exception
initConfigurable(This, AbeClientInformation) ->
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Setting Configurables"),
        (fun(Target_N80998) -> (erlang:get({Target_N80998, '$class'})):initGame(Target_N80998, AbeClientInformation, This, erlang:get({This, gameInitializationInterfaceFactoryInterface})) end)('GameInitializationUtil':getInstance()),
        GameFeatureFactory = 'GameFeatureFactory':getInstance(),
        ChangedGameFeatureListener = 'ChangedGameFeatureListener':getInstance(),
        case (erlang:get({ChangedGameFeatureListener, '$class'})):isChangedFeature(ChangedGameFeatureListener, erlang:get({GameFeatureFactory, 'SOUND'})) of
            true ->
            Features = 'Features':getInstance(),
            (fun(Target_N81244) -> (erlang:get({Target_N81244, '$class'})):putF(Target_N81244, (fun(Target_N81264) -> (erlang:get({Target_N81264, '$class'})):toString(Target_N81264) end)((fun(Target_N81271) -> (erlang:get({Target_N81271, '$class'})):appendboolean(Target_N81271, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'SOUND'}))) end)((fun(Target_N81278) -> (erlang:get({Target_N81278, '$class'})):append(Target_N81278, "Sound Changing To: ") end)('StringMaker':new()))), This, "initConfigurable") end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):mediaInit(This),
            (erlang:get({ChangedGameFeatureListener, '$class'})):remove(ChangedGameFeatureListener, erlang:get({GameFeatureFactory, 'SOUND'}));
            false -> ok
        end,
        SensorFeatureFactory = 'SensorFeatureFactory':getInstance(),
        case (((erlang:get({ChangedGameFeatureListener, '$class'})):isChangedFeature(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'ORIENTATION_SENSORS'})) orelse (erlang:get({ChangedGameFeatureListener, '$class'})):isChangedFeature(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'NO_ORIENTATION'}))) orelse (erlang:get({ChangedGameFeatureListener, '$class'})):isChangedFeature(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'SIMULATED_ORIENTATION_SENSORS'}))) of
            true ->
            (erlang:get({ChangedGameFeatureListener, '$class'})):remove(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'NO_ORIENTATION'})),
            (erlang:get({ChangedGameFeatureListener, '$class'})):remove(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'ORIENTATION_SENSORS'})),
            (erlang:get({ChangedGameFeatureListener, '$class'})):remove(ChangedGameFeatureListener, erlang:get({SensorFeatureFactory, 'SIMULATED_ORIENTATION_SENSORS'}));
            false -> ok
        end,
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        (erlang:get({This, '$class'})):loadResourceLoadingLevel(This, erlang:get({ResourceLoadingLevelFactory, 'LOAD_GAME'})).

% throws Exception
initApp(This, AbeClientInformation) ->
        (erlang:get({This, '$class'})):initConfigurable(This, AbeClientInformation),
        (erlang:get({This, '$class'})):processorInit(This),
        (fun(Target_N81904) -> (erlang:get({Target_N81904, '$class'})):process(Target_N81904, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
        (fun(Target_N81945) -> (erlang:get({Target_N81945, '$class'})):sendNotifications(Target_N81945, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
        (erlang:get({This, '$class'})):initTouch(This).

% throws Exception
initTouch(This) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        (erlang:get({GameInitializedEvent, '$class'})):setResourceLoadingLevel(GameInitializedEvent, erlang:get({ResourceLoadingLevelFactory, 'LOAD_TOUCH'})),
        (fun(Target_N82207) -> (erlang:get({Target_N82207, '$class'})):fireEvent(Target_N82207, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance()),
        (fun(Target_N82246) -> (erlang:get({Target_N82246, '$class'})):defaultList(Target_N82246) end)(erlang:get({This, touchButtonFactory})),
        (erlang:get({This, '$class'})):updateTouch(This),
        (erlang:get({This, '$class'})):postInitTouch(This).

% throws Exception
updateCurrentTouchInputFactory(This, NextTouchInput) ->
        case (NextTouchInput =/= erlang:get({This, currentTouchInputFactory})) of
            true ->
            erlang:put({This, currentTouchInputFactory}, NextTouchInput),
            'PreLogUtil':put((fun(Target_N82412) -> (erlang:get({Target_N82412, '$class'})):toString(Target_N82412) end)(erlang:get({This, currentTouchInputFactory})), This, erlang:get({erlang:get({This, gameInputStrings}), 'UDPATE_CURRENT_TOUCH_INPUT_FACTORY'})),
            (fun(Target_N82463) -> (erlang:get({Target_N82463, '$class'})):toggle(Target_N82463, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N82494) -> (erlang:get({Target_N82494, '$class'})):getList(Target_N82494) end)(erlang:get({This, currentTouchInputFactory}))) end)(erlang:get({This, touchButtonFactory}));
            false -> ok
        end.

% throws Exception
updateTouch(This) ->
        (fun(Target_N82585) -> (erlang:get({Target_N82585, '$class'})):updateTouch(Target_N82585, This) end)(erlang:get({This, gameBehavior})).

% throws Exception
updateTouch2(This) ->
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})) of
            true ->
            case (((fun(Target_N82754) -> (erlang:get({Target_N82754, '$class'})):getCurrentLevel(Target_N82754) end)((fun(Target_N82761) -> (erlang:get({Target_N82761, '$class'})):getGameInfo(Target_N82761) end)(erlang:get({This, gameLayerManager}))) - (erlang:get({This, '$class'})):getStartLevel(This)) =:= 1) of
                true ->
                (erlang:get({This, '$class'})):setTouchPaintableP(This, 'NullPaintable':getInstance());
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
postInitTouch(This) ->
        (erlang:get({This, '$class'})):setTouchButtonsPaintable(This, 'TouchButtonsPaintableFactory':getInstance((fun(Target_N82911) -> (erlang:get({Target_N82911, '$class'})):getForegroundBasicColor(Target_N82911) end)(erlang:get({This, gameLayerManager})))),
        (erlang:get({This, '$class'})):updateScreenButtonPaintable(This).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommands(This),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

addCommands(This) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        MyCommandsFactory = 'MyCommandsFactory':getInstance(),
        case ('DebugFactory':getInstance() =/= 'NoDebug':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'START_TRACE'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'RESTART_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({MyCommandsFactory, 'PAUSE_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})),
        IsOverScan = (fun(Target_N83400) -> (erlang:get({Target_N83400, '$class'})):isOverScan(Target_N83400) end)((fun(Target_N83407) -> (erlang:get({Target_N83407, '$class'})):getOperatingSystemInstance(Target_N83407) end)('OperatingSystemFactory':getInstance())),
        case 'J2MEUtil':isHTML() of
            true ->
            ok;
            false ->
            case erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) of
            true ->
            ok;
            false ->
            case (not IsOverScan) of
            true ->
            case ((fun(Target_N83510) -> (erlang:get({Target_N83510, '$class'})):isTouch(Target_N83510) end)('TouchScreenFactory':getInstance()) andalso (fun(Target_N83534) -> (erlang:get({Target_N83534, '$class'})):isAny(Target_N83534) end)('InGameFeatures':new())) of
                true ->
                (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DISPLAY')));
                false -> ok
            end,
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'SAVE'})),
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'DISPLAY_LOAD_FORM'}));
            false -> ok
        end
        end
        end.

itemStateChanged(This, Item) ->
        try
            ItemLabel = (erlang:get({Item, '$class'})):getLabel(Item),
            (fun(Target_N83770) -> (erlang:get({Target_N83770, '$class'})):putF(Target_N83770, (fun(Target_N83790) -> (erlang:get({Target_N83790, '$class'})):toString(Target_N83790) end)((fun(Target_N83797) -> (erlang:get({Target_N83797, '$class'})):append(Target_N83797, ItemLabel) end)((fun(Target_N83804) -> (erlang:get({Target_N83804, '$class'})):append(Target_N83804, erlang:get({erlang:get({This, commonLabels}), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, "itemStateChanged") end)(erlang:get({This, logUtil})),
            case allbinary_java:instance_of(Item, 'ChoiceGroup') of
                true ->
                GameFeatureUtil = 'GameFeatureUtil':getInstance(),
                case (erlang:get({GameFeatureUtil, '$class'})):isExclusive(GameFeatureUtil, ItemLabel) of
                    true ->
                    (erlang:get({GameFeatureUtil, '$class'})):updateExclusiveForChoiceGroup(GameFeatureUtil, Item);
                    false ->
                    (erlang:get({GameFeatureUtil, '$class'})):updateMultiple(GameFeatureUtil, Item)
                end;
                false -> ok
            end,
            (fun(Target_N84084) -> (erlang:get({Target_N84084, '$class'})):process(Target_N84084, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
            (erlang:get({This, '$class'})):updateTouch(This),
            (erlang:get({This, '$class'})):updateScreenButtonPaintable(This),
            (fun(Target_N84163) -> (erlang:get({Target_N84163, '$class'})):sendNotifications(Target_N84163, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N84212) -> (erlang:get({Target_N84212, '$class'})):put(Target_N84212, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "itemStateChanged", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateScreenButtonPaintable(This) ->
        (fun(Target_N84351) -> (erlang:get({Target_N84351, '$class'})):updateScreenButtonPaintable(Target_N84351, This) end)(erlang:get({This, gameBehavior})).

updateScreenButtonPaintable2(This) ->
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})) of
            true ->
            (erlang:get({This, '$class'})):setTouchPaintableP(This, (erlang:get({This, '$class'})):getTouchButtonsPaintable(This)),
            (erlang:get({This, '$class'})):setStartLevel(This, (fun(Target_N84763) -> (erlang:get({Target_N84763, '$class'})):getCurrentLevel(Target_N84763) end)((fun(Target_N84770) -> (erlang:get({Target_N84770, '$class'})):getGameInfo(Target_N84770) end)(erlang:get({This, gameLayerManager}))));
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'SHOW_SCREEN_BUTTONS'})) of
            true ->
            (erlang:get({This, '$class'})):setTouchPaintableP(This, (erlang:get({This, '$class'})):getTouchButtonsPaintable(This));
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'HIDE_SCREEN_BUTTONS'})) of
            true ->
            (erlang:get({This, '$class'})):setTouchPaintableP(This, 'NullPaintable':getInstance());
            false ->
            (erlang:get({This, '$class'})):setTouchPaintableP(This, 'NullPaintable':getInstance())
        end
        end
        end.

getLayerManager(This) ->
        erlang:get({This, gameLayerManager}).

setLayerManager(This, LayerManager) ->
        erlang:put({This, gameLayerManager}, LayerManager).

isGameOver(This) ->
        erlang:get({This, gameOver}).

setGameOver(This, GameOver) when is_boolean(GameOver) ->
        erlang:put({This, gameOver}, GameOver);
setGameOver(This, Argument1) ->
    'RunnableCanvas':setGameOver(This, Argument1).

% throws Exception
processGameOver(This) ->
        'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'SET_GAME_OVER'})),
        (erlang:get({This, '$class'})):setGameOver(This, true),
        (erlang:get({This, '$class'})):removePauseCommand(This),
        (erlang:get({This, '$class'})):setGameState(This, erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_END_RESULT_GAME_STATE'})),
        (erlang:get({This, '$class'})):setEndGamePaintable(This, (erlang:get({This, '$class'})):getEndGameStatePaintable(This)).

isHighScoreSubmitted(This) ->
        erlang:get({This, highScoreSubmitted}).

% throws Exception
setHighScoreSubmitted(This, HighScoreSubmitted) when is_boolean(HighScoreSubmitted) ->
        erlang:put({This, highScoreSubmitted}, HighScoreSubmitted),
        case HighScoreSubmitted of
            true ->
            (fun(Target_N85400) -> (erlang:get({Target_N85400, '$class'})):setSelectedHighScores(Target_N85400, 'NullHighScoresSingletonFactory':getInstance()) end)(erlang:get({This, highScoresHelper}));
            false -> ok
        end,
        (fun(Target_N85445) -> (erlang:get({Target_N85445, '$class'})):putF(Target_N85445, (fun(Target_N85465) -> (erlang:get({Target_N85465, '$class'})):toString(Target_N85465) end)((fun(Target_N85472) -> (erlang:get({Target_N85472, '$class'})):appendboolean(Target_N85472, HighScoreSubmitted) end)((fun(Target_N85479) -> (erlang:get({Target_N85479, '$class'})):append(Target_N85479, "isHighScoreSubmitted: ") end)('StringMaker':new()))), This, "setHighScoreSubmitted") end)(erlang:get({This, logUtil}));
setHighScoreSubmitted(This, Argument1) ->
    'RunnableCanvas':setHighScoreSubmitted(This, Argument1).

getGameState(This) ->
        erlang:get({This, gameState}).

% throws Exception
setGameState(This, GameState) ->
        (fun(Target_N85651) -> (erlang:get({Target_N85651, '$class'})):putF(Target_N85651, (fun(Target_N85671) -> (erlang:get({Target_N85671, '$class'})):toString(Target_N85671) end)((fun(Target_N85678) -> (erlang:get({Target_N85678, '$class'})):append(Target_N85678, (fun(Target_N85729) -> (erlang:get({Target_N85729, '$class'})):toString(Target_N85729, GameState) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N85685) -> (erlang:get({Target_N85685, '$class'})):append(Target_N85685, erlang:get({erlang:get({This, gameStrings}), 'GAME_STATE'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameStrings}), 'SET_GAME_STATE'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, gameState}, GameState),
        (fun(Target_N85822) -> (erlang:get({Target_N85822, '$class'})):setStartTimeTNT(Target_N85822) end)(erlang:get({This, gameStateTimeHelper})),
        (erlang:get({This, '$class'})):updateEndGameProcessor(This),
        (erlang:get({This, '$class'})):updateGameKeyEventProcessor(This),
        (fun(Target_N85875) -> (erlang:get({Target_N85875, '$class'})):setGameState(Target_N85875, This) end)(erlang:get({This, gameBehavior})).

% throws Exception
updateGameState(This) ->
        GameAdState = (fun(Target_N85993) -> (erlang:get({Target_N85993, '$class'})):getCurrentInstance(Target_N85993) end)(erlang:get({This, gameAdStateFactory})),
        (erlang:get({GameAdState, '$class'})):processAdState(GameAdState, erlang:get({This, gameState}), (fun(Target_N86059) -> (erlang:get({Target_N86059, '$class'})):getGameType(Target_N86059) end)((fun(Target_N86066) -> (erlang:get({Target_N86066, '$class'})):getGameInfo(Target_N86066) end)(erlang:get({This, gameLayerManager})))),
        case (erlang:get({This, gameState}) =/= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
            true ->
            (erlang:get({GameAdState, '$class'})):processPageAdState(GameAdState);
            false -> ok
        end.

updateGameKeyEventProcessor(This) ->
        case (((erlang:get({This, '$class'})):getGameState(This) =/= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) orelse erlang:get({This, isCheating})) of
            true ->
            ok;
            false ->
            ok
        end.

removeAllGameKeyInputListenersOnBuild(This) ->
        (erlang:get({This, '$class'})):removeAllGameKeyInputListeners(This).

removeAllGameKeyInputListeners(This) ->
        (fun(Target_N86320) -> (erlang:get({Target_N86320, '$class'})):removeAllGameKeyInputListeners(Target_N86320, This) end)(erlang:get({This, gameBehavior})).

removeAllGameKeyInputListeners2(This) ->
        (fun(Target_N86374) -> (erlang:get({Target_N86374, '$class'})):putF(Target_N86374, "Remove PlayerInput Listeners", This, "removeAllGameKeyInputListeners") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            PlayerGameInput = (fun(Target_N86434) -> (erlang:get({Target_N86434, '$class'})):get(Target_N86434, Index) end)(erlang:get({This, localPlayerGameInputList})),
            (erlang:get({This, '$class'})):removeKeyInputListener(This, PlayerGameInput),
            (erlang:get({PlayerGameInput, '$class'})):removeNonAIInputGameKeyEvents(PlayerGameInput)
        end, lists:seq(((fun(Target_N86568) -> (erlang:get({Target_N86568, '$class'})):size(Target_N86568) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)).

removeKeyInputListener(This, PlayerGameInput) ->
        (fun(Target_N86649) -> (erlang:get({Target_N86649, '$class'})):removeListener(Target_N86649, PlayerGameInput) end)(erlang:get({This, gameKeyEventHandler})).

% throws Exception
updateEndGameProcessor(This) ->
        (fun(Target_N86735) -> (erlang:get({Target_N86735, '$class'})):updateEndGameProcessor(Target_N86735, This) end)(erlang:get({This, gameBehavior})).

% throws Exception
updateEndGameProcessor2(This) ->
        case (((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_END_RESULT_GAME_STATE'})) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'SHOW_HIGH_SCORE_GAME_STATE'}))) of
            true ->
            (erlang:get({This, '$class'})):setEndGameProcessor(This, erlang:get({This, realEndGameProcessor}));
            false ->
            (erlang:get({This, '$class'})):setEndGameProcessor(This, 'Processor':getInstance())
        end.

% throws Exception
buildGameInit(This, IsPortion) when is_boolean(IsPortion) ->
        ok;
buildGameInit(This, Argument1) ->
    'RunnableCanvas':buildGameInit(This, Argument1).

% throws Exception
cleanupGame(This) ->
        (fun(Target_N87051) -> (erlang:get({Target_N87051, '$class'})):putF(Target_N87051, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLEANUP'})) end)(erlang:get({This, logUtil})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 10, "Cleaning Up"),
        (fun(Target_N87199) -> (erlang:get({Target_N87199, '$class'})):clear(Target_N87199) end)(erlang:get({This, primaryPlayerQueue})),
        (fun(Target_N87222) -> (erlang:get({Target_N87222, '$class'})):clear(Target_N87222) end)(erlang:get({This, secondaryPlayerQueue})),
        (fun(Target_N87245) -> (erlang:get({Target_N87245, '$class'})):clear(Target_N87245) end)('GameLevelDisplayChangeEventListenersFactory':getInstance()).

% throws Exception
loadResourceLoadingLevel(This, ResourceLoadingLevel) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        (erlang:get({GameInitializedEvent, '$class'})):setResourceLoadingLevel(GameInitializedEvent, ResourceLoadingLevel),
        (fun(Target_N87398) -> (erlang:get({Target_N87398, '$class'})):fireEvent(Target_N87398, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance()).

% throws Exception
loadResources(This, Level) when is_integer(Level) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        (erlang:get({GameInitializedEvent, '$class'})):setLevel(GameInitializedEvent, Level),
        (fun(Target_N87589) -> (erlang:get({Target_N87589, '$class'})):fireEvent(Target_N87589, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance());
loadResources(This, Argument1) ->
    'RunnableCanvas':loadResources(This, Argument1).

% throws Exception
updateColor(This) ->
        ok.

% throws Exception
buildGame(This, Portion) when is_integer(Portion) ->
        try
        (fun(Target_N87719) -> (erlang:get({Target_N87719, '$class'})):endRecording(Target_N87719) end)(erlang:get({This, screenCapture})),
        (fun(Target_N87742) -> (erlang:get({Target_N87742, '$class'})):startRecording(Target_N87742) end)(erlang:get({This, screenCapture})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        Features = 'Features':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Generic Build"),
        (erlang:get({This, '$class'})):removeAllGameKeyInputListenersOnBuild(This),
        (erlang:get({This, '$class'})):updateTouch(This),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "High Scores"),
        (fun(Target_N87965) -> (erlang:get({Target_N87965, '$class'})):fetchHighScores(Target_N87965, (fun(Target_N87985) -> (erlang:get({Target_N87985, '$class'})):getGameInfo(Target_N87985) end)(erlang:get({This, gameLayerManager})), erlang:get({This, highScoresHelper})) end)(erlang:get({This, highScoresFactoryInterface})),
        (erlang:get({This, '$class'})):setHighScoresPaintable(This, 'NullPaintable':getInstance()),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Finishing."),
        (fun(Target_N88090) -> (erlang:get({Target_N88090, '$class'})):update(Target_N88090, (fun(Target_N88110) -> (erlang:get({Target_N88110, '$class'})):getGameInfo(Target_N88110) end)((erlang:get({This, '$class'})):getLayerManager(This)), This) end)((erlang:get({This, '$class'})):getEndGameInfoP(This)),
        erlang:put({This, isSingleKeyRepeatableProcessing}, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'}))),
        (erlang:get({This, '$class'})):setGameOver(This, false),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Finishing.."),
        (erlang:get({This, '$class'})):updateColor(This),
        (fun(Target_N88277) -> (erlang:get({Target_N88277, '$class'})):update(Target_N88277) end)((erlang:get({This, '$class'})):getStartIntermissionPaintable(This)),
        case (not (erlang:get({This, '$class'})):isRunningInAnotherThread(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Finishing..."),
        case ((erlang:get({This, '$class'})):isMainCanvas(This) orelse (not (erlang:get({This, '$class'})):isInitialized(This))) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ONDEMAND'})) of
                true ->
                case ((erlang:get({This, '$class'})):getCustomCommandListener(This) =/= undefined) of
                    true ->
                    (erlang:get({ProgressCanvas, '$class'})):'end'(ProgressCanvas);
                    false -> ok
                end;
                false ->
                (erlang:get({ProgressCanvas, '$class'})):'end'(ProgressCanvas)
            end,
            (erlang:get({This, '$class'})):setInitialized(This, true);
            false -> ok
        end,
        case ((erlang:get({This, '$class'})):getCustomCommandListener(This) =:= erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))) of
            true ->
            (fun(Target_N88656) -> (erlang:get({Target_N88656, '$class'})):putF(Target_N88656, "Show Game Paintable in DemoCanvas Thread", This, erlang:get({This, 'BUILD_GAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N88700) -> (erlang:get({Target_N88700, '$class'})):showGamePaintable(Target_N88700) end)(erlang:get({This, gameCanvasStartListener}));
            false ->
            (fun(Target_N88605) -> (erlang:get({Target_N88605, '$class'})):putF(Target_N88605, "No GameCanvasStartListener", This, erlang:get({This, 'BUILD_GAME'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N88730) -> (erlang:get({Target_N88730, '$class'})):setBasicColorP(Target_N88730, (fun(Target_N88750) -> (erlang:get({Target_N88750, '$class'})):getBackgroundBasicColor(Target_N88750) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N88775) -> (erlang:get({Target_N88775, '$class'})):buildGame(Target_N88775, This) end)(erlang:get({This, gameBehavior}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
buildGame(This, Argument1) ->
    'RunnableCanvas':buildGame(This, Argument1).

buildGame2(This) ->
        'PreLogUtil':put((fun(Target_N88880) -> (erlang:get({Target_N88880, '$class'})):toString(Target_N88880) end)((fun(Target_N88887) -> (erlang:get({Target_N88887, '$class'})):appendint(Target_N88887, (fun(Target_N88938) -> (erlang:get({Target_N88938, '$class'})):size(Target_N88938) end)(erlang:get({This, localPlayerGameInputList}))) end)((fun(Target_N88894) -> (erlang:get({Target_N88894, '$class'})):append(Target_N88894, erlang:get({erlang:get({This, gameInputStrings}), 'ENABLE_PLAYER_GAME_INPUTS'})) end)('StringMaker':new()))), This, erlang:get({This, 'BUILD_GAME'})),
        erlang:put({local, ?MODULE, 'N88852', playerGameInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N88852', playerGameInput}, (fun(Target_N89034) -> (erlang:get({Target_N89034, '$class'})):get(Target_N89034, Index) end)(erlang:get({This, localPlayerGameInputList}))),
            'PreLogUtil':put((fun(Target_N89095) -> (erlang:get({Target_N89095, '$class'})):toString(Target_N89095) end)((fun(Target_N89102) -> (erlang:get({Target_N89102, '$class'})):append(Target_N89102, (fun(Target_N89153) -> (erlang:get({Target_N89153, '$class'})):toString(Target_N89153) end)(erlang:get({local, ?MODULE, 'N88852', playerGameInput}))) end)((fun(Target_N89109) -> (erlang:get({Target_N89109, '$class'})):append(Target_N89109, erlang:get({erlang:get({This, gameInputStrings}), 'ENABLE_PLAYER_GAME_INPUT'})) end)('StringMaker':new()))), This, erlang:get({This, 'BUILD_GAME'})),
            (fun(Target_N89192) -> (erlang:get({Target_N89192, '$class'})):removeNonAIInputGameKeyEvents(Target_N89192) end)(erlang:get({local, ?MODULE, 'N88852', playerGameInput})),
            (erlang:get({This, '$class'})):addKeyInputListener(This, erlang:get({local, ?MODULE, 'N88852', playerGameInput}))
        end, lists:seq(((fun(Target_N89268) -> (erlang:get({Target_N89268, '$class'})):size(Target_N89268) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)).

addKeyInputListener(This, PlayerGameInput) ->
        (fun(Target_N89349) -> (erlang:get({Target_N89349, '$class'})):addListenerForPlayer(Target_N89349, PlayerGameInput, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)('GameKeyEventHandler':getInstance()).

setGameCanvasStartListener(This, GameCanvasStartListener) ->
        erlang:put({This, gameCanvasStartListener}, GameCanvasStartListener).

% throws Exception
loadState(This) ->
        (fun(Target_N89575) -> (erlang:get({Target_N89575, '$class'})):putF(Target_N89575, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})) end)(erlang:get({This, logUtil})),
        Hashtable = (erlang:get({This, '$class'})):getLoadStateHashtable(This),
        case ((Hashtable =/= undefined) andalso ((erlang:get({Hashtable, '$class'})):size(Hashtable) > 0)) of
            true ->
            LevelAsString = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('GameInfo', 'LEVEL_NAME'))),
            Level = (fun(Target_N89861) -> (erlang:get({Target_N89861, '$class'})):intValue(Target_N89861) end)(allbinary_java:to_string(LevelAsString)),
            GameInfo = (fun(Target_N89926) -> (erlang:get({Target_N89926, '$class'})):getGameInfo(Target_N89926) end)(erlang:get({This, gameLayerManager})),
            (erlang:get({GameInfo, '$class'})):setCurrentLevel(GameInfo, Level);
            false -> ok
        end.

% throws Exception
getLoadStateHashtable(This) ->
        (fun(Target_N90034) -> (erlang:get({Target_N90034, '$class'})):putF(Target_N90034, (fun(Target_N90054) -> (erlang:get({Target_N90054, '$class'})):toString(Target_N90054) end)((fun(Target_N90061) -> (erlang:get({Target_N90061, '$class'})):append(Target_N90061, (fun(Target_N90112) -> (erlang:get({Target_N90112, '$class'})):toString(Target_N90112, erlang:get({This, hashtable})) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90068) -> (erlang:get({Target_N90068, '$class'})):append(Target_N90068, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, "getLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({This, hashtable}).

setLoadStateHashtable(This, Hashtable) ->
        (fun(Target_N90247) -> (erlang:get({Target_N90247, '$class'})):putF(Target_N90247, (fun(Target_N90267) -> (erlang:get({Target_N90267, '$class'})):toString(Target_N90267) end)((fun(Target_N90274) -> (erlang:get({Target_N90274, '$class'})):append(Target_N90274, (fun(Target_N90325) -> (erlang:get({Target_N90325, '$class'})):toString(Target_N90325, Hashtable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90281) -> (erlang:get({Target_N90281, '$class'})):append(Target_N90281, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, "setLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:put({This, hashtable}, Hashtable).

getCurrentStateHashtable(This) ->
        Hashtable = (fun(Target_N90496) -> (erlang:get({Target_N90496, '$class'})):createHashtable(Target_N90496) end)(erlang:get({This, stdUtil})),
        Level = (fun(Target_N90568) -> (erlang:get({Target_N90568, '$class'})):getCurrentLevel(Target_N90568) end)((fun(Target_N90575) -> (erlang:get({Target_N90575, '$class'})):getGameInfo(Target_N90575) end)(erlang:get({This, gameLayerManager}))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, (fun(Target_N90627) -> (erlang:get({Target_N90627, '$class'})):toString(Target_N90627) end)(erlang:get(allbinary_java:static_key('GameInfo', 'LEVEL_NAME'))), allbinary_java:to_string(Level)),
        (fun(Target_N90684) -> (erlang:get({Target_N90684, '$class'})):putF(Target_N90684, (fun(Target_N90704) -> (erlang:get({Target_N90704, '$class'})):toString(Target_N90704) end)((fun(Target_N90711) -> (erlang:get({Target_N90711, '$class'})):append(Target_N90711, (fun(Target_N90747) -> (erlang:get({Target_N90747, '$class'})):toString(Target_N90747, Hashtable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90718) -> (erlang:get({Target_N90718, '$class'})):append(Target_N90718, "End: ") end)('StringMaker':new()))), This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        Hashtable.

paintGameOver(This, Graphics) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

draw(This, Graphics) ->
        (fun(Target_N90955) -> (erlang:get({Target_N90955, '$class'})):paint(Target_N90955, Graphics) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N90989) -> (erlang:get({Target_N90989, '$class'})):setBasicColorP(Target_N90989, Graphics, (fun(Target_N91017) -> (erlang:get({Target_N91017, '$class'})):getForegroundBasicColor(Target_N91017) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N91042) -> (erlang:get({Target_N91042, '$class'})):paint(Target_N91042, Graphics) end)(erlang:get({This, gameSpecificPaintable})).

clear(This, Graphics) ->
        (fun(Target_N91132) -> (erlang:get({Target_N91132, '$class'})):paint(Target_N91132, Graphics) end)(erlang:get({This, colorFillPaintable})).

paint(This, Graphics) ->
        (fun(Target_N91218) -> (erlang:get({Target_N91218, '$class'})):process(Target_N91218, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N91256) -> (erlang:get({Target_N91256, '$class'})):nextRefresh(Target_N91256) end)(erlang:get({This, baseGameStatistics})),
        (erlang:get({This, '$class'})):draw(This, Graphics),
        (fun(Target_N91313) -> (erlang:get({Target_N91313, '$class'})):paint(Target_N91313, Graphics) end)(erlang:get({This, menuPaintable})),
        (fun(Target_N91351) -> (erlang:get({Target_N91351, '$class'})):paint(Target_N91351, Graphics) end)(erlang:get({This, progressPaintable})).

paintThreed(This, Graphics) ->
        ok.

% throws Exception
processEndLevelIntermissionGameState(This) ->
        ok.

nonBotPaint(This, Graphics) ->
        (fun(Target_N91543) -> (erlang:get({Target_N91543, '$class'})):paint(Target_N91543, Graphics) end)(erlang:get({This, endGamePaintable})),
        (fun(Target_N91577) -> (erlang:get({Target_N91577, '$class'})):paint(Target_N91577, Graphics) end)(erlang:get({This, intermissionPaintable})),
        (erlang:get({This, '$class'})):paintIntermission(This, Graphics),
        (fun(Target_N91637) -> (erlang:get({Target_N91637, '$class'})):paint(Target_N91637, Graphics) end)(erlang:get({This, touchPaintable})).

paintIntermission(This, Graphics) ->
        ok.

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
        (fun(Target_N92152) -> (erlang:get({Target_N92152, '$class'})):keyPressedByDevice(Target_N92152, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
keyPressedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        case erlang:get({This, isSingleKeyRepeatableProcessing}) of
            true ->
            (fun(Target_N92282) -> (erlang:get({Target_N92282, '$class'})):keyPressedByDevice(Target_N92282, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
            false -> ok
        end;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyRepeatedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (fun(Target_N92400) -> (erlang:get({Target_N92400, '$class'})):keyReleasedByDevice(Target_N92400, This, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
keyReleasedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyReleasedByDevice(This, Argument1, Argument2).

% throws Exception
handleRawKey(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        ok;
handleRawKey(This, Argument1, Argument2, Argument3) ->
    'RunnableCanvas':handleRawKey(This, Argument1, Argument2, Argument3).

endProgress(This, IsProgress) when is_boolean(IsProgress) ->
        erlang:put({local, ?MODULE, 'N92616', portion}, 30),
        case (IsProgress andalso (erlang:get({This, '$class'})):isMainCanvas(This)) of
            true ->
            MyCommandsFactory = 'MyCommandsFactory':getInstance(),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (fun(Target_N92806) -> (erlang:get({Target_N92806, '$class'})):commandAction(Target_N92806, erlang:get({MyCommandsFactory, 'SET_DISPLAYABLE'}), ProgressCanvas) end)((erlang:get({This, '$class'})):getCustomCommandListener(This)),
            erlang:put({local, ?MODULE, 'N92616', portion}, 4);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N92616', portion});
endProgress(This, Argument1) ->
    'RunnableCanvas':endProgress(This, Argument1).

% throws Exception
processPlayingGame(This) ->
        (fun(Target_N92938) -> (erlang:get({Target_N92938, '$class'})):update(Target_N92938) end)(erlang:get({This, cheatProcessor})),
        (fun(Target_N92965) -> (erlang:get({Target_N92965, '$class'})):update(Target_N92965) end)((fun(Target_N92972) -> (erlang:get({Target_N92972, '$class'})):getInputSensor(Target_N92972) end)(erlang:get({This, sensorGameUpdateProcessor}))),
        (fun(Target_N92996) -> (erlang:get({Target_N92996, '$class'})):process(Target_N92996) end)(erlang:get({This, gameInputProcessor})),
        (fun(Target_N93019) -> (erlang:get({Target_N93019, '$class'})):process(Target_N93019) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N93046) -> (erlang:get({Target_N93046, '$class'})):process(Target_N93046) end)(erlang:get({This, startIntermissionProcessor})).

% throws Exception
threadInit(This) ->
        ok.

% throws Exception
processGame(This) ->
        'RunnableCanvas':process(This),
        case 'AllBinaryMediaManager':update() of
            true ->
            case (not (fun(Target_N93180) -> (erlang:get({Target_N93180, '$class'})):process(Target_N93180) end)(erlang:get({This, primaryPlayerQueue}))) of
                true ->
                (fun(Target_N93208) -> (erlang:get({Target_N93208, '$class'})):process(Target_N93208) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N93237) -> (erlang:get({Target_N93237, '$class'})):process(Target_N93237) end)(erlang:get({This, mainStateProcessor})),
        (fun(Target_N93260) -> (erlang:get({Target_N93260, '$class'})):processInputList(Target_N93260) end)(erlang:get({This, menuInputProcessor})),
        (fun(Target_N93283) -> (erlang:get({Target_N93283, '$class'})):process(Target_N93283) end)(erlang:get({This, endGameProcessor})),
        (fun(Target_N93306) -> (erlang:get({Target_N93306, '$class'})):nextFrame(Target_N93306) end)(erlang:get({This, baseGameStatistics})).

notifyDonePainting(This) ->
        begin % synchronized
            (fun(Target_N93373) -> (erlang:get({Target_N93373, '$class'})):notifyObject(Target_N93373, This) end)(erlang:get({This, threadObjectUtil}))
        end.

% throws Exception
shouldWait(This) ->
        Features = 'Features':getInstance(),
        case 'AndroidUtil':isAndroid() of
            true ->
            ok;
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_2D'})) of
            true ->
            ok;
            false ->
            case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) of
                true ->
                OpenGLImageSpecificFactory = 'OpenGLImageSpecificFactory':getInstance(),
                (fun Loop() -> case erlang:get({OpenGLImageSpecificFactory, updating}) of true ->
                    timer:sleep(erlang:get({This, 'YIELD_SLEEP'})),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        end
        end.

run(This) ->
        try
            (fun(Target_N93804) -> (erlang:get({Target_N93804, '$class'})):putF(Target_N93804, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Game Thread"),
            'RunnableCanvas':setCurrentThreadFake(This),
            (erlang:get({This, '$class'})):setRunning(This, true),
            case ((erlang:get({This, '$class'})):getCustomCommandListener(This) =:= erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))) of
                true ->
                timer:sleep(erlang:get({This, 'YIELD_SLEEP'}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):shouldWait(This),
            (erlang:get({This, '$class'})):threadInit(This),
            case ((erlang:get({This, '$class'})):getCustomCommandListener(This) =:= erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))) of
                true ->
                timer:sleep(erlang:get({This, 'YIELD_SLEEP'}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):open(This),
            GameAdState = (fun(Target_N94203) -> (erlang:get({Target_N94203, '$class'})):getCurrentInstance(Target_N94203) end)(erlang:get({This, gameAdStateFactory})),
            (erlang:get({GameAdState, '$class'})):init(GameAdState),
            (erlang:get({GameAdState, '$class'})):setGameIsReady(GameAdState, true),
            (fun(Target_N94288) -> (erlang:get({Target_N94288, '$class'})):run(Target_N94288, This) end)(erlang:get({This, gameBehavior})),
            (fun(Target_N94317) -> (erlang:get({Target_N94317, '$class'})):putF(Target_N94317, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N94396) -> (erlang:get({Target_N94396, '$class'})):put(Target_N94396, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
run2(This) ->
    'SwtCanvasTick':start(This).

% throws Exception
run3(This) ->
        (fun(Target_N95365) -> (erlang:get({Target_N95365, '$class'})):setStartTime(Target_N95365, (fun(Target_N95385) -> (erlang:get({Target_N95385, '$class'})):setStartTime(Target_N95385) end)(erlang:get({This, gameTickTimeDelayHelper}))) end)(erlang:get({This, loopTimeHelper})),
        (fun(Target_N95410) -> (erlang:get({Target_N95410, '$class'})):update(Target_N95410) end)(erlang:get({This, gameTickDisplayInfoSingleton})),
        (erlang:get({This, '$class'})):processGame(This),
        (erlang:get({This, '$class'})):processLoopSleep(This).

setRunning(This, Running) when is_boolean(Running) ->
        'RunnableCanvas':setRunning(This, Running),
        try
            Features = 'Features':getInstance(),
            case Running of
                true ->
                ok;
                false ->
                case ((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))) of
                    true ->
                    case ((fun(Target_N95674) -> (erlang:get({Target_N95674, '$class'})):getGameType(Target_N95674) end)((fun(Target_N95681) -> (erlang:get({Target_N95681, '$class'})):getGameInfo(Target_N95681) end)(erlang:get({This, gameLayerManager}))) =/= erlang:get({erlang:get({This, gameTypeFactory}), 'BOT'})) of
                        true ->
                        CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
                        (erlang:get({CurrentDisplayableFactory, '$class'})):clearRunnable(CurrentDisplayableFactory);
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):'end'(This);
                    false -> ok
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N95846) -> (erlang:get({Target_N95846, '$class'})):put(Target_N95846, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'SET_RUNNING'}), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) ->
    'RunnableCanvas':setRunning(This, Argument1).

% throws Exception
'end'(This) ->
        (fun(Target_N95987) -> (erlang:get({Target_N95987, '$class'})):endRecording(Target_N95987) end)(erlang:get({This, screenCapture})),
        (fun(Target_N96010) -> (erlang:get({Target_N96010, '$class'})):add(Target_N96010, (fun(Target_N96030) -> (erlang:get({Target_N96030, '$class'})):toString(Target_N96030) end)((fun(Target_N96037) -> (erlang:get({Target_N96037, '$class'})):append(Target_N96037, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N96044) -> (erlang:get({Target_N96044, '$class'})):append(Target_N96044, (fun(Target_N96065) -> (erlang:get({Target_N96065, '$class'})):toString(Target_N96065) end)(erlang:get({This, baseGameStatistics}))) end)('StringMaker':new())))) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N96121) -> (erlang:get({Target_N96121, '$class'})):init(Target_N96121) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N96144) -> (erlang:get({Target_N96144, '$class'})):removeListener(Target_N96144, erlang:get({This, cheatProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (erlang:get({This, '$class'})):close(This),
        (erlang:get({This, '$class'})):removeAllGameKeyInputListeners(This),
        (erlang:get({This, '$class'})):endGameThread(This).

% throws Exception
endGameThread(This) ->
        (fun(Target_N96262) -> (erlang:get({Target_N96262, '$class'})):removeListener(Target_N96262, This) end)('DisplayChangeEventHandler':getInstance()),
        (fun(Target_N96296) -> (erlang:get({Target_N96296, '$class'})):clear(Target_N96296) end)('GameLevelDisplayChangeEventListenersFactory':getInstance()),
        GameAdState = (fun(Target_N96332) -> (erlang:get({Target_N96332, '$class'})):getCurrentInstance(Target_N96332) end)(erlang:get({This, gameAdStateFactory})),
        (erlang:get({GameAdState, '$class'})):notPlayingAdState(GameAdState).

createHighScore(This, Score) when is_integer(Score) ->
        GameInfo = (fun(Target_N96441) -> (erlang:get({Target_N96441, '$class'})):getGameInfo(Target_N96441) end)(erlang:get({This, gameLayerManager})),
        'HighScore':new(0, "NONE", 'GameInfo':new((erlang:get({GameInfo, '$class'})):getGameType(GameInfo), (erlang:get({GameInfo, '$class'})):getGameMode(GameInfo), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 0, 0), Score);
createHighScore(This, Argument1) ->
    'RunnableCanvas':createHighScore(This, Argument1).

% throws Exception
setHighScore(This, AbeClientInformation, Name, Score, AutoSubmit, IsLast) when (is_list(Name) orelse Name =:= undefined), is_integer(Score), is_boolean(AutoSubmit), is_boolean(IsLast) ->
        (fun(Target_N96643) -> (erlang:get({Target_N96643, '$class'})):setHighScore(Target_N96643, AbeClientInformation, This, Name, Score, AutoSubmit, IsLast) end)(erlang:get({This, gameBehavior}));
setHighScore(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RunnableCanvas':setHighScore(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
setHighScore2(This, AbeClientInformation, Name, Score, AutoSubmit, IsLast) when (is_list(Name) orelse Name =:= undefined), is_integer(Score), is_boolean(AutoSubmit), is_boolean(IsLast) ->
        HighScore = (erlang:get({This, '$class'})):createHighScore(This, Score),
        TextBox = 'HighScoreTextBox':new(erlang:get({This, highScoresFactoryInterface}), erlang:get({This, highScoresHelper}), AbeClientInformation, (fun(Target_N96977) -> (erlang:get({Target_N96977, '$class'})):getGameInfo(Target_N96977) end)(erlang:get({This, gameLayerManager})), (erlang:get({This, '$class'})):getCustomCommandListener(This), Name, HighScore, (fun(Target_N97023) -> (erlang:get({Target_N97023, '$class'})):getBackgroundBasicColor(Target_N97023) end)(erlang:get({This, gameLayerManager})), (fun(Target_N97042) -> (erlang:get({Target_N97042, '$class'})):getForegroundBasicColor(Target_N97042) end)(erlang:get({This, gameLayerManager}))),
        case IsLast of
            true ->
            (fun(Target_N97102) -> (erlang:get({Target_N97102, '$class'})):commandAction(Target_N97102, erlang:get({'GameCommandsFactory':getInstance(), 'SET_MENU_DISPLAYABLE'}), TextBox) end)((erlang:get({This, '$class'})):getCustomCommandListener(This));
            false -> ok
        end,
        case AutoSubmit of
            true ->
            (fun(Target_N97179) -> (erlang:get({Target_N97179, '$class'})):runTask(Target_N97179, 'SaveHighScoreRunnable':new(IsLast, TextBox)) end)('SecondaryThreadPool':getInstance());
            false -> ok
        end;
setHighScore2(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RunnableCanvas':setHighScore2(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getGameStateTimeHelper(This) ->
        erlang:get({This, gameStateTimeHelper}).

setInitialized(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, initialized}, Initialized);
setInitialized(This, Argument1) ->
    'RunnableCanvas':setInitialized(This, Argument1).

isInitialized(This) ->
        erlang:get({This, initialized}).

getSourceId(This) ->
        erlang:get(allbinary_java:static_key('AllBinaryGameCanvas', id)).

setProgressPaintable(This, Paintable) ->
        erlang:put({This, progressPaintable}, Paintable).

getStartIntermissionInterface(This) ->
        erlang:get({This, startIntermissionInterface}).

getEndLevelIntermissionInterface(This) ->
        erlang:get({This, endLevelIntermissionInterface}).

setTouchPaintableP(This, Paintable) ->
        erlang:put({This, touchPaintable}, Paintable).

getTouchPaintableP(This) ->
        erlang:get({This, touchPaintable}).

setEndGamePaintable(This, EndGamePaintable) ->
        erlang:put({This, endGamePaintable}, EndGamePaintable).

getEndGamePaintable(This) ->
        erlang:get({This, endGamePaintable}).

setIntermissionPaintable(This, IntermissionPaintable) ->
        erlang:put({This, intermissionPaintable}, IntermissionPaintable).

getIntermissionPaintable(This) ->
        erlang:get({This, intermissionPaintable}).

getEndGameInfoP(This) ->
        erlang:get({This, endGameInfo}).

setHighScoresPaintable(This, HighScoresPaintable) ->
        erlang:put({This, highScoresPaintable}, HighScoresPaintable).

getHighScoresPaintable(This) ->
        erlang:get({This, highScoresPaintable}).

getRealHighScoresPaintable(This) ->
        erlang:get({This, realHighScoresPaintable}).

clearPlayerGameInputList(This) ->
        erlang:put({local, ?MODULE, 'N98372', playerGameInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N98372', playerGameInput}, (fun(Target_N98433) -> (erlang:get({Target_N98433, '$class'})):get(Target_N98433, Index) end)(erlang:get({This, localPlayerGameInputList}))),
            (fun(Target_N98477) -> (erlang:get({Target_N98477, '$class'})):removeListener(Target_N98477, erlang:get({local, ?MODULE, 'N98372', playerGameInput})) end)(erlang:get({This, gameKeyEventHandler}))
        end, lists:seq(((fun(Target_N98541) -> (erlang:get({Target_N98541, '$class'})):size(Target_N98541) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)),
        (fun(Target_N98597) -> (erlang:get({Target_N98597, '$class'})):clear(Target_N98597) end)(erlang:get({This, localPlayerGameInputList})).

addPlayerGameInput(This, PlayerGameInput) ->
        (fun(Target_N98645) -> (erlang:get({Target_N98645, '$class'})):add(Target_N98645, PlayerGameInput) end)(erlang:get({This, localPlayerGameInputList})).

setMenuInputProcessor(This, MenuInputProcessor) ->
        erlang:put({This, menuInputProcessor}, MenuInputProcessor).

getMenuInputProcessor(This) ->
        erlang:get({This, menuInputProcessor}).

getMenuForm(This) ->
        erlang:get({This, menuForm}).

setMenuForm(This, MenuForm) ->
        erlang:put({This, menuForm}, MenuForm).

getStartLevel(This) ->
        erlang:get({This, startLevel}).

setStartLevel(This, StartLevel) when is_integer(StartLevel) ->
        erlang:put({This, startLevel}, StartLevel);
setStartLevel(This, Argument1) ->
    'RunnableCanvas':setStartLevel(This, Argument1).

setTouchButtonsPaintable(This, TouchButtonsPaintable) ->
        erlang:put({This, touchButtonsPaintable}, TouchButtonsPaintable).

getTouchButtonsPaintable(This) ->
        erlang:get({This, touchButtonsPaintable}).

setGameInputProcessor(This, GameInputProcessor) ->
        erlang:put({This, gameInputProcessor}, GameInputProcessor).

getGameInputProcessor(This) ->
        erlang:get({This, gameInputProcessor}).

setEndGameProcessor(This, EndGameProcessor) ->
        erlang:put({This, endGameProcessor}, EndGameProcessor).

getEndGameProcessor(This) ->
        erlang:get({This, endGameProcessor}).

setEndGameStatePaintable(This, EndGameStatePaintable) ->
        erlang:put({This, endGameStatePaintable}, EndGameStatePaintable).

getEndGameStatePaintable(This) ->
        erlang:get({This, endGameStatePaintable}).

setNonBotPaintableP(This, NonBotPaintable) ->
        erlang:put({This, nonBotPaintable}, NonBotPaintable).

getNonBotPaintableP(This) ->
        erlang:get({This, nonBotPaintable}).

setStartIntermissionPaintable(This, StartIntermissionPaintable) ->
        erlang:put({This, startIntermissionPaintable}, StartIntermissionPaintable).

getStartIntermissionPaintable(This) ->
        erlang:get({This, startIntermissionPaintable}).

setMainStateProcessor(This, MainStateProcessor) ->
        erlang:put({This, mainStateProcessor}, MainStateProcessor).

getMainStateProcessor(This) ->
        erlang:get({This, mainStateProcessor}).

setProcessGameProcessor(This, ProcessGameProcessor) ->
        erlang:put({This, processGameProcessor}, ProcessGameProcessor).

getProcessGameProcessor(This) ->
        erlang:get({This, processGameProcessor}).

setOpenMenuPaintable(This, OpenMenuPaintable) ->
        erlang:put({This, openMenuPaintable}, OpenMenuPaintable).

getOpenMenuPaintable(This) ->
        erlang:get({This, openMenuPaintable}).

setPopupMenuInputProcessor(This, PopupMenuInputProcessor) ->
        erlang:put({This, popupMenuInputProcessor}, PopupMenuInputProcessor).

getPopupMenuInputProcessor(This) ->
        erlang:get({This, popupMenuInputProcessor}).

getSensorGameUpdateProcessor(This) ->
        erlang:get({This, sensorGameUpdateProcessor}).

getRawGameInputProcessor(This) ->
        erlang:get({This, rawGameInputProcessor}).

getRawInputProcessor(This) ->
        erlang:get({This, rawInputProcessor}).

setInputProcessor(This, InputProcessor) ->
        erlang:put({This, inputProcessor}, InputProcessor).

getInputProcessor(This) ->
        erlang:get({This, inputProcessor}).

setMenuPaintable(This, MenuPaintable) ->
        erlang:put({This, menuPaintable}, MenuPaintable).

getMenuPaintable(This) ->
        erlang:get({This, menuPaintable}).

setFormPaintable(This, FormPaintable) ->
        erlang:put({This, formPaintable}, FormPaintable).

getFormPaintable(This) ->
        erlang:get({This, formPaintable}).

setGameSpecificPaintableP(This, GameSpecificPaintable) ->
        erlang:put({This, gameSpecificPaintable}, GameSpecificPaintable).

getGameSpecificPaintableP(This) ->
        erlang:get({This, gameSpecificPaintable}).

isSingleThread(This) ->
        ((fun(Target_N101047) -> (erlang:get({Target_N101047, '$class'})):isAnyThreed(Target_N101047) end)('OpenGLFeatureUtil':getInstance()) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))).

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

getType(This) ->
        erlang:get(allbinary_java:static_key('AllBinaryGameCanvas', 'TYPE')).

getTitle(This) ->
        'RunnableCanvas':getTitle(This).

isPaused(This) ->
        'RunnableCanvas':isPaused(This).

