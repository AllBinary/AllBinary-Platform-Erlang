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
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.form.RTSFormInput
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerInfoPaintable
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.form.NullRTSFormInputFactory
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.NullRTSLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.string.CommonLabels

-module('RTSPlayerGameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, removeInputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    allbinary_java:init_field(This, inputList, undefined),
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):isFeature(Target_N66829, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66880) -> (erlang:get({Target_N66880, '$class'})):isFeature(Target_N66880, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
    allbinary_java:init_field(This, gameCanvas, undefined),
    erlang:put({This, motionGestureInputList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, scrollPlayerGameInput, undefined),
    allbinary_java:init_field(This, selectedRTSLayerPlayerGameInput, undefined),
    allbinary_java:init_field(This, towerInfoPaintable, undefined),
    allbinary_java:init_field(This, rtsPlayerLayerInterface, undefined),
    allbinary_java:init_field(This, layerPositionFinderInterface, undefined),
    erlang:put({This, selectedRtsFormInput}, 'NullRTSFormInputFactory':getInstance()),
    ok.


new(GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface),
    This.

'$init'(This, GameCanvas, InputList, PlayerInputId, TowerInfoPaintable, RtsPlayerLayerInterface, LayerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface) when is_integer(PlayerInputId) ->
        'PlayerGameInput':'$init'(This, InputList, 'BasicArrayListD':new(), PlayerInputId),
        init_fields(This),
        (erlang:get({This, '$class'})):initInputProcessors(This),
        erlang:put({This, gameCanvas}, GameCanvas),
        erlang:put({This, inputList}, InputList),
        erlang:put({This, towerInfoPaintable}, TowerInfoPaintable),
        erlang:put({This, rtsPlayerLayerInterface}, RtsPlayerLayerInterface),
        erlang:put({This, selectedRTSLayerPlayerGameInput}, 'SelectedRTSLayersPlayerGameInput':new((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This), (erlang:get({This, '$class'})):getRtsPlayerLayerInterface(This), erlang:get({This, inputList}), PlayerInputId, SelectRTSLayerVisitorFactoryInterface)),
        case (erlang:get({This, rtsPlayerLayerInterface}) =/= erlang:get(allbinary_java:static_key('NullRTSLayer', 'NULL_RTS_LAYER'))) of
            true ->
            (erlang:get({This, '$class'})):setSelectedRtsFormInput(This, (fun(Target_N67549) -> (erlang:get({Target_N67549, '$class'})):getRTSFormInput(Target_N67549) end)(erlang:get({This, rtsPlayerLayerInterface})));
            false -> ok
        end,
        GeographicMapCompositeInterface = (fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):getLayerManager(Target_N67595) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        erlang:put({This, scrollPlayerGameInput}, 'ScrollMapPlayerGameInput':new(GeographicMapInterface, erlang:get({This, inputList}), PlayerInputId)),
        erlang:put({This, layerPositionFinderInterface}, LayerPositionFinderInterface).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        (fun(Target_N67987) -> (erlang:get({Target_N67987, '$class'})):setAllBinaryGameLayerManager(Target_N67987, AllBinaryGameLayerManager) end)(erlang:get({This, selectedRTSLayerPlayerGameInput})),
        case (erlang:get({This, selectedRtsFormInput}) =/= 'NullRTSFormInputFactory':getInstance()) of
            true ->
            (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):setAllBinaryGameLayerManager(Target_N68061, AllBinaryGameLayerManager) end)(erlang:get({This, selectedRtsFormInput}));
            false -> ok
        end.

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):putF(Target_N68169, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onDisplayChangeEvent") end)(erlang:get({This, logUtil})),
            (fun(Target_N68221) -> (erlang:get({Target_N68221, '$class'})):update(Target_N68221) end)((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68256) -> (erlang:get({Target_N68256, '$class'})):put(Target_N68256, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onDisplayChangeEvent", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
left(This) ->
        (fun(Target_N68383) -> (erlang:get({Target_N68383, '$class'})):processInputKey(Target_N68383, erlang:get(allbinary_java:static_key('Canvas', 'LEFT'))) end)((fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):getCurrentScrollSelectionForm(Target_N68390) end)(erlang:get({This, rtsPlayerLayerInterface}))).

% throws Exception
right(This) ->
        (fun(Target_N68469) -> (erlang:get({Target_N68469, '$class'})):processInputKey(Target_N68469, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT'))) end)((fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):getCurrentScrollSelectionForm(Target_N68476) end)(erlang:get({This, rtsPlayerLayerInterface}))).

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), 'RTSPlayerLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), 'RTSPlayerRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), 'RTSPlayerFireGameInputProcessor':new(This), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM3')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM3')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})),
        'GameInputProcessorUtil':init(erlang:get({This, removeInputProcessorArray})).

