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
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Item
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
% import org.allbinary.graphics.Rectangle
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
    erlang:put({This, colorFillPaintable}, (fun(Target_N72319) -> (erlang:get({Target_N72319, '$class'})):getInstance(Target_N72319, erlang:get({erlang:get({This, basicColorFactory}), 'BLACK'}), true) end)('ColorFillPaintableFactory':getInstance())),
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
        case (((fun(Target_N73101) -> (erlang:get({Target_N73101, '$class'})):getGameType(Target_N73101) end)((fun(Target_N73108) -> (erlang:get({Target_N73108, '$class'})):getGameInfo(Target_N73108) end)(erlang:get({This, gameLayerManager}))) =:= erlang:get({erlang:get({This, gameTypeFactory}), 'BOT'})) orelse ((fun(Target_N73152) -> (erlang:get({Target_N73152, '$class'})):getGameType(Target_N73152) end)((fun(Target_N73159) -> (erlang:get({Target_N73159, '$class'})):getGameInfo(Target_N73159) end)(erlang:get({This, gameLayerManager}))) =:= erlang:get({erlang:get({This, gameTypeFactory}), 'NONE'}))) of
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
        (fun(Target_N73402) -> (erlang:get({Target_N73402, '$class'})):addListenerInterface(Target_N73402, This) end)('DisplayChangeEventHandler':getInstance()).

