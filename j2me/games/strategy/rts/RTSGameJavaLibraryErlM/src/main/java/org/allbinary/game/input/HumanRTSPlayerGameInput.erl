% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.input
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.form.RTSFormInput
% import org.allbinary.game.layer.MultiSelectPaintable
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerInfoPaintable
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder
% import org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder
% import org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder
% import org.allbinary.input.motion.button.RTSTouchButtonsBuilder
% import org.allbinary.media.audio.SelectBuildingSound
% import org.allbinary.util.BasicArrayList
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.input.motion.button.TouchButtonsBuilderFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonLabels
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.view.ViewPositionBase

-module('HumanRTSPlayerGameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BaseMotionGestureEventListener
-allbinary_super(['RTSPlayerGameInput']).
-allbinary_implements(['BaseMotionGestureEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSPlayerGameInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, isDragging}, false),
    erlang:put({This, gameStateFactory}, 'GameStateFactory':getInstance()),
    erlang:put({This, rectangleCollisionUtil}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, touchMotionGestureFactory}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'PRESSED'}, erlang:get({erlang:get({This, touchMotionGestureFactory}), 'PRESSED'})),
    erlang:put({This, 'RELEASED'}, erlang:get({erlang:get({This, touchMotionGestureFactory}), 'RELEASED'})),
    allbinary_java:init_field(This, touchButtonsBuilderFactory, undefined),
    allbinary_java:init_field(This, notYoursGameNotificationEvent, undefined),
    erlang:put({This, selectedRtsLayer}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    erlang:put({This, startPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, endPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, 'POSSIBLE'}, "Possible: "),
    erlang:put({This, 'AT'}, "At: "),
    erlang:put({This, 'METHOD'}, "makeSelection"),
    erlang:put({This, 'ADDING'}, "Adding: "),
    erlang:put({This, 'SPACE'}, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
    erlang:put({This, multiSelectPaintable}, 'MultiSelectPaintable':new()),
    ok.


new(GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory),
    This.

'$init'(This, GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory) when is_integer(PlayerInputId) ->
        'RTSPlayerGameInput':'$init'(This, GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface),
        init_fields(This),
        erlang:put({This, touchButtonsBuilderFactory}, TouchButtonsBuilderFactory),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, notYoursGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NOT_YOURS'}), (fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):getAt(Target_N67671, 2) end)('SmallIntegerSingletonFactory':getInstance()), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):addListenerInterface(Target_N67749, This) end)('BasicMotionGesturesHandler':getInstance()).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N68108) -> (erlang:get({Target_N68108, '$class'})):setBasicColorP(Target_N68108, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, notYoursGameNotificationEvent})).

% throws Exception
processDraggingMotionInput(This, LayerManager) ->
        try
        MotionGestureEvent = (fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):get(Target_N68242, ((fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):size(Target_N68266) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)) - 1)) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)),
        MotionGestureInput = (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent),
        RtsFormInput = (erlang:get({This, '$class'})):getSelectedRtsFormInput(This),
        case (MotionGestureInput =:= erlang:get({This, 'PRESSED'})) of
            true ->
            erlang:put({local, ?MODULE, 'N68213', point}, (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)),
            case (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):isInForm(Target_N69033, erlang:get({local, ?MODULE, 'N68213', point})) end)((fun(Target_N69040) -> (erlang:get({Target_N69040, '$class'})):getCurrentScrollSelectionForm(Target_N69040) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) of
                true ->
                erlang:put({This, isDragging}, (erlang:get({RtsFormInput, '$class'})):processSticky(RtsFormInput, (erlang:get({This, '$class'})):getSelectedRtsLayer(This), (erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This), LayerManager, erlang:get({local, ?MODULE, 'N68213', point})));
                false -> ok
            end;
            false ->
            case (MotionGestureInput =:= erlang:get({This, 'RELEASED'})) of
            true ->
            erlang:put({local, ?MODULE, 'N68213', point}, (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)),
            case (fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):isInForm(Target_N68524, erlang:get({local, ?MODULE, 'N68213', point})) end)((fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):getCurrentScrollSelectionForm(Target_N68531) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) of
                true ->
                (erlang:get({RtsFormInput, '$class'})):processAtPoint(RtsFormInput, (erlang:get({This, '$class'})):getSelectedRtsLayer(This), (erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This), LayerManager, erlang:get({local, ?MODULE, 'N68213', point}));
                false ->
                case (erlang:get({RtsFormInput, '$class'})):isStickyItemSelected(RtsFormInput) of
                true ->
                PreviousRtsFormInput = RtsFormInput,
                (erlang:get({This, '$class'})):select(This, MotionGestureEvent),
                (fun(Target_N68690) -> (erlang:get({Target_N68690, '$class'})):selectAllPreselected(Target_N68690) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
                (erlang:get({PreviousRtsFormInput, '$class'})):processAtPoint(PreviousRtsFormInput, (erlang:get({This, '$class'})):getSelectedRtsLayer(This), (erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This), LayerManager, erlang:get({local, ?MODULE, 'N68213', point})),
                (fun(Target_N68774) -> (erlang:get({Target_N68774, '$class'})):deselectAllPreselected(Target_N68774) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This));
                false ->
                (erlang:get({This, '$class'})):select(This, MotionGestureEvent)
            end
            end,
            (erlang:get({RtsFormInput, '$class'})):setStickyItemSelected(RtsFormInput, false),
            (erlang:get({RtsFormInput, '$class'})):setSelectedStickyItem(RtsFormInput, 'ABCustomItem':getNullInstance()),
            (erlang:get({RtsFormInput, '$class'})):setSelectedStickyItemIndex(RtsFormInput, (-1)),
            throw({'$return', true});
            false -> ok
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