% throws Exception
processInput(This, LayerManager) ->
        try
            (erlang:get({This, '$class'})):processMotionInput(This, LayerManager),
            Size = (fun(Target_N69432) -> (erlang:get({Target_N69432, '$class'})):size(Target_N69432) end)(erlang:get({This, inputList})),
            erlang:put({local, ?MODULE, 'N69379', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):get(Target_N69512, Index) end)(erlang:get({This, inputList})),
                erlang:put({local, ?MODULE, 'N69379', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):processInputKey(Target_N69603, erlang:get({local, ?MODULE, 'N69379', key})) end)((erlang:get({This, '$class'})):getScrollPlayerGameInput(This)),
                (fun(Target_N69637) -> (erlang:get({Target_N69637, '$class'})):processInputKey(Target_N69637, erlang:get({local, ?MODULE, 'N69379', key})) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
                (fun(Target_N69671) -> (erlang:get({Target_N69671, '$class'})):processEvent(Target_N69671, LayerManager, GameKeyEvent) end)(array:get(erlang:get({local, ?MODULE, 'N69379', key}), erlang:get({This, inputProcessorArray}))),
                (fun(Target_N69729) -> (erlang:get({Target_N69729, '$class'})):processEvent(Target_N69729, LayerManager, GameKeyEvent) end)(array:get(erlang:get({local, ?MODULE, 'N69379', key}), erlang:get({This, removeInputProcessorArray})))
            end, lists:seq(0, Size - 1)),
            case (erlang:get({This, '$class'})):isIsSingleKeyProcessing(This) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69920) -> (erlang:get({Target_N69920, '$class'})):put(Target_N69920, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processMotionInput(This, LayerManager) ->
        ok.

% throws Exception
select(This, MotionGestureEvent) ->
        Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
        GeographicMapCompositeInterface = (fun(Target_N70200) -> (erlang:get({Target_N70200, '$class'})):getLayerManager(Target_N70200) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        X = ((erlang:get({Point, '$class'})):getX(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)),
        Y = ((erlang:get({Point, '$class'})):getY(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)),
        erlang:put({local, ?MODULE, 'N70121', geographicMapCellPosition}, (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, X, Y)),
        case (erlang:get({local, ?MODULE, 'N70121', geographicMapCellPosition}) =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            (fun(Target_N70825) -> (erlang:get({Target_N70825, '$class'})):add(Target_N70825, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
            erlang:put({local, ?MODULE, 'N70121', layer}, (fun(Target_N70880) -> (erlang:get({Target_N70880, '$class'})):getLayerInterface(Target_N70880, erlang:get({local, ?MODULE, 'N70121', geographicMapCellPosition})) end)(erlang:get({This, layerPositionFinderInterface}))),
            case (erlang:get({local, ?MODULE, 'N70121', layer}) =:= erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))) of
                true ->
                erlang:put({local, ?MODULE, 'N70121', layer}, 'CollidableDestroyableDamageableLayer':getNullInstance());
                false ->
                erlang:put({local, ?MODULE, 'N70121', geographicMapCellPosition}, (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, (fun(Target_N70995) -> (erlang:get({Target_N70995, '$class'})):getXP(Target_N70995) end)(erlang:get({local, ?MODULE, 'N70121', layer})), (fun(Target_N71011) -> (erlang:get({Target_N71011, '$class'})):getYP(Target_N71011) end)(erlang:get({local, ?MODULE, 'N70121', layer}))))
            end,
            FoundRTSLayer = erlang:get({local, ?MODULE, 'N70121', layer}),
            (erlang:get({This, '$class'})):setSelectedRTSLayer(This, FoundRTSLayer, erlang:get({local, ?MODULE, 'N70121', geographicMapCellPosition}));
            false ->
            CommonLabels = 'CommonLabels':getInstance(),
            (fun(Target_N70642) -> (erlang:get({Target_N70642, '$class'})):putF(Target_N70642, (fun(Target_N70662) -> (erlang:get({Target_N70662, '$class'})):toString(Target_N70662) end)((fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):appendint(Target_N70669, trunc((erlang:get({AllBinaryTiledLayer, '$class'})):getHeight(AllBinaryTiledLayer))) end)((fun(Target_N70676) -> (erlang:get({Target_N70676, '$class'})):append(Target_N70676, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N70683) -> (erlang:get({Target_N70683, '$class'})):appendint(Target_N70683, trunc((erlang:get({AllBinaryTiledLayer, '$class'})):getWidth(AllBinaryTiledLayer))) end)((fun(Target_N70690) -> (erlang:get({Target_N70690, '$class'})):append(Target_N70690, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N70697) -> (erlang:get({Target_N70697, '$class'})):append(Target_N70697, "Off Of Map -") end)('StringMaker':new())))))), This, "select") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
setSelectedRTSLayer(This, RtsLayer, GeographicMapCellPosition) ->
        (fun(Target_N71235) -> (erlang:get({Target_N71235, '$class'})):setSelectedRTSLayer(Target_N71235, RtsLayer) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)).