updateMeasurement(This, Graphics) ->
        try
            Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
            (fun(Target_N73646) -> (erlang:get({Target_N73646, '$class'})):putF(Target_N73646, (fun(Target_N73666) -> (erlang:get({Target_N73666, '$class'})):toString(Target_N73666) end)((fun(Target_N73673) -> (erlang:get({Target_N73673, '$class'})):appendint(Target_N73673, trunc((erlang:get({Font, '$class'})):getHeight(Font))) end)((fun(Target_N73680) -> (erlang:get({Target_N73680, '$class'})):append(Target_N73680, erlang:get({erlang:get({This, canvasStrings}), 'FD_HEIGHT'})) end)((fun(Target_N73687) -> (erlang:get({Target_N73687, '$class'})):appendint(Target_N73687, trunc('MyFontProcessor':defaultCharWidth(Font))) end)((fun(Target_N73694) -> (erlang:get({Target_N73694, '$class'})):append(Target_N73694, erlang:get({erlang:get({This, canvasStrings}), 'FD_WIDTH'})) end)((fun(Target_N73701) -> (erlang:get({Target_N73701, '$class'})):append(Target_N73701, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, fontHeightP}, (erlang:get({Font, '$class'})):getHeight(Font)),
            (fun(Target_N73905) -> (erlang:get({Target_N73905, '$class'})):updateMeasurement(Target_N73905, Graphics) end)(erlang:get({This, myFormUtil})),
            PopupMenuRectangle = (fun(Target_N73954) -> (erlang:get({Target_N73954, '$class'})):getPopupMenuRectangle(Target_N73954) end)(erlang:get({This, myFormUtil})),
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
            (fun(Target_N74271) -> (erlang:get({Target_N74271, '$class'})):put(Target_N74271, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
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
            (fun(Target_N74702) -> (erlang:get({Target_N74702, '$class'})):putF(Target_N74702, (fun(Target_N74722) -> (erlang:get({Target_N74722, '$class'})):toString(Target_N74722) end)((fun(Target_N74729) -> (erlang:get({Target_N74729, '$class'})):append(Target_N74729, (fun(Target_N74780) -> (erlang:get({Target_N74780, '$class'})):toString(Target_N74780) end)('DisplayInfoSingleton':getInstance())) end)((fun(Target_N74736) -> (erlang:get({Target_N74736, '$class'})):append(Target_N74736, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
            (fun(Target_N74866) -> (erlang:get({Target_N74866, '$class'})):onDisplayChangeEvent(Target_N74866, This, DisplayChangeEvent) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74915) -> (erlang:get({Target_N74915, '$class'})):put(Target_N74915, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateMenuFromEvent(This, DisplayChangeEvent) ->
        FormType = (fun(Target_N75090) -> (erlang:get({Target_N75090, '$class'})):getFormType(Target_N75090) end)('FormTypeFactory':getInstance()),
        Rectangle = (fun(Target_N75152) -> (erlang:get({Target_N75152, '$class'})):createFormRectangle(Target_N75152) end)(erlang:get({This, formUtil})),
        (fun(Target_N75190) -> (erlang:get({Target_N75190, '$class'})):init(Target_N75190, Rectangle, FormType) end)(erlang:get({This, menuForm})),
        case (erlang:get({This, currentTouchInputFactory}) =/= 'NoButtonsTouchInputFactory':getInstance()) of
            true ->
            (fun(Target_N75272) -> (erlang:get({Target_N75272, '$class'})):toggle(Target_N75272, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N75303) -> (erlang:get({Target_N75303, '$class'})):getList(Target_N75303) end)(erlang:get({This, currentTouchInputFactory}))) end)(erlang:get({This, touchButtonFactory}));
            false -> ok
        end,
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

% throws Exception
processSleep(This) ->
        'RunnableCanvas':processSleep(This),
        case 'AllBinaryMediaManager':update() of
            true ->
            case (not (fun(Target_N75480) -> (erlang:get({Target_N75480, '$class'})):process(Target_N75480) end)(erlang:get({This, primaryPlayerQueue}))) of
                true ->
                (fun(Target_N75508) -> (erlang:get({Target_N75508, '$class'})):process(Target_N75508) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end;
            false -> ok
        end,
        case ((fun(Target_N75541) -> (erlang:get({Target_N75541, '$class'})):processInputList(Target_N75541) end)(erlang:get({This, menuInputProcessor})) =/= (-1)) of
            true ->
            (fun(Target_N75578) -> (erlang:get({Target_N75578, '$class'})):process(Target_N75578) end)(erlang:get({This, runnableCanvasRefreshHelper}));
            false -> ok
        end.

% throws Exception
initPopupMenu(This) ->
        case (erlang:get({This, popupMenuInputProcessor}) =:= 'NoMenuInputProcessor':getInstance()) of
            true ->
            Features = 'Features':getInstance(),
            PopupMenuRectangle = (fun(Target_N75767) -> (erlang:get({Target_N75767, '$class'})):getPopupMenuRectangle(Target_N75767) end)(erlang:get({This, myFormUtil})),
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'TOUCH_ENABLED'})) of
                true ->
                (erlang:get({This, '$class'})):setOpenMenuPaintable(This, 'BasicPopupMenuPaintable':new(PopupMenuRectangle, (fun(Target_N75888) -> (erlang:get({Target_N75888, '$class'})):getBackgroundBasicColor(Target_N75888) end)(erlang:get({This, gameLayerManager})), (fun(Target_N75907) -> (erlang:get({Target_N75907, '$class'})):getForegroundBasicColor(Target_N75907) end)(erlang:get({This, gameLayerManager})))),
                (erlang:get({This, '$class'})):setPopupMenuInputProcessor(This, 'PopupMenuInputProcessor':new('BasicArrayListD':new(), (-1), This, PopupMenuRectangle));
                false -> ok
            end;
            false ->
            ok
        end.

initMenu(This) ->
        try
            (fun(Target_N76057) -> (erlang:get({Target_N76057, '$class'})):initMenu(Target_N76057, This) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76102) -> (erlang:get({Target_N76102, '$class'})):put(Target_N76102, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initMenu", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
initMenu2(This) ->
        (erlang:get({This, '$class'})):closeMenu(This),
        FormType = (fun(Target_N76243) -> (erlang:get({Target_N76243, '$class'})):getFormType(Target_N76243) end)('FormTypeFactory':getInstance()),
        GameLimitedCommandTextItemArrayFactory = 'GameLimitedCommandTextItemArrayFactory':getInstance(),
        CommandTextItemArrayFactory = (erlang:get({GameLimitedCommandTextItemArrayFactory, '$class'})):getCommandTextItemArrayFactory(GameLimitedCommandTextItemArrayFactory),
        Items = (erlang:get({CommandTextItemArrayFactory, '$class'})):getInstance(CommandTextItemArrayFactory, (erlang:get({This, '$class'})):getCommandStack(This), (fun(Target_N76429) -> (erlang:get({Target_N76429, '$class'})):getBackgroundBasicColor(Target_N76429) end)(erlang:get({This, gameLayerManager})), (fun(Target_N76448) -> (erlang:get({Target_N76448, '$class'})):getForegroundBasicColor(Target_N76448) end)(erlang:get({This, gameLayerManager}))),
        Rectangle = (fun(Target_N76508) -> (erlang:get({Target_N76508, '$class'})):createFormRectangle(Target_N76508) end)(erlang:get({This, formUtil})),
        (erlang:get({This, '$class'})):setMenuForm(This, 'CommandCurrentSelectionFormFactory':getInstance(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), Items, Rectangle, FormType, 25, false, (fun(Target_N76631) -> (erlang:get({Target_N76631, '$class'})):getBackgroundBasicColor(Target_N76631) end)(erlang:get({This, gameLayerManager})), (fun(Target_N76650) -> (erlang:get({Target_N76650, '$class'})):getForegroundBasicColor(Target_N76650) end)(erlang:get({This, gameLayerManager})))),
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
            (fun(Target_N77098) -> (erlang:get({Target_N77098, '$class'})):updateMenu(Target_N77098, This) end)(erlang:get({This, menuBehavior}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77139) -> (erlang:get({Target_N77139, '$class'})):put(Target_N77139, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initMenu", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateMenu2(This) ->
        ScrollSelectionForm = (erlang:get({This, '$class'})):getMenuForm(This),
        (erlang:get({ScrollSelectionForm, '$class'})):deleteAll(ScrollSelectionForm),
        GameLimitedCommandTextItemArrayFactory = 'GameLimitedCommandTextItemArrayFactory':getInstance(),
        CommandTextItemArrayFactory = (erlang:get({GameLimitedCommandTextItemArrayFactory, '$class'})):getCommandTextItemArrayFactory(GameLimitedCommandTextItemArrayFactory),
        Items = (erlang:get({CommandTextItemArrayFactory, '$class'})):getInstance(CommandTextItemArrayFactory, (erlang:get({This, '$class'})):getCommandStack(This), (fun(Target_N77454) -> (erlang:get({Target_N77454, '$class'})):getBackgroundBasicColor(Target_N77454) end)(erlang:get({This, gameLayerManager})), (fun(Target_N77473) -> (erlang:get({Target_N77473, '$class'})):getForegroundBasicColor(Target_N77473) end)(erlang:get({This, gameLayerManager}))),
        Size = array:size(Items),
        lists:foreach(fun(Index) ->
            (erlang:get({ScrollSelectionForm, '$class'})):append(ScrollSelectionForm, array:get(Index, Items))
        end, lists:seq(0, Size - 1)),
        FormType = (fun(Target_N77696) -> (erlang:get({Target_N77696, '$class'})):getFormType(Target_N77696) end)('FormTypeFactory':getInstance()),
        Rectangle = (fun(Target_N77754) -> (erlang:get({Target_N77754, '$class'})):createFormRectangle(Target_N77754) end)(erlang:get({This, formUtil})),
        (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle, FormType).

pause(This) ->
        (fun(Target_N77867) -> (erlang:get({Target_N77867, '$class'})):pause(Target_N77867, This) end)(erlang:get({This, gameBehavior})),
        (erlang:get({This, '$class'})):closeMenu(This),
        'RunnableCanvas':pause(This),
        (fun(Target_N77930) -> (erlang:get({Target_N77930, '$class'})):toggle(Target_N77930, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N77961) -> (erlang:get({Target_N77961, '$class'})):getImmutableInstance(Target_N77961) end)('BasicArrayListUtil':getInstance())) end)(erlang:get({This, touchButtonFactory})),
        (fun(Target_N77991) -> (erlang:get({Target_N77991, '$class'})):gc(Target_N77991) end)(erlang:get({This, tsUtil})).

unPause(This) ->
        (fun(Target_N78054) -> (erlang:get({Target_N78054, '$class'})):putF(Target_N78054, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'UNPAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):closeMenu(This),
        (fun(Target_N78140) -> (erlang:get({Target_N78140, '$class'})):gc(Target_N78140) end)(erlang:get({This, tsUtil})),
        'RunnableCanvas':unPause(This),
        (fun(Target_N78178) -> (erlang:get({Target_N78178, '$class'})):toggle(Target_N78178, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N78209) -> (erlang:get({Target_N78209, '$class'})):getImmutableInstance(Target_N78209) end)('BasicArrayListUtil':getInstance())) end)(erlang:get({This, touchButtonFactory})),
        (fun(Target_N78239) -> (erlang:get({Target_N78239, '$class'})):unPause(Target_N78239, This) end)(erlang:get({This, gameBehavior})).

isPausable(This) ->
        try
        case ((fun(Target_N78312) -> (erlang:get({Target_N78312, '$class'})):getUsedRunnable(Target_N78312) end)('CurrentDisplayableFactory':getInstance()) =:= 'NullWaitGameRunnable':getInstance()) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
popupMenu(This) ->
        (fun(Target_N78428) -> (erlang:get({Target_N78428, '$class'})):popupMenu(Target_N78428, This) end)(erlang:get({This, menuBehavior})).

% throws Exception
popupMenu2(This) ->
        (fun(Target_N78504) -> (erlang:get({Target_N78504, '$class'})):add(Target_N78504, 'SelectSound':getInstance()) end)(erlang:get({This, primaryPlayerQueue})),
        (erlang:get({This, '$class'})):setMenuPaintable(This, (erlang:get({This, '$class'})):getFormPaintable(This)),
        (erlang:get({This, '$class'})):setMenuInputProcessor(This, erlang:get({This, mainMenuInputProcessor})),
        (fun(Target_N78608) -> (erlang:get({Target_N78608, '$class'})):addListenerInterface(Target_N78608, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N78645) -> (erlang:get({Target_N78645, '$class'})):addListener(Target_N78645, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})).

% throws Exception
toggleMenu(This) ->
        (fun(Target_N78718) -> (erlang:get({Target_N78718, '$class'})):putF(Target_N78718, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, gameStrings}), 'TOGGLE_MENU'})) end)(erlang:get({This, logUtil})),
        case ((erlang:get({This, '$class'})):getMenuPaintable(This) =:= (erlang:get({This, '$class'})):getOpenMenuPaintable(This)) of
            true ->
            (erlang:get({This, '$class'})):pause(This),
            (erlang:get({This, '$class'})):updateMenu(This),
            (erlang:get({This, '$class'})):popupMenu(This);
            false ->
            case ((erlang:get({This, '$class'})):getMenuPaintable(This) =:= (erlang:get({This, '$class'})):getFormPaintable(This)) of
            true ->
            (fun(Target_N78850) -> (erlang:get({Target_N78850, '$class'})):add(Target_N78850, 'SelectSound':getInstance()) end)(erlang:get({This, primaryPlayerQueue})),
            (erlang:get({This, '$class'})):unPause(This);
            false -> ok
        end
        end.

closeMenu(This) ->
        (fun(Target_N79010) -> (erlang:get({Target_N79010, '$class'})):closeMenu(Target_N79010, This) end)(erlang:get({This, menuBehavior})).

closeMenu2(This) ->
        (erlang:get({This, '$class'})):setMenuPaintable(This, (erlang:get({This, '$class'})):getOpenMenuPaintable(This)),
        (fun(Target_N79108) -> (erlang:get({Target_N79108, '$class'})):removeListener(Target_N79108, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79145) -> (erlang:get({Target_N79145, '$class'})):removeListener(Target_N79145, erlang:get({This, mainMenuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (erlang:get({This, '$class'})):setMenuInputProcessor(This, (erlang:get({This, '$class'})):getPopupMenuInputProcessor(This)).

open(This) ->
        (fun(Target_N79236) -> (erlang:get({Target_N79236, '$class'})):addListenerInterface(Target_N79236, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79277) -> (erlang:get({Target_N79277, '$class'})):addListener(Target_N79277, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})).

close(This) ->
        (fun(Target_N79350) -> (erlang:get({Target_N79350, '$class'})):removeListener(Target_N79350, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, basicMotionGesturesHandler})),
        (fun(Target_N79391) -> (erlang:get({Target_N79391, '$class'})):removeListener(Target_N79391, erlang:get({This, menuInputProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (fun(Target_N79428) -> (erlang:get({Target_N79428, '$class'})):clear(Target_N79428) end)(erlang:get({This, primaryPlayerQueue})),
        (fun(Target_N79451) -> (erlang:get({Target_N79451, '$class'})):clear(Target_N79451) end)(erlang:get({This, secondaryPlayerQueue})).

% throws Exception
processorInit(This) ->
        (erlang:get({This, '$class'})):setMainStateProcessor(This, 'Processor':getInstance()),
        (erlang:get({This, '$class'})):setProcessGameProcessorInit(This).

setProcessGameProcessorInit(This) ->
        (erlang:get({This, '$class'})):setProcessGameProcessor(This, 'GameProcessor':new(This)).

initSpecialPaint(This) ->
        (fun(Target_N79656) -> (erlang:get({Target_N79656, '$class'})):initSpecialPaint(Target_N79656, This) end)(erlang:get({This, menuBehavior})).

% throws Exception
init(This, GameLayerManager, Buffered) when is_boolean(Buffered) ->
        (fun(Target_N79710) -> (erlang:get({Target_N79710, '$class'})):setStartTimeTNT(Target_N79710) end)(erlang:get({This, gameStateTimeHelper})),
        (erlang:get({This, '$class'})):setHighScoreSubmitted(This, false),
        (erlang:get({This, '$class'})):setLayerManager(This, GameLayerManager),
        case (not Buffered) of
            true ->
            BUFF_MESSAGE = "XXX Not Buffering Causes Concurrency Issues XXX",
            (fun(Target_N79874) -> (erlang:get({Target_N79874, '$class'})):putF(Target_N79874, BUFF_MESSAGE, This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false ->
            erlang:error({'Exception', "Buffering is disabled"})
        end,
        (erlang:get({This, '$class'})):setGameInputProcessor(This, 'Processor':getInstance()),
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GameFeatureFactory':getInstance(), 'CHEATING'})) of
            true ->
            erlang:put({This, isCheating}, true),
            erlang:put({This, cheatProcessor}, 'CheatGameInputProcessor':new(This)),
            (fun(Target_N80205) -> (erlang:get({Target_N80205, '$class'})):addListener(Target_N80205, erlang:get({This, cheatProcessor})) end)(erlang:get({This, gameKeyEventHandler}));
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
        (fun(Target_N80495) -> (erlang:get({Target_N80495, '$class'})):setListener(Target_N80495, This) end)((erlang:get({This, '$class'})):getStartIntermissionInterface(This));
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
        (fun(Target_N80989) -> (erlang:get({Target_N80989, '$class'})):initGame(Target_N80989, AbeClientInformation, This, erlang:get({This, gameInitializationInterfaceFactoryInterface})) end)('GameInitializationUtil':getInstance()),
        GameFeatureFactory = 'GameFeatureFactory':getInstance(),
        ChangedGameFeatureListener = 'ChangedGameFeatureListener':getInstance(),
        case (erlang:get({ChangedGameFeatureListener, '$class'})):isChangedFeature(ChangedGameFeatureListener, erlang:get({GameFeatureFactory, 'SOUND'})) of
            true ->
            Features = 'Features':getInstance(),
            (fun(Target_N81235) -> (erlang:get({Target_N81235, '$class'})):putF(Target_N81235, (fun(Target_N81255) -> (erlang:get({Target_N81255, '$class'})):toString(Target_N81255) end)((fun(Target_N81262) -> (erlang:get({Target_N81262, '$class'})):appendboolean(Target_N81262, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'SOUND'}))) end)((fun(Target_N81269) -> (erlang:get({Target_N81269, '$class'})):append(Target_N81269, "Sound Changing To: ") end)('StringMaker':new()))), This, "initConfigurable") end)(erlang:get({This, logUtil})),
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
        (fun(Target_N81895) -> (erlang:get({Target_N81895, '$class'})):process(Target_N81895, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
        (fun(Target_N81936) -> (erlang:get({Target_N81936, '$class'})):sendNotifications(Target_N81936, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
        (erlang:get({This, '$class'})):initTouch(This).

% throws Exception
initTouch(This) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        (erlang:get({GameInitializedEvent, '$class'})):setResourceLoadingLevel(GameInitializedEvent, erlang:get({ResourceLoadingLevelFactory, 'LOAD_TOUCH'})),
        (fun(Target_N82198) -> (erlang:get({Target_N82198, '$class'})):fireEvent(Target_N82198, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance()),
        (fun(Target_N82237) -> (erlang:get({Target_N82237, '$class'})):defaultList(Target_N82237) end)(erlang:get({This, touchButtonFactory})),
        (erlang:get({This, '$class'})):updateTouch(This),
        (erlang:get({This, '$class'})):postInitTouch(This).

% throws Exception
updateCurrentTouchInputFactory(This, NextTouchInput) ->
        case (NextTouchInput =/= erlang:get({This, currentTouchInputFactory})) of
            true ->
            erlang:put({This, currentTouchInputFactory}, NextTouchInput),
            'PreLogUtil':put((fun(Target_N82403) -> (erlang:get({Target_N82403, '$class'})):toString(Target_N82403) end)(erlang:get({This, currentTouchInputFactory})), This, erlang:get({erlang:get({This, gameInputStrings}), 'UDPATE_CURRENT_TOUCH_INPUT_FACTORY'})),
            (fun(Target_N82454) -> (erlang:get({Target_N82454, '$class'})):toggle(Target_N82454, (erlang:get({This, '$class'})):isPaused(This), (fun(Target_N82485) -> (erlang:get({Target_N82485, '$class'})):getList(Target_N82485) end)(erlang:get({This, currentTouchInputFactory}))) end)(erlang:get({This, touchButtonFactory}));
            false -> ok
        end.

% throws Exception
updateTouch(This) ->
        (fun(Target_N82576) -> (erlang:get({Target_N82576, '$class'})):updateTouch(Target_N82576, This) end)(erlang:get({This, gameBehavior})).

% throws Exception
updateTouch2(This) ->
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})) of
            true ->
            case (((fun(Target_N82745) -> (erlang:get({Target_N82745, '$class'})):getCurrentLevel(Target_N82745) end)((fun(Target_N82752) -> (erlang:get({Target_N82752, '$class'})):getGameInfo(Target_N82752) end)(erlang:get({This, gameLayerManager}))) - (erlang:get({This, '$class'})):getStartLevel(This)) =:= 1) of
                true ->
                (erlang:get({This, '$class'})):setTouchPaintableP(This, 'NullPaintable':getInstance());
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
postInitTouch(This) ->
        (erlang:get({This, '$class'})):setTouchButtonsPaintable(This, 'TouchButtonsPaintableFactory':getInstance((fun(Target_N82902) -> (erlang:get({Target_N82902, '$class'})):getForegroundBasicColor(Target_N82902) end)(erlang:get({This, gameLayerManager})))),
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
        IsOverScan = (fun(Target_N83391) -> (erlang:get({Target_N83391, '$class'})):isOverScan(Target_N83391) end)((fun(Target_N83398) -> (erlang:get({Target_N83398, '$class'})):getOperatingSystemInstance(Target_N83398) end)('OperatingSystemFactory':getInstance())),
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
            case ((fun(Target_N83501) -> (erlang:get({Target_N83501, '$class'})):isTouch(Target_N83501) end)('TouchScreenFactory':getInstance()) andalso (fun(Target_N83525) -> (erlang:get({Target_N83525, '$class'})):isAny(Target_N83525) end)('InGameFeatures':new())) of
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
            (fun(Target_N83761) -> (erlang:get({Target_N83761, '$class'})):putF(Target_N83761, (fun(Target_N83781) -> (erlang:get({Target_N83781, '$class'})):toString(Target_N83781) end)((fun(Target_N83788) -> (erlang:get({Target_N83788, '$class'})):append(Target_N83788, ItemLabel) end)((fun(Target_N83795) -> (erlang:get({Target_N83795, '$class'})):append(Target_N83795, erlang:get({erlang:get({This, commonLabels}), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, "itemStateChanged") end)(erlang:get({This, logUtil})),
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
            (fun(Target_N84075) -> (erlang:get({Target_N84075, '$class'})):process(Target_N84075, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor})),
            (erlang:get({This, '$class'})):updateTouch(This),
            (erlang:get({This, '$class'})):updateScreenButtonPaintable(This),
            (fun(Target_N84154) -> (erlang:get({Target_N84154, '$class'})):sendNotifications(Target_N84154, erlang:get({This, gameLayerManager})) end)(erlang:get({This, sensorGameUpdateProcessor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N84203) -> (erlang:get({Target_N84203, '$class'})):put(Target_N84203, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "itemStateChanged", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateScreenButtonPaintable(This) ->
        (fun(Target_N84341) -> (erlang:get({Target_N84341, '$class'})):updateScreenButtonPaintable(Target_N84341, This) end)(erlang:get({This, gameBehavior})).

updateScreenButtonPaintable2(This) ->
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({erlang:get({This, touchFeatureFactory}), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})) of
            true ->
            (erlang:get({This, '$class'})):setTouchPaintableP(This, (erlang:get({This, '$class'})):getTouchButtonsPaintable(This)),
            (erlang:get({This, '$class'})):setStartLevel(This, (fun(Target_N84753) -> (erlang:get({Target_N84753, '$class'})):getCurrentLevel(Target_N84753) end)((fun(Target_N84760) -> (erlang:get({Target_N84760, '$class'})):getGameInfo(Target_N84760) end)(erlang:get({This, gameLayerManager}))));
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
            (fun(Target_N85390) -> (erlang:get({Target_N85390, '$class'})):setSelectedHighScores(Target_N85390, 'NullHighScoresSingletonFactory':getInstance()) end)(erlang:get({This, highScoresHelper}));
            false -> ok
        end,
        (fun(Target_N85435) -> (erlang:get({Target_N85435, '$class'})):putF(Target_N85435, (fun(Target_N85455) -> (erlang:get({Target_N85455, '$class'})):toString(Target_N85455) end)((fun(Target_N85462) -> (erlang:get({Target_N85462, '$class'})):appendboolean(Target_N85462, HighScoreSubmitted) end)((fun(Target_N85469) -> (erlang:get({Target_N85469, '$class'})):append(Target_N85469, "isHighScoreSubmitted: ") end)('StringMaker':new()))), This, "setHighScoreSubmitted") end)(erlang:get({This, logUtil}));
setHighScoreSubmitted(This, Argument1) ->
    'RunnableCanvas':setHighScoreSubmitted(This, Argument1).

getGameState(This) ->
        erlang:get({This, gameState}).

% throws Exception
setGameState(This, GameState) ->
        (fun(Target_N85641) -> (erlang:get({Target_N85641, '$class'})):putF(Target_N85641, (fun(Target_N85661) -> (erlang:get({Target_N85661, '$class'})):toString(Target_N85661) end)((fun(Target_N85668) -> (erlang:get({Target_N85668, '$class'})):append(Target_N85668, (fun(Target_N85719) -> (erlang:get({Target_N85719, '$class'})):toString(Target_N85719, GameState) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N85675) -> (erlang:get({Target_N85675, '$class'})):append(Target_N85675, erlang:get({erlang:get({This, gameStrings}), 'GAME_STATE'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameStrings}), 'SET_GAME_STATE'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, gameState}, GameState),
        (fun(Target_N85812) -> (erlang:get({Target_N85812, '$class'})):setStartTimeTNT(Target_N85812) end)(erlang:get({This, gameStateTimeHelper})),
        (erlang:get({This, '$class'})):updateEndGameProcessor(This),
        (erlang:get({This, '$class'})):updateGameKeyEventProcessor(This),
        (fun(Target_N85865) -> (erlang:get({Target_N85865, '$class'})):setGameState(Target_N85865, This) end)(erlang:get({This, gameBehavior})).

% throws Exception
updateGameState(This) ->
        GameAdState = (fun(Target_N85983) -> (erlang:get({Target_N85983, '$class'})):getCurrentInstance(Target_N85983) end)(erlang:get({This, gameAdStateFactory})),
        (erlang:get({GameAdState, '$class'})):processAdState(GameAdState, erlang:get({This, gameState}), (fun(Target_N86049) -> (erlang:get({Target_N86049, '$class'})):getGameType(Target_N86049) end)((fun(Target_N86056) -> (erlang:get({Target_N86056, '$class'})):getGameInfo(Target_N86056) end)(erlang:get({This, gameLayerManager})))),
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
        (fun(Target_N86310) -> (erlang:get({Target_N86310, '$class'})):removeAllGameKeyInputListeners(Target_N86310, This) end)(erlang:get({This, gameBehavior})).

removeAllGameKeyInputListeners2(This) ->
        (fun(Target_N86364) -> (erlang:get({Target_N86364, '$class'})):putF(Target_N86364, "Remove PlayerInput Listeners", This, "removeAllGameKeyInputListeners") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            PlayerGameInput = (fun(Target_N86424) -> (erlang:get({Target_N86424, '$class'})):get(Target_N86424, Index) end)(erlang:get({This, localPlayerGameInputList})),
            (erlang:get({This, '$class'})):removeKeyInputListener(This, PlayerGameInput),
            (erlang:get({PlayerGameInput, '$class'})):removeNonAIInputGameKeyEvents(PlayerGameInput)
        end, lists:seq(((fun(Target_N86558) -> (erlang:get({Target_N86558, '$class'})):size(Target_N86558) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)).

removeKeyInputListener(This, PlayerGameInput) ->
        (fun(Target_N86639) -> (erlang:get({Target_N86639, '$class'})):removeListener(Target_N86639, PlayerGameInput) end)(erlang:get({This, gameKeyEventHandler})).

% throws Exception
updateEndGameProcessor(This) ->
        (fun(Target_N86725) -> (erlang:get({Target_N86725, '$class'})):updateEndGameProcessor(Target_N86725, This) end)(erlang:get({This, gameBehavior})).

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
        (fun(Target_N87041) -> (erlang:get({Target_N87041, '$class'})):putF(Target_N87041, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLEANUP'})) end)(erlang:get({This, logUtil})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 10, "Cleaning Up"),
        (fun(Target_N87189) -> (erlang:get({Target_N87189, '$class'})):clear(Target_N87189) end)(erlang:get({This, primaryPlayerQueue})),
        (fun(Target_N87212) -> (erlang:get({Target_N87212, '$class'})):clear(Target_N87212) end)(erlang:get({This, secondaryPlayerQueue})),
        (fun(Target_N87235) -> (erlang:get({Target_N87235, '$class'})):clear(Target_N87235) end)('GameLevelDisplayChangeEventListenersFactory':getInstance()).

% throws Exception
loadResourceLoadingLevel(This, ResourceLoadingLevel) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        (erlang:get({GameInitializedEvent, '$class'})):setResourceLoadingLevel(GameInitializedEvent, ResourceLoadingLevel),
        (fun(Target_N87388) -> (erlang:get({Target_N87388, '$class'})):fireEvent(Target_N87388, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance()).

% throws Exception
loadResources(This, Level) when is_integer(Level) ->
        GameInitializedEvent = erlang:get({'GameInitializationUtil':getInstance(), 'EVENT'}),
        (erlang:get({GameInitializedEvent, '$class'})):setLevel(GameInitializedEvent, Level),
        (fun(Target_N87579) -> (erlang:get({Target_N87579, '$class'})):fireEvent(Target_N87579, GameInitializedEvent) end)('GameInitializedEventHandler':getInstance());
loadResources(This, Argument1) ->
    'RunnableCanvas':loadResources(This, Argument1).

% throws Exception
updateColor(This) ->
        ok.

% throws Exception
buildGame(This, Portion) when is_integer(Portion) ->
        try
        (fun(Target_N87709) -> (erlang:get({Target_N87709, '$class'})):endRecording(Target_N87709) end)(erlang:get({This, screenCapture})),
        (fun(Target_N87732) -> (erlang:get({Target_N87732, '$class'})):startRecording(Target_N87732) end)(erlang:get({This, screenCapture})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        Features = 'Features':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Generic Build"),
        (erlang:get({This, '$class'})):removeAllGameKeyInputListenersOnBuild(This),
        (erlang:get({This, '$class'})):updateTouch(This),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "High Scores"),
        (fun(Target_N87955) -> (erlang:get({Target_N87955, '$class'})):fetchHighScores(Target_N87955, (fun(Target_N87975) -> (erlang:get({Target_N87975, '$class'})):getGameInfo(Target_N87975) end)(erlang:get({This, gameLayerManager})), erlang:get({This, highScoresHelper})) end)(erlang:get({This, highScoresFactoryInterface})),
        (erlang:get({This, '$class'})):setHighScoresPaintable(This, 'NullPaintable':getInstance()),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Finishing."),
        (fun(Target_N88080) -> (erlang:get({Target_N88080, '$class'})):update(Target_N88080, (fun(Target_N88100) -> (erlang:get({Target_N88100, '$class'})):getGameInfo(Target_N88100) end)((erlang:get({This, '$class'})):getLayerManager(This)), This) end)((erlang:get({This, '$class'})):getEndGameInfoP(This)),
        erlang:put({This, isSingleKeyRepeatableProcessing}, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'}))),
        (erlang:get({This, '$class'})):setGameOver(This, false),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, "Finishing.."),
        (erlang:get({This, '$class'})):updateColor(This),
        (fun(Target_N88267) -> (erlang:get({Target_N88267, '$class'})):update(Target_N88267) end)((erlang:get({This, '$class'})):getStartIntermissionPaintable(This)),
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
            (fun(Target_N88646) -> (erlang:get({Target_N88646, '$class'})):putF(Target_N88646, "Show Game Paintable in DemoCanvas Thread", This, erlang:get({This, 'BUILD_GAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N88690) -> (erlang:get({Target_N88690, '$class'})):showGamePaintable(Target_N88690) end)(erlang:get({This, gameCanvasStartListener}));
            false ->
            (fun(Target_N88595) -> (erlang:get({Target_N88595, '$class'})):putF(Target_N88595, "No GameCanvasStartListener", This, erlang:get({This, 'BUILD_GAME'})) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N88720) -> (erlang:get({Target_N88720, '$class'})):setBasicColorP(Target_N88720, (fun(Target_N88740) -> (erlang:get({Target_N88740, '$class'})):getBackgroundBasicColor(Target_N88740) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N88765) -> (erlang:get({Target_N88765, '$class'})):buildGame(Target_N88765, This) end)(erlang:get({This, gameBehavior}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
buildGame(This, Argument1) ->
    'RunnableCanvas':buildGame(This, Argument1).

buildGame2(This) ->
        'PreLogUtil':put((fun(Target_N88870) -> (erlang:get({Target_N88870, '$class'})):toString(Target_N88870) end)((fun(Target_N88877) -> (erlang:get({Target_N88877, '$class'})):appendint(Target_N88877, (fun(Target_N88928) -> (erlang:get({Target_N88928, '$class'})):size(Target_N88928) end)(erlang:get({This, localPlayerGameInputList}))) end)((fun(Target_N88884) -> (erlang:get({Target_N88884, '$class'})):append(Target_N88884, erlang:get({erlang:get({This, gameInputStrings}), 'ENABLE_PLAYER_GAME_INPUTS'})) end)('StringMaker':new()))), This, erlang:get({This, 'BUILD_GAME'})),
        erlang:put({local, ?MODULE, 'N88842', playerGameInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N88842', playerGameInput}, (fun(Target_N89024) -> (erlang:get({Target_N89024, '$class'})):get(Target_N89024, Index) end)(erlang:get({This, localPlayerGameInputList}))),
            'PreLogUtil':put((fun(Target_N89085) -> (erlang:get({Target_N89085, '$class'})):toString(Target_N89085) end)((fun(Target_N89092) -> (erlang:get({Target_N89092, '$class'})):append(Target_N89092, (fun(Target_N89143) -> (erlang:get({Target_N89143, '$class'})):toString(Target_N89143) end)(erlang:get({local, ?MODULE, 'N88842', playerGameInput}))) end)((fun(Target_N89099) -> (erlang:get({Target_N89099, '$class'})):append(Target_N89099, erlang:get({erlang:get({This, gameInputStrings}), 'ENABLE_PLAYER_GAME_INPUT'})) end)('StringMaker':new()))), This, erlang:get({This, 'BUILD_GAME'})),
            (fun(Target_N89182) -> (erlang:get({Target_N89182, '$class'})):removeNonAIInputGameKeyEvents(Target_N89182) end)(erlang:get({local, ?MODULE, 'N88842', playerGameInput})),
            (erlang:get({This, '$class'})):addKeyInputListener(This, erlang:get({local, ?MODULE, 'N88842', playerGameInput}))
        end, lists:seq(((fun(Target_N89258) -> (erlang:get({Target_N89258, '$class'})):size(Target_N89258) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)).

addKeyInputListener(This, PlayerGameInput) ->
        (fun(Target_N89339) -> (erlang:get({Target_N89339, '$class'})):addListenerForPlayer(Target_N89339, PlayerGameInput, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)('GameKeyEventHandler':getInstance()).

setGameCanvasStartListener(This, GameCanvasStartListener) ->
        erlang:put({This, gameCanvasStartListener}, GameCanvasStartListener).

% throws Exception
loadState(This) ->
        (fun(Target_N89565) -> (erlang:get({Target_N89565, '$class'})):putF(Target_N89565, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})) end)(erlang:get({This, logUtil})),
        Hashtable = (erlang:get({This, '$class'})):getLoadStateHashtable(This),
        case ((Hashtable =/= undefined) andalso ((erlang:get({Hashtable, '$class'})):size(Hashtable) > 0)) of
            true ->
            LevelAsString = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('GameInfo', 'LEVEL_NAME'))),
            Level = (fun(Target_N89851) -> (erlang:get({Target_N89851, '$class'})):intValue(Target_N89851) end)(allbinary_java:to_string(LevelAsString)),
            GameInfo = (fun(Target_N89916) -> (erlang:get({Target_N89916, '$class'})):getGameInfo(Target_N89916) end)(erlang:get({This, gameLayerManager})),
            (erlang:get({GameInfo, '$class'})):setCurrentLevel(GameInfo, Level);
            false -> ok
        end.

% throws Exception
getLoadStateHashtable(This) ->
        (fun(Target_N90024) -> (erlang:get({Target_N90024, '$class'})):putF(Target_N90024, (fun(Target_N90044) -> (erlang:get({Target_N90044, '$class'})):toString(Target_N90044) end)((fun(Target_N90051) -> (erlang:get({Target_N90051, '$class'})):append(Target_N90051, (fun(Target_N90102) -> (erlang:get({Target_N90102, '$class'})):toString(Target_N90102, erlang:get({This, hashtable})) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90058) -> (erlang:get({Target_N90058, '$class'})):append(Target_N90058, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, "getLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({This, hashtable}).

setLoadStateHashtable(This, Hashtable) ->
        (fun(Target_N90237) -> (erlang:get({Target_N90237, '$class'})):putF(Target_N90237, (fun(Target_N90257) -> (erlang:get({Target_N90257, '$class'})):toString(Target_N90257) end)((fun(Target_N90264) -> (erlang:get({Target_N90264, '$class'})):append(Target_N90264, (fun(Target_N90315) -> (erlang:get({Target_N90315, '$class'})):toString(Target_N90315, Hashtable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90271) -> (erlang:get({Target_N90271, '$class'})):append(Target_N90271, erlang:get({erlang:get({This, commonLabels}), 'START_LABEL'})) end)('StringMaker':new()))), This, "setLoadStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:put({This, hashtable}, Hashtable).

getCurrentStateHashtable(This) ->
        Hashtable = (fun(Target_N90486) -> (erlang:get({Target_N90486, '$class'})):createHashtable(Target_N90486) end)(erlang:get({This, stdUtil})),
        Level = (fun(Target_N90558) -> (erlang:get({Target_N90558, '$class'})):getCurrentLevel(Target_N90558) end)((fun(Target_N90565) -> (erlang:get({Target_N90565, '$class'})):getGameInfo(Target_N90565) end)(erlang:get({This, gameLayerManager}))),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, (fun(Target_N90617) -> (erlang:get({Target_N90617, '$class'})):toString(Target_N90617) end)(erlang:get(allbinary_java:static_key('GameInfo', 'LEVEL_NAME'))), allbinary_java:to_string(Level)),
        (fun(Target_N90674) -> (erlang:get({Target_N90674, '$class'})):putF(Target_N90674, (fun(Target_N90694) -> (erlang:get({Target_N90694, '$class'})):toString(Target_N90694) end)((fun(Target_N90701) -> (erlang:get({Target_N90701, '$class'})):append(Target_N90701, (fun(Target_N90737) -> (erlang:get({Target_N90737, '$class'})):toString(Target_N90737, Hashtable) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N90708) -> (erlang:get({Target_N90708, '$class'})):append(Target_N90708, "End: ") end)('StringMaker':new()))), This, "getCurrentStateHashtable") end)(erlang:get({This, logUtil})),
        Hashtable.

paintGameOver(This, Graphics) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

draw(This, Graphics) ->
        (fun(Target_N90945) -> (erlang:get({Target_N90945, '$class'})):paint(Target_N90945, Graphics) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N90979) -> (erlang:get({Target_N90979, '$class'})):setBasicColorP(Target_N90979, Graphics, (fun(Target_N91007) -> (erlang:get({Target_N91007, '$class'})):getForegroundBasicColor(Target_N91007) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N91032) -> (erlang:get({Target_N91032, '$class'})):paint(Target_N91032, Graphics) end)(erlang:get({This, gameSpecificPaintable})).

clear(This, Graphics) ->
        (fun(Target_N91122) -> (erlang:get({Target_N91122, '$class'})):paint(Target_N91122, Graphics) end)(erlang:get({This, colorFillPaintable})).

paint(This, Graphics) ->
        (fun(Target_N91208) -> (erlang:get({Target_N91208, '$class'})):process(Target_N91208, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N91246) -> (erlang:get({Target_N91246, '$class'})):nextRefresh(Target_N91246) end)(erlang:get({This, baseGameStatistics})),
        (erlang:get({This, '$class'})):draw(This, Graphics),
        (fun(Target_N91303) -> (erlang:get({Target_N91303, '$class'})):paint(Target_N91303, Graphics) end)(erlang:get({This, menuPaintable})),
        (fun(Target_N91341) -> (erlang:get({Target_N91341, '$class'})):paint(Target_N91341, Graphics) end)(erlang:get({This, progressPaintable})).

paintThreed(This, Graphics) ->
        ok.

% throws Exception
processEndLevelIntermissionGameState(This) ->
        ok.

nonBotPaint(This, Graphics) ->
        (fun(Target_N91533) -> (erlang:get({Target_N91533, '$class'})):paint(Target_N91533, Graphics) end)(erlang:get({This, endGamePaintable})),
        (fun(Target_N91567) -> (erlang:get({Target_N91567, '$class'})):paint(Target_N91567, Graphics) end)(erlang:get({This, intermissionPaintable})),
        (erlang:get({This, '$class'})):paintIntermission(This, Graphics),
        (fun(Target_N91627) -> (erlang:get({Target_N91627, '$class'})):paint(Target_N91627, Graphics) end)(erlang:get({This, touchPaintable})).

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
        (fun(Target_N92142) -> (erlang:get({Target_N92142, '$class'})):keyPressedByDevice(Target_N92142, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
keyPressedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        case erlang:get({This, isSingleKeyRepeatableProcessing}) of
            true ->
            (fun(Target_N92272) -> (erlang:get({Target_N92272, '$class'})):keyPressedByDevice(Target_N92272, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
            false -> ok
        end;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyRepeatedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (fun(Target_N92390) -> (erlang:get({Target_N92390, '$class'})):keyReleasedByDevice(Target_N92390, This, KeyCode, DeviceId) end)(erlang:get({This, inputProcessor}));
keyReleasedByDevice(This, Argument1, Argument2) ->
    'RunnableCanvas':keyReleasedByDevice(This, Argument1, Argument2).

% throws Exception
handleRawKey(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        ok;
handleRawKey(This, Argument1, Argument2, Argument3) ->
    'RunnableCanvas':handleRawKey(This, Argument1, Argument2, Argument3).

endProgress(This, IsProgress) when is_boolean(IsProgress) ->
        erlang:put({local, ?MODULE, 'N92606', portion}, 30),
        case (IsProgress andalso (erlang:get({This, '$class'})):isMainCanvas(This)) of
            true ->
            MyCommandsFactory = 'MyCommandsFactory':getInstance(),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (fun(Target_N92796) -> (erlang:get({Target_N92796, '$class'})):commandAction(Target_N92796, erlang:get({MyCommandsFactory, 'SET_DISPLAYABLE'}), ProgressCanvas) end)((erlang:get({This, '$class'})):getCustomCommandListener(This)),
            erlang:put({local, ?MODULE, 'N92606', portion}, 4);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N92606', portion});
endProgress(This, Argument1) ->
    'RunnableCanvas':endProgress(This, Argument1).

% throws Exception
processPlayingGame(This) ->
        (fun(Target_N92928) -> (erlang:get({Target_N92928, '$class'})):update(Target_N92928) end)(erlang:get({This, cheatProcessor})),
        (fun(Target_N92955) -> (erlang:get({Target_N92955, '$class'})):update(Target_N92955) end)((fun(Target_N92962) -> (erlang:get({Target_N92962, '$class'})):getInputSensor(Target_N92962) end)(erlang:get({This, sensorGameUpdateProcessor}))),
        (fun(Target_N92986) -> (erlang:get({Target_N92986, '$class'})):process(Target_N92986) end)(erlang:get({This, gameInputProcessor})),
        (fun(Target_N93009) -> (erlang:get({Target_N93009, '$class'})):process(Target_N93009) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N93036) -> (erlang:get({Target_N93036, '$class'})):process(Target_N93036) end)(erlang:get({This, startIntermissionProcessor})).

% throws Exception
threadInit(This) ->
        ok.

% throws Exception
processGame(This) ->
        'RunnableCanvas':process(This),
        case 'AllBinaryMediaManager':update() of
            true ->
            case (not (fun(Target_N93170) -> (erlang:get({Target_N93170, '$class'})):process(Target_N93170) end)(erlang:get({This, primaryPlayerQueue}))) of
                true ->
                (fun(Target_N93198) -> (erlang:get({Target_N93198, '$class'})):process(Target_N93198) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N93227) -> (erlang:get({Target_N93227, '$class'})):process(Target_N93227) end)(erlang:get({This, mainStateProcessor})),
        (fun(Target_N93250) -> (erlang:get({Target_N93250, '$class'})):processInputList(Target_N93250) end)(erlang:get({This, menuInputProcessor})),
        (fun(Target_N93273) -> (erlang:get({Target_N93273, '$class'})):process(Target_N93273) end)(erlang:get({This, endGameProcessor})),
        (fun(Target_N93296) -> (erlang:get({Target_N93296, '$class'})):nextFrame(Target_N93296) end)(erlang:get({This, baseGameStatistics})).

notifyDonePainting(This) ->
        begin % synchronized
            (fun(Target_N93363) -> (erlang:get({Target_N93363, '$class'})):notifyObject(Target_N93363, This) end)(erlang:get({This, threadObjectUtil}))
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
            (fun(Target_N93794) -> (erlang:get({Target_N93794, '$class'})):putF(Target_N93794, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 50, "Game Thread"),
            (erlang:get({This, '$class'})):setCurrentThread(This),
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
            GameAdState = (fun(Target_N94193) -> (erlang:get({Target_N94193, '$class'})):getCurrentInstance(Target_N94193) end)(erlang:get({This, gameAdStateFactory})),
            (erlang:get({GameAdState, '$class'})):init(GameAdState),
            (erlang:get({GameAdState, '$class'})):setGameIsReady(GameAdState, true),
            (fun(Target_N94278) -> (erlang:get({Target_N94278, '$class'})):run(Target_N94278, This) end)(erlang:get({This, gameBehavior})),
            (fun(Target_N94307) -> (erlang:get({Target_N94307, '$class'})):putF(Target_N94307, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N94386) -> (erlang:get({Target_N94386, '$class'})):put(Target_N94386, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
run2(This) ->
        Features = 'Features':getInstance(),
        case ((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AS_GAME_THREAD'})) orelse 'J2MEUtil':isHTML()) of
            true ->
            case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AS_GAME_THREAD'})) of
                true ->
                (fun(Target_N94997) -> (erlang:get({Target_N94997, '$class'})):putF(Target_N94997, (fun(Target_N95017) -> (erlang:get({Target_N95017, '$class'})):getName(Target_N95017) end)(erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AS_GAME_THREAD'})), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case 'J2MEUtil':isHTML() of
                true ->
                (fun(Target_N95099) -> (erlang:get({Target_N95099, '$class'})):putF(Target_N95099, erlang:get({'GraphicsStrings':getInstance(), 'HTML'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
            (erlang:get({CurrentDisplayableFactory, '$class'})):setRunnable(CurrentDisplayableFactory, erlang:get({This, gameRunnable})),
            (erlang:get({CurrentDisplayableFactory, '$class'})):setDisplayable(CurrentDisplayableFactory, This),
            (fun(Target_N95284) -> (erlang:get({Target_N95284, '$class'})):onResume(Target_N95284) end)('OpenGLThreadUtil':getInstance());
            false ->
            case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS'})) of
            true ->
            (fun(Target_N94788) -> (erlang:get({Target_N94788, '$class'})):putF(Target_N94788, (fun(Target_N94808) -> (erlang:get({Target_N94808, '$class'})):getName(Target_N94808) end)(erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS'})), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N94863) -> (erlang:get({Target_N94863, '$class'})):onResume(Target_N94863) end)('OpenGLThreadUtil':getInstance()),
            (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({This, '$class'})):run3(This),
                Loop();
            false -> ok end end)(),
            (erlang:get({This, '$class'})):'end'(This);
            false ->
            (fun(Target_N94677) -> (erlang:get({Target_N94677, '$class'})):putF(Target_N94677, "this thread", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({This, '$class'})):run3(This),
                Loop();
            false -> ok end end)(),
            (erlang:get({This, '$class'})):'end'(This)
        end
        end.

% throws Exception
run3(This) ->
        (fun(Target_N95355) -> (erlang:get({Target_N95355, '$class'})):setStartTime(Target_N95355, (fun(Target_N95375) -> (erlang:get({Target_N95375, '$class'})):setStartTime(Target_N95375) end)(erlang:get({This, gameTickTimeDelayHelper}))) end)(erlang:get({This, loopTimeHelper})),
        (fun(Target_N95400) -> (erlang:get({Target_N95400, '$class'})):update(Target_N95400) end)(erlang:get({This, gameTickDisplayInfoSingleton})),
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
                    case ((fun(Target_N95664) -> (erlang:get({Target_N95664, '$class'})):getGameType(Target_N95664) end)((fun(Target_N95671) -> (erlang:get({Target_N95671, '$class'})):getGameInfo(Target_N95671) end)(erlang:get({This, gameLayerManager}))) =/= erlang:get({erlang:get({This, gameTypeFactory}), 'BOT'})) of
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
            (fun(Target_N95836) -> (erlang:get({Target_N95836, '$class'})):put(Target_N95836, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'SET_RUNNING'}), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) ->
    'RunnableCanvas':setRunning(This, Argument1).

% throws Exception
'end'(This) ->
        (fun(Target_N95977) -> (erlang:get({Target_N95977, '$class'})):endRecording(Target_N95977) end)(erlang:get({This, screenCapture})),
        (fun(Target_N96000) -> (erlang:get({Target_N96000, '$class'})):add(Target_N96000, (fun(Target_N96020) -> (erlang:get({Target_N96020, '$class'})):toString(Target_N96020) end)((fun(Target_N96027) -> (erlang:get({Target_N96027, '$class'})):append(Target_N96027, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N96034) -> (erlang:get({Target_N96034, '$class'})):append(Target_N96034, (fun(Target_N96055) -> (erlang:get({Target_N96055, '$class'})):toString(Target_N96055) end)(erlang:get({This, baseGameStatistics}))) end)('StringMaker':new())))) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N96111) -> (erlang:get({Target_N96111, '$class'})):init(Target_N96111) end)(erlang:get({This, baseGameStatistics})),
        (fun(Target_N96134) -> (erlang:get({Target_N96134, '$class'})):removeListener(Target_N96134, erlang:get({This, cheatProcessor})) end)(erlang:get({This, gameKeyEventHandler})),
        (erlang:get({This, '$class'})):close(This),
        (erlang:get({This, '$class'})):removeAllGameKeyInputListeners(This),
        (erlang:get({This, '$class'})):endGameThread(This).

% throws Exception
endGameThread(This) ->
        (fun(Target_N96252) -> (erlang:get({Target_N96252, '$class'})):removeListener(Target_N96252, This) end)('DisplayChangeEventHandler':getInstance()),
        (fun(Target_N96286) -> (erlang:get({Target_N96286, '$class'})):clear(Target_N96286) end)('GameLevelDisplayChangeEventListenersFactory':getInstance()),
        GameAdState = (fun(Target_N96322) -> (erlang:get({Target_N96322, '$class'})):getCurrentInstance(Target_N96322) end)(erlang:get({This, gameAdStateFactory})),
        (erlang:get({GameAdState, '$class'})):notPlayingAdState(GameAdState).

createHighScore(This, Score) when is_integer(Score) ->
        GameInfo = (fun(Target_N96431) -> (erlang:get({Target_N96431, '$class'})):getGameInfo(Target_N96431) end)(erlang:get({This, gameLayerManager})),
        'HighScore':new(0, "NONE", 'GameInfo':new((erlang:get({GameInfo, '$class'})):getGameType(GameInfo), (erlang:get({GameInfo, '$class'})):getGameMode(GameInfo), erlang:get({'PlayerTypesFactory':getInstance(), 'PLAYER_TYPE_ONE'}), 0, 0), Score);
createHighScore(This, Argument1) ->
    'RunnableCanvas':createHighScore(This, Argument1).

% throws Exception
setHighScore(This, AbeClientInformation, Name, Score, AutoSubmit, IsLast) when (is_list(Name) orelse Name =:= undefined), is_integer(Score), is_boolean(AutoSubmit), is_boolean(IsLast) ->
        (fun(Target_N96633) -> (erlang:get({Target_N96633, '$class'})):setHighScore(Target_N96633, AbeClientInformation, This, Name, Score, AutoSubmit, IsLast) end)(erlang:get({This, gameBehavior}));
setHighScore(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RunnableCanvas':setHighScore(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
setHighScore2(This, AbeClientInformation, Name, Score, AutoSubmit, IsLast) when (is_list(Name) orelse Name =:= undefined), is_integer(Score), is_boolean(AutoSubmit), is_boolean(IsLast) ->
        HighScore = (erlang:get({This, '$class'})):createHighScore(This, Score),
        TextBox = 'HighScoreTextBox':new(erlang:get({This, highScoresFactoryInterface}), erlang:get({This, highScoresHelper}), AbeClientInformation, (fun(Target_N96967) -> (erlang:get({Target_N96967, '$class'})):getGameInfo(Target_N96967) end)(erlang:get({This, gameLayerManager})), (erlang:get({This, '$class'})):getCustomCommandListener(This), Name, HighScore, (fun(Target_N97013) -> (erlang:get({Target_N97013, '$class'})):getBackgroundBasicColor(Target_N97013) end)(erlang:get({This, gameLayerManager})), (fun(Target_N97032) -> (erlang:get({Target_N97032, '$class'})):getForegroundBasicColor(Target_N97032) end)(erlang:get({This, gameLayerManager}))),
        case IsLast of
            true ->
            (fun(Target_N97092) -> (erlang:get({Target_N97092, '$class'})):commandAction(Target_N97092, erlang:get({'GameCommandsFactory':getInstance(), 'SET_MENU_DISPLAYABLE'}), TextBox) end)((erlang:get({This, '$class'})):getCustomCommandListener(This));
            false -> ok
        end,
        case AutoSubmit of
            true ->
            (fun(Target_N97169) -> (erlang:get({Target_N97169, '$class'})):runTask(Target_N97169, 'SaveHighScoreRunnable':new(IsLast, TextBox)) end)('SecondaryThreadPool':getInstance());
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
        erlang:put({local, ?MODULE, 'N98362', playerGameInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N98362', playerGameInput}, (fun(Target_N98423) -> (erlang:get({Target_N98423, '$class'})):get(Target_N98423, Index) end)(erlang:get({This, localPlayerGameInputList}))),
            (fun(Target_N98467) -> (erlang:get({Target_N98467, '$class'})):removeListener(Target_N98467, erlang:get({local, ?MODULE, 'N98362', playerGameInput})) end)(erlang:get({This, gameKeyEventHandler}))
        end, lists:seq(((fun(Target_N98531) -> (erlang:get({Target_N98531, '$class'})):size(Target_N98531) end)(erlang:get({This, localPlayerGameInputList})) - 1), 0, -1)),
        (fun(Target_N98587) -> (erlang:get({Target_N98587, '$class'})):clear(Target_N98587) end)(erlang:get({This, localPlayerGameInputList})).

addPlayerGameInput(This, PlayerGameInput) ->
        (fun(Target_N98635) -> (erlang:get({Target_N98635, '$class'})):add(Target_N98635, PlayerGameInput) end)(erlang:get({This, localPlayerGameInputList})).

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
        ((fun(Target_N101037) -> (erlang:get({Target_N101037, '$class'})):isAnyThreed(Target_N101037) end)('OpenGLFeatureUtil':getInstance()) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))).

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