makeSelection(This) ->
        RtsLayerList = erlang:get({(fun(Target_N69554) -> (erlang:get({Target_N69554, '$class'})):getPlayerOwnedRTSLayers(Target_N69554) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)), rtsLayerList}),
        erlang:put({local, ?MODULE, 'N69521', rectX1}, (fun(Target_N69601) -> (erlang:get({Target_N69601, '$class'})):getX(Target_N69601) end)(erlang:get({This, startPoint}))),
        erlang:put({local, ?MODULE, 'N69521', rectY1}, (fun(Target_N69643) -> (erlang:get({Target_N69643, '$class'})):getY(Target_N69643) end)(erlang:get({This, startPoint}))),
        erlang:put({local, ?MODULE, 'N69521', rectX2}, (fun(Target_N69685) -> (erlang:get({Target_N69685, '$class'})):getX(Target_N69685) end)(erlang:get({This, endPoint}))),
        erlang:put({local, ?MODULE, 'N69521', rectY2}, (fun(Target_N69727) -> (erlang:get({Target_N69727, '$class'})):getY(Target_N69727) end)(erlang:get({This, endPoint}))),
        case (erlang:get({local, ?MODULE, 'N69521', rectX1}) > erlang:get({local, ?MODULE, 'N69521', rectX2})) of
            true ->
            erlang:put({local, ?MODULE, 'N69521', rectX2}, erlang:get({local, ?MODULE, 'N69521', rectX1})),
            erlang:put({local, ?MODULE, 'N69521', rectX1}, (fun(Target_N69827) -> (erlang:get({Target_N69827, '$class'})):getX(Target_N69827) end)(erlang:get({This, endPoint})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N69521', rectY1}) > erlang:get({local, ?MODULE, 'N69521', rectY2})) of
            true ->
            erlang:put({local, ?MODULE, 'N69521', rectY2}, erlang:get({local, ?MODULE, 'N69521', rectY1})),
            erlang:put({local, ?MODULE, 'N69521', rectY1}, (fun(Target_N69920) -> (erlang:get({Target_N69920, '$class'})):getY(Target_N69920) end)(erlang:get({This, endPoint})));
            false -> ok
        end,
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'AT'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N69521', rectX1})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N69521', rectY1})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N69521', rectX2})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N69521', rectY2})),
        (fun(Target_N70253) -> (erlang:get({Target_N70253, '$class'})):putF(Target_N70253, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N69521', rtsLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69521', rtsLayer}, (erlang:get({RtsLayerList, '$class'})):get(RtsLayerList, Index)),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            ViewPosition = (fun(Target_N70458) -> (erlang:get({Target_N70458, '$class'})):getViewPosition(Target_N70458) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'POSSIBLE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70544) -> (erlang:get({Target_N70544, '$class'})):getName(Target_N70544) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'AT'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) + (fun(Target_N70674) -> (erlang:get({Target_N70674, '$class'})):getHalfWidth(Target_N70674) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer})))))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) + (fun(Target_N70772) -> (erlang:get({Target_N70772, '$class'})):getHalfHeight(Target_N70772) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer})))))),
            (fun(Target_N70796) -> (erlang:get({Target_N70796, '$class'})):putF(Target_N70796, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD'})) end)(erlang:get({This, logUtil})),
            case (fun(Target_N70852) -> (erlang:get({Target_N70852, '$class'})):isInside(Target_N70852, erlang:get({local, ?MODULE, 'N69521', rectX1}), erlang:get({local, ?MODULE, 'N69521', rectY1}), erlang:get({local, ?MODULE, 'N69521', rectX2}), erlang:get({local, ?MODULE, 'N69521', rectY2}), ((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) + (fun(Target_N70924) -> (erlang:get({Target_N70924, '$class'})):getHalfWidth(Target_N70924) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer}))), ((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) + (fun(Target_N70961) -> (erlang:get({Target_N70961, '$class'})):getHalfHeight(Target_N70961) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer})))) end)(erlang:get({This, rectangleCollisionUtil})) of
                true ->
                (fun(Target_N70988) -> (erlang:get({Target_N70988, '$class'})):putF(Target_N70988, (fun(Target_N71008) -> (erlang:get({Target_N71008, '$class'})):toString(Target_N71008) end)((fun(Target_N71015) -> (erlang:get({Target_N71015, '$class'})):append(Target_N71015, (fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):getName(Target_N71058) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer}))) end)((fun(Target_N71022) -> (erlang:get({Target_N71022, '$class'})):append(Target_N71022, erlang:get({This, 'ADDING'})) end)('StringMaker':new()))), This, erlang:get({This, 'METHOD'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N71097) -> (erlang:get({Target_N71097, '$class'})):select(Target_N71097) end)(erlang:get({local, ?MODULE, 'N69521', rtsLayer})),
                (fun(Target_N71117) -> (erlang:get({Target_N71117, '$class'})):addSelectedRTSLayer(Target_N71117, erlang:get({local, ?MODULE, 'N69521', rtsLayer})) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This));
                false -> ok
            end
        end, lists:seq(((erlang:get({RtsLayerList, '$class'})):size(RtsLayerList) - 1), 0, -1)),
        GameLayer = (fun(Target_N71252) -> (erlang:get({Target_N71252, '$class'})):getLastSelectedRtsLayer(Target_N71252) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
        case (GameLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            LastRTSLayer = GameLayer,
            case ((erlang:get({LastRTSLayer, '$class'})):getScrollSelectionForm(LastRTSLayer) =/= 'ScrollSelectionForm':getNullScrollSelectionForm()) of
                true ->
                (erlang:get({This, '$class'})):updateForm(This, (erlang:get({LastRTSLayer, '$class'})):getScrollSelectionForm(LastRTSLayer), (erlang:get({LastRTSLayer, '$class'})):getRTSFormInput(LastRTSLayer)),
                (erlang:get({This, '$class'})):setSelectedRtsLayer(This, LastRTSLayer);
                false -> ok
            end;
            false -> ok
        end,
        (erlang:get({This, '$class'})):updatePaintable(This).

% throws Exception
processSelectionBoxMotionInput(This, LayerManager) ->
        lists:foreach(fun(Index) ->
            MotionGestureEvent = (fun(Target_N71578) -> (erlang:get({Target_N71578, '$class'})):get(Target_N71578, Index) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)),
            MotionGestureInput = (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent),
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (MotionGestureInput =:= erlang:get({erlang:get({This, touchMotionGestureFactory}), 'PRESSED'})) of
                true ->
                erlang:put({This, startPoint}, Point),
                erlang:put({This, endPoint}, Point);
                false ->
                case (MotionGestureInput =:= erlang:get({erlang:get({This, touchMotionGestureFactory}), 'RELEASED'})) of
                true ->
                erlang:put({This, endPoint}, Point),
                (erlang:get({This, '$class'})):makeSelection(This),
                erlang:put({This, startPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
                erlang:put({This, endPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}));
                false ->
                erlang:put({This, endPoint}, Point)
            end
            end
        end, lists:seq(((fun(Target_N72086) -> (erlang:get({Target_N72086, '$class'})):size(Target_N72086) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)) - 1), 0, -1)).

% throws Exception
processMotionInput(This, LayerManager) ->
        case ((fun(Target_N72209) -> (erlang:get({Target_N72209, '$class'})):size(Target_N72209) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)) > 0) of
            true ->
            EndDrag = (erlang:get({This, '$class'})):processDraggingMotionInput(This, LayerManager),
            case (not erlang:get({This, isDragging})) of
                true ->
                (erlang:get({This, '$class'})):processSelectionBoxMotionInput(This, LayerManager);
                false -> ok
            end,
            case EndDrag of
                true ->
                erlang:put({This, isDragging}, false);
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N72393) -> (erlang:get({Target_N72393, '$class'})):clear(Target_N72393) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)).

