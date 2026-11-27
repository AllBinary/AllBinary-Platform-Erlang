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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):isFeature(Target_N66830, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66881) -> (erlang:get({Target_N66881, '$class'})):isFeature(Target_N66881, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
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
            (erlang:get({This, '$class'})):setSelectedRtsFormInput(This, (fun(Target_N67550) -> (erlang:get({Target_N67550, '$class'})):getRTSFormInput(Target_N67550) end)(erlang:get({This, rtsPlayerLayerInterface})));
            false -> ok
        end,
        GeographicMapCompositeInterface = (fun(Target_N67596) -> (erlang:get({Target_N67596, '$class'})):getLayerManager(Target_N67596) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        erlang:put({This, scrollPlayerGameInput}, 'ScrollMapPlayerGameInput':new(GeographicMapInterface, erlang:get({This, inputList}), PlayerInputId)),
        erlang:put({This, layerPositionFinderInterface}, LayerPositionFinderInterface).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):setAllBinaryGameLayerManager(Target_N67988, AllBinaryGameLayerManager) end)(erlang:get({This, selectedRTSLayerPlayerGameInput})),
        case (erlang:get({This, selectedRtsFormInput}) =/= 'NullRTSFormInputFactory':getInstance()) of
            true ->
            (fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):setAllBinaryGameLayerManager(Target_N68062, AllBinaryGameLayerManager) end)(erlang:get({This, selectedRtsFormInput}));
            false -> ok
        end.

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (fun(Target_N68170) -> (erlang:get({Target_N68170, '$class'})):putF(Target_N68170, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onDisplayChangeEvent") end)(erlang:get({This, logUtil})),
            (fun(Target_N68222) -> (erlang:get({Target_N68222, '$class'})):update(Target_N68222) end)((erlang:get({This, '$class'})):getRTSLayerInfoPaintable(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68257) -> (erlang:get({Target_N68257, '$class'})):put(Target_N68257, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onDisplayChangeEvent", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
left(This) ->
        (fun(Target_N68384) -> (erlang:get({Target_N68384, '$class'})):processInputKey(Target_N68384, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) end)((fun(Target_N68391) -> (erlang:get({Target_N68391, '$class'})):getCurrentScrollSelectionForm(Target_N68391) end)(erlang:get({This, rtsPlayerLayerInterface}))).

% throws Exception
right(This) ->
        (fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):processInputKey(Target_N68471, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) end)((fun(Target_N68478) -> (erlang:get({Target_N68478, '$class'})):getCurrentScrollSelectionForm(Target_N68478) end)(erlang:get({This, rtsPlayerLayerInterface}))).

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), 'RTSPlayerLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), 'RTSPlayerRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), 'RTSPlayerFireGameInputProcessor':new(This), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM3')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM3')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        erlang:put({This, removeInputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get({This, removeInputProcessorArray})), erlang:get({This, removeInputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})),
        'GameInputProcessorUtil':init(erlang:get({This, removeInputProcessorArray})).