paint(This, Graphics) ->
        GeographicMapCellPosition = (fun(Target_N71361) -> (erlang:get({Target_N71361, '$class'})):getSelectedGeographicCellPosition(Target_N71361) end)((erlang:get({This, '$class'})):getSelectedRtsFormInput(This)),
        GeographicMapCompositeInterface = (fun(Target_N71417) -> (erlang:get({Target_N71417, '$class'})):getLayerManager(Target_N71417) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N71589) -> (erlang:get({Target_N71589, '$class'})):intValue(Target_N71589) end)(erlang:get({'BasicColorFactory':getInstance(), 'GREEN'}))),
        List = (fun(Target_N71635) -> (erlang:get({Target_N71635, '$class'})):getPaintSelectedRTSLayersList(Target_N71635) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
        erlang:put({local, ?MODULE, 'N71335', width}, 0),
        erlang:put({local, ?MODULE, 'N71335', height}, 0),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            lists:foreach(fun(Index) ->
                RtsLayer = (erlang:get({List, '$class'})):get(List, Index),
                erlang:put({local, ?MODULE, 'N71335', width}, (erlang:get({RtsLayer, '$class'})):getWidth(RtsLayer)),
                erlang:put({local, ?MODULE, 'N71335', height}, (erlang:get({RtsLayer, '$class'})):getHeight(RtsLayer)),
                (erlang:get({Graphics, '$class'})):drawRect(Graphics, ((erlang:get({RtsLayer, '$class'})):getXP(RtsLayer) - (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), ((erlang:get({RtsLayer, '$class'})):getYP(RtsLayer) - (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)), erlang:get({local, ?MODULE, 'N71335', width}), erlang:get({local, ?MODULE, 'N71335', height}))
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1));
            false ->
            case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            Point = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
            erlang:put({local, ?MODULE, 'N71335', width}, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer)),
            erlang:put({local, ?MODULE, 'N71335', height}, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer)),
            (erlang:get({Graphics, '$class'})):drawRect(Graphics, ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)), erlang:get({local, ?MODULE, 'N71335', width}), erlang:get({local, ?MODULE, 'N71335', height}));
            false -> ok
        end
        end.

updatePaintable(This) ->
        ok.

getSelectedBuildingPlayerGameInput(This) ->
        erlang:get({This, selectedRTSLayerPlayerGameInput}).

getSelectedRtsFormInput(This) ->
        erlang:get({This, selectedRtsFormInput}).

setSelectedRtsFormInput(This, SelectedRtsFormInput) ->
        (fun(Target_N72521) -> (erlang:get({Target_N72521, '$class'})):putF(Target_N72521, (fun(Target_N72541) -> (erlang:get({Target_N72541, '$class'})):toString(Target_N72541) end)((fun(Target_N72548) -> (erlang:get({Target_N72548, '$class'})):append(Target_N72548, (fun(Target_N72584) -> (erlang:get({Target_N72584, '$class'})):toString(Target_N72584, SelectedRtsFormInput) end)('StringUtil':getInstance())) end)((fun(Target_N72555) -> (erlang:get({Target_N72555, '$class'})):append(Target_N72555, "RTSFormInput: ") end)('StringMaker':new()))), This, "setSelectedRtsFormInput") end)(erlang:get({This, logUtil})),
        erlang:put({This, selectedRtsFormInput}, SelectedRtsFormInput).

getRtsPlayerLayerInterface(This) ->
        erlang:get({This, rtsPlayerLayerInterface}).

getRTSLayerInfoPaintable(This) ->
        erlang:get({This, towerInfoPaintable}).

getMotionGestureInputList(This) ->
        erlang:get({This, motionGestureInputList}).

getGameCanvas(This) ->
        erlang:get({This, gameCanvas}).

isIsSingleKeyProcessing(This) ->
        erlang:get({This, isSingleKeyProcessing}).

getScrollPlayerGameInput(This) ->
        erlang:get({This, scrollPlayerGameInput}).