setSelectedRtsFormInput(This, SelectedRtsFormInput) ->
        LogUtil = 'LogUtil':getInstance(),
        (fun(Target_N72540) -> (erlang:get({Target_N72540, '$class'})):putF(Target_N72540, (fun(Target_N72560) -> (erlang:get({Target_N72560, '$class'})):toString(Target_N72560) end)((fun(Target_N72567) -> (erlang:get({Target_N72567, '$class'})):append(Target_N72567, (fun(Target_N72623) -> (erlang:get({Target_N72623, '$class'})):toString(Target_N72623, SelectedRtsFormInput) end)('StringUtil':getInstance())) end)((fun(Target_N72574) -> (erlang:get({Target_N72574, '$class'})):append(Target_N72574, erlang:get({'CommonLabels':getInstance(), 'START'})) end)('StringMaker':new()))), This, "setSelectedRtsFormInput") end)(erlang:get({This, logUtil})),
        'RTSPlayerGameInput':setSelectedRtsFormInput(This, SelectedRtsFormInput),
        (erlang:get({This, '$class'})):setSelectedRtsLayer(This, 'CollidableDestroyableDamageableLayer':getNullInstance()).

updateFormForLayer(This, RtsLayer) ->
        ScrollSelectionForm = (erlang:get({RtsLayer, '$class'})):getScrollSelectionForm(RtsLayer),
        case ((ScrollSelectionForm =/= 'ScrollSelectionForm':getNullScrollSelectionForm()) andalso (array:get(0, (fun(Target_N72895) -> (erlang:get({Target_N72895, '$class'})):getGroupInterface(Target_N72895) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) =:= array:get(0, (erlang:get({RtsLayer, '$class'})):getGroupInterface(RtsLayer)))) of
            true ->
            (erlang:get({This, '$class'})):updateForm(This, ScrollSelectionForm, (erlang:get({RtsLayer, '$class'})):getRTSFormInput(RtsLayer)),
            (fun(Target_N73126) -> (erlang:get({Target_N73126, '$class'})):setSelectedRTSLayer(Target_N73126, 'CollidableDestroyableDamageableLayer':getNullInstance()) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
            (erlang:get({This, '$class'})):setSelectedRtsLayer(This, RtsLayer);
            false ->
            (fun(Target_N72949) -> (erlang:get({Target_N72949, '$class'})):setCurrentScrollSelectionForm(Target_N72949, (fun(Target_N72969) -> (erlang:get({Target_N72969, '$class'})):getBuildingScrollSelectionForm(Target_N72969) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)),
            (erlang:get({This, '$class'})):setSelectedRtsFormInput(This, (fun(Target_N73006) -> (erlang:get({Target_N73006, '$class'})):getRTSFormInput(Target_N73006) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))),
            (fun(Target_N73035) -> (erlang:get({Target_N73035, '$class'})):setSelectedRTSLayer(Target_N73035, 'CollidableDestroyableDamageableLayer':getNullInstance()) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This))
        end.

updateForm(This, ScrollSelectionForm, RtfFormInput) ->
        (fun(Target_N73253) -> (erlang:get({Target_N73253, '$class'})):setCurrentScrollSelectionForm(Target_N73253, ScrollSelectionForm) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)),
        (erlang:get({This, '$class'})):setSelectedRtsFormInput(This, RtfFormInput).