% throws Exception
processInput(This, LayerManager) ->
        try
            (erlang:get({This, '$class'})):processMotionInput(This, LayerManager),
            Size = (fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):size(Target_N69454) end)(erlang:get({This, inputList})),
            erlang:put({local, ?MODULE, 'N69401', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N69534) -> (erlang:get({Target_N69534, '$class'})):get(Target_N69534, Index) end)(erlang:get({This, inputList})),
                erlang:put({local, ?MODULE, 'N69401', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (fun(Target_N69625) -> (erlang:get({Target_N69625, '$class'})):processInputKey(Target_N69625, erlang:get({local, ?MODULE, 'N69401', key})) end)((erlang:get({This, '$class'})):getScrollPlayerGameInput(This)),
                (fun(Target_N69659) -> (erlang:get({Target_N69659, '$class'})):processInputKey(Target_N69659, erlang:get({local, ?MODULE, 'N69401', key})) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
                (fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):processEvent(Target_N69693, LayerManager, GameKeyEvent) end)(array:get(erlang:get({local, ?MODULE, 'N69401', key}), erlang:get({This, inputProcessorArray}))),
                (fun(Target_N69751) -> (erlang:get({Target_N69751, '$class'})):processEvent(Target_N69751, LayerManager, GameKeyEvent) end)(array:get(erlang:get({local, ?MODULE, 'N69401', key}), erlang:get({This, removeInputProcessorArray})))
            end, lists:seq(0, Size - 1)),
            case (erlang:get({This, '$class'})):isIsSingleKeyProcessing(This) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69942) -> (erlang:get({Target_N69942, '$class'})):put(Target_N69942, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processMotionInput(This, LayerManager) ->
        ok.

% throws Exception
select(This, MotionGestureEvent) ->
        Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
        GeographicMapCompositeInterface = (fun(Target_N70222) -> (erlang:get({Target_N70222, '$class'})):getLayerManager(Target_N70222) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        X = ((erlang:get({Point, '$class'})):getX(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)),
        Y = ((erlang:get({Point, '$class'})):getY(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)),
        erlang:put({local, ?MODULE, 'N70143', geographicMapCellPosition}, (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, X, Y)),
        case (erlang:get({local, ?MODULE, 'N70143', geographicMapCellPosition}) =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            (fun(Target_N70847) -> (erlang:get({Target_N70847, '$class'})):add(Target_N70847, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
            erlang:put({local, ?MODULE, 'N70143', layer}, (fun(Target_N70902) -> (erlang:get({Target_N70902, '$class'})):getLayerInterface(Target_N70902, erlang:get({local, ?MODULE, 'N70143', geographicMapCellPosition})) end)(erlang:get({This, layerPositionFinderInterface}))),
            case (erlang:get({local, ?MODULE, 'N70143', layer}) =:= erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))) of
                true ->
                erlang:put({local, ?MODULE, 'N70143', layer}, 'CollidableDestroyableDamageableLayer':getNullInstance());
                false ->
                erlang:put({local, ?MODULE, 'N70143', geographicMapCellPosition}, (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, (fun(Target_N71017) -> (erlang:get({Target_N71017, '$class'})):getXP(Target_N71017) end)(erlang:get({local, ?MODULE, 'N70143', layer})), (fun(Target_N71033) -> (erlang:get({Target_N71033, '$class'})):getYP(Target_N71033) end)(erlang:get({local, ?MODULE, 'N70143', layer}))))
            end,
            FoundRTSLayer = erlang:get({local, ?MODULE, 'N70143', layer}),
            (erlang:get({This, '$class'})):setSelectedRTSLayer(This, FoundRTSLayer, erlang:get({local, ?MODULE, 'N70143', geographicMapCellPosition}));
            false ->
            CommonLabels = 'CommonLabels':getInstance(),
            (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):putF(Target_N70664, (fun(Target_N70684) -> (erlang:get({Target_N70684, '$class'})):toString(Target_N70684) end)((fun(Target_N70691) -> (erlang:get({Target_N70691, '$class'})):appendint(Target_N70691, trunc((erlang:get({AllBinaryTiledLayer, '$class'})):getHeight(AllBinaryTiledLayer))) end)((fun(Target_N70698) -> (erlang:get({Target_N70698, '$class'})):append(Target_N70698, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N70705) -> (erlang:get({Target_N70705, '$class'})):appendint(Target_N70705, trunc((erlang:get({AllBinaryTiledLayer, '$class'})):getWidth(AllBinaryTiledLayer))) end)((fun(Target_N70712) -> (erlang:get({Target_N70712, '$class'})):append(Target_N70712, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N70719) -> (erlang:get({Target_N70719, '$class'})):append(Target_N70719, "Off Of Map -") end)('StringMaker':new())))))), This, "select") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
setSelectedRTSLayer(This, RtsLayer, GeographicMapCellPosition) ->
        (fun(Target_N71257) -> (erlang:get({Target_N71257, '$class'})):setSelectedRTSLayer(Target_N71257, RtsLayer) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)).

paint(This, Graphics) ->
        GeographicMapCellPosition = (fun(Target_N71383) -> (erlang:get({Target_N71383, '$class'})):getSelectedGeographicCellPosition(Target_N71383) end)((erlang:get({This, '$class'})):getSelectedRtsFormInput(This)),
        GeographicMapCompositeInterface = (fun(Target_N71439) -> (erlang:get({Target_N71439, '$class'})):getLayerManager(Target_N71439) end)(erlang:get({This, gameCanvas})),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N71611) -> (erlang:get({Target_N71611, '$class'})):intValue(Target_N71611) end)(erlang:get({'BasicColorFactory':getInstance(), 'GREEN'}))),
        List = (fun(Target_N71657) -> (erlang:get({Target_N71657, '$class'})):getPaintSelectedRTSLayersList(Target_N71657) end)((erlang:get({This, '$class'})):getSelectedBuildingPlayerGameInput(This)),
        erlang:put({local, ?MODULE, 'N71357', width}, 0),
        erlang:put({local, ?MODULE, 'N71357', height}, 0),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            lists:foreach(fun(Index) ->
                RtsLayer = (erlang:get({List, '$class'})):get(List, Index),
                erlang:put({local, ?MODULE, 'N71357', width}, (erlang:get({RtsLayer, '$class'})):getWidth(RtsLayer)),
                erlang:put({local, ?MODULE, 'N71357', height}, (erlang:get({RtsLayer, '$class'})):getHeight(RtsLayer)),
                (erlang:get({Graphics, '$class'})):drawRect(Graphics, ((erlang:get({RtsLayer, '$class'})):getXP(RtsLayer) - (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), ((erlang:get({RtsLayer, '$class'})):getYP(RtsLayer) - (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)), erlang:get({local, ?MODULE, 'N71357', width}), erlang:get({local, ?MODULE, 'N71357', height}))
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1));
            false ->
            case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            Point = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
            erlang:put({local, ?MODULE, 'N71357', width}, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer)),
            erlang:put({local, ?MODULE, 'N71357', height}, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer)),
            (erlang:get({Graphics, '$class'})):drawRect(Graphics, ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)), erlang:get({local, ?MODULE, 'N71357', width}), erlang:get({local, ?MODULE, 'N71357', height}));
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
        (fun(Target_N72543) -> (erlang:get({Target_N72543, '$class'})):putF(Target_N72543, (fun(Target_N72563) -> (erlang:get({Target_N72563, '$class'})):toString(Target_N72563) end)((fun(Target_N72570) -> (erlang:get({Target_N72570, '$class'})):append(Target_N72570, (fun(Target_N72606) -> (erlang:get({Target_N72606, '$class'})):toString(Target_N72606, SelectedRtsFormInput) end)('StringUtil':getInstance())) end)((fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):append(Target_N72577, "RTSFormInput: ") end)('StringMaker':new()))), This, "setSelectedRtsFormInput") end)(erlang:get({This, logUtil})),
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