% throws Exception
setSelectedRTSLayer(This, RtSLayer, GeographicMapCellPosition) ->
        try
        case ((RtSLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (array:get(0, (fun(Target_N73441) -> (erlang:get({Target_N73441, '$class'})):getGroupInterface(Target_N73441) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) =/= array:get(0, (erlang:get({RtSLayer, '$class'})):getGroupInterface(RtSLayer)))) of
            true ->
            (fun(Target_N73495) -> (erlang:get({Target_N73495, '$class'})):add(Target_N73495, 'ErrorSound':getInstance()) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)),
            (fun(Target_N73537) -> (erlang:get({Target_N73537, '$class'})):fireEvent(Target_N73537, erlang:get({This, notYoursGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance()),
            throw({'$return', ok});
            false -> ok
        end,
        GameCanvas = (erlang:get({This, '$class'})):getGameCanvas(This),
        case (RtSLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (fun(Target_N74085) -> (erlang:get({Target_N74085, '$class'})):add(Target_N74085, 'SelectBuildingSound':getInstance()) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)),
            RtsLayer = RtSLayer,
            (erlang:get({RtsLayer, '$class'})):select(RtsLayer),
            (erlang:get({This, '$class'})):updateFormForLayer(This, RtsLayer),
            case ((erlang:get({GameCanvas, '$class'})):getGameState(GameCanvas) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
                true ->
                case (erlang:get({RtsLayer, '$class'})):isSelfUpgradeable(RtsLayer) of
                    true ->
                    (erlang:get({GameCanvas, '$class'})):updateCurrentTouchInputFactory(GameCanvas, 'RTSTouchButtonsBuilder':new());
                    false ->
                    (erlang:get({GameCanvas, '$class'})):updateCurrentTouchInputFactory(GameCanvas, 'NoBuildingSelectedTouchButtonsBuilder':new())
                end;
                false ->
                EndLevelTouchButtonsBuilder = 'EndLevelTouchButtonsBuilder':new(),
                case (erlang:get({This, touchButtonsBuilderFactory}) =/= undefined) of
                    true ->
                    (erlang:get({EndLevelTouchButtonsBuilder, '$class'})):add(EndLevelTouchButtonsBuilder, (fun(Target_N74365) -> (erlang:get({Target_N74365, '$class'})):getInstance(Target_N74365) end)(erlang:get({This, touchButtonsBuilderFactory})));
                    false -> ok
                end,
                (erlang:get({GameCanvas, '$class'})):updateCurrentTouchInputFactory(GameCanvas, EndLevelTouchButtonsBuilder)
            end;
            false ->
            (fun(Target_N73671) -> (erlang:get({Target_N73671, '$class'})):putF(Target_N73671, "Set Player Default Form", This, "setSelectedRTSLayer") end)(erlang:get({This, logUtil})),
            (fun(Target_N73708) -> (erlang:get({Target_N73708, '$class'})):setCurrentScrollSelectionForm(Target_N73708, (fun(Target_N73728) -> (erlang:get({Target_N73728, '$class'})):getBuildingScrollSelectionForm(Target_N73728) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This)),
            (erlang:get({This, '$class'})):setSelectedRtsFormInput(This, (fun(Target_N73765) -> (erlang:get({Target_N73765, '$class'})):getRTSFormInput(Target_N73765) end)((erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This))),
            (fun(Target_N73794) -> (erlang:get({Target_N73794, '$class'})):setSelectedRTSLayer(Target_N73794, 'CollidableDestroyableDamageableLayer':getNullInstance()) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
            case ((erlang:get({GameCanvas, '$class'})):getGameState(GameCanvas) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
                true ->
                (erlang:get({GameCanvas, '$class'})):updateCurrentTouchInputFactory(GameCanvas, 'NoBuildingSelectedTouchButtonsBuilder':new());
                false ->
                EndLevelNoBuildingSelectedTouchButtonsBuilder = 'EndLevelNoBuildingSelectedTouchButtonsBuilder':new(),
                case (erlang:get({This, touchButtonsBuilderFactory}) =/= undefined) of
                    true ->
                    (erlang:get({EndLevelNoBuildingSelectedTouchButtonsBuilder, '$class'})):add(EndLevelNoBuildingSelectedTouchButtonsBuilder, (fun(Target_N73974) -> (erlang:get({Target_N73974, '$class'})):getInstance(Target_N73974) end)(erlang:get({This, touchButtonsBuilderFactory})));
                    false -> ok
                end,
                (erlang:get({GameCanvas, '$class'})):updateCurrentTouchInputFactory(GameCanvas, EndLevelNoBuildingSelectedTouchButtonsBuilder)
            end
        end,
        (fun(Target_N74541) -> (erlang:get({Target_N74541, '$class'})):setSelectedGeographicCellPosition(Target_N74541, GeographicMapCellPosition) end)((erlang:get({This, '$class'})):getSelectedRtsFormInput(This)),
        (fun(Target_N74575) -> (erlang:get({Target_N74575, '$class'})):setSelectedRTSLayer(Target_N74575, RtSLayer) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
        (erlang:get({This, '$class'})):updatePaintable(This)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updatePaintable(This) ->
        List = (fun(Target_N74783) -> (erlang:get({Target_N74783, '$class'})):getSelectedBasicArrayList(Target_N74783) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
        case ((erlang:get({List, '$class'})):size(List) > 1) of
            true ->
            GeographicMapCompositeInterface = (erlang:get({This, '$class'})):getGameCanvas(This),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            (fun(Target_N75158) -> (erlang:get({Target_N75158, '$class'})):setBasicColorP(Target_N75158, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, multiSelectPaintable})),
            (fun(Target_N75200) -> (erlang:get({Target_N75200, '$class'})):update(Target_N75200, List) end)(erlang:get({This, multiSelectPaintable})),
            (fun(Target_N75234) -> (erlang:get({Target_N75234, '$class'})):updateRTSLayerInfoSelection(Target_N75234, erlang:get({This, multiSelectPaintable})) end)((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This));
            false ->
            case ((erlang:get({List, '$class'})):size(List) =:= 1) of
            true ->
            RtsLayer = (erlang:get({List, '$class'})):get(List, 0),
            (fun(Target_N74993) -> (erlang:get({Target_N74993, '$class'})):updateRTSLayerInfoSelection(Target_N74993, (erlang:get({RtsLayer, '$class'})):createHudPaintable(RtsLayer)) end)((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This));
            false ->
            (fun(Target_N74882) -> (erlang:get({Target_N74882, '$class'})):updateRTSLayerInfoInit(Target_N74882, 'NullInitUpdatePaintable':getInstance()) end)((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This))
        end
        end.

paint(This, Graphics) ->
        'RTSPlayerGameInput':paint(This, Graphics),
        case ((erlang:get({This, startPoint}) =/= erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})) andalso (erlang:get({This, endPoint}) =/= erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}))) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N75446) -> (erlang:get({Target_N75446, '$class'})):intValue(Target_N75446) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
            erlang:put({local, ?MODULE, 'N75299', rectX1}, (fun(Target_N75492) -> (erlang:get({Target_N75492, '$class'})):getX(Target_N75492) end)(erlang:get({This, startPoint}))),
            erlang:put({local, ?MODULE, 'N75299', rectY1}, (fun(Target_N75534) -> (erlang:get({Target_N75534, '$class'})):getY(Target_N75534) end)(erlang:get({This, startPoint}))),
            erlang:put({local, ?MODULE, 'N75299', rectX2}, (fun(Target_N75576) -> (erlang:get({Target_N75576, '$class'})):getX(Target_N75576) end)(erlang:get({This, endPoint}))),
            erlang:put({local, ?MODULE, 'N75299', rectY2}, (fun(Target_N75618) -> (erlang:get({Target_N75618, '$class'})):getY(Target_N75618) end)(erlang:get({This, endPoint}))),
            case (erlang:get({local, ?MODULE, 'N75299', rectX1}) > erlang:get({local, ?MODULE, 'N75299', rectX2})) of
                true ->
                erlang:put({local, ?MODULE, 'N75299', rectX2}, erlang:get({local, ?MODULE, 'N75299', rectX1})),
                erlang:put({local, ?MODULE, 'N75299', rectX1}, (fun(Target_N75718) -> (erlang:get({Target_N75718, '$class'})):getX(Target_N75718) end)(erlang:get({This, endPoint})));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N75299', rectY1}) > erlang:get({local, ?MODULE, 'N75299', rectY2})) of
                true ->
                erlang:put({local, ?MODULE, 'N75299', rectY2}, erlang:get({local, ?MODULE, 'N75299', rectY1})),
                erlang:put({local, ?MODULE, 'N75299', rectY1}, (fun(Target_N75811) -> (erlang:get({Target_N75811, '$class'})):getY(Target_N75811) end)(erlang:get({This, endPoint})));
                false -> ok
            end,
            (erlang:get({Graphics, '$class'})):drawRect(Graphics, erlang:get({local, ?MODULE, 'N75299', rectX1}), erlang:get({local, ?MODULE, 'N75299', rectY1}), (erlang:get({local, ?MODULE, 'N75299', rectX2}) - erlang:get({local, ?MODULE, 'N75299', rectX1})), (erlang:get({local, ?MODULE, 'N75299', rectY2}) - erlang:get({local, ?MODULE, 'N75299', rectY1})));
            false -> ok
        end.

onMotionGestureEvent(This, MotionGestureEvent) ->
        (fun(Target_N75985) -> (erlang:get({Target_N75985, '$class'})):add(Target_N75985, MotionGestureEvent) end)((erlang:get({This, '$class'})):getMotionGestureInputList(This)).

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

getSelectedRtsLayer(This) ->
        erlang:get({This, selectedRtsLayer}).

setSelectedRtsLayer(This, SelectedRtsLayer) ->
        erlang:put({This, selectedRtsLayer}, SelectedRtsLayer).

