% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot  
% Generated Code Do Not Modify
% package org.allbinary.game.input.form
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.capital.Capital
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.game.layer.waypoint.WorkWaypoint
% import org.allbinary.media.audio.BuildingSound
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.Layer
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

-module('UnitRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSFormInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DECAL_ID'}, (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):getAt(Target_N66532, 23) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, noMoneyGameNotificationEvent, undefined),
    allbinary_java:init_field(This, newUnitGameNotificationEvent, undefined),
    ok.


new(GroupInterface) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface),
    This.

'$init'(This, GroupInterface) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined) ->
        'RTSFormInput':'$init'(This, GroupInterface),
        init_fields(This),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, noMoneyGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NO_MONEY'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, newUnitGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NEW_UNIT'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        (fun(Target_N67023) -> (erlang:get({Target_N67023, '$class'})):put(Target_N67023, erlang:get(allbinary_java:static_key('WorkWaypoint', 'ID')), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 50)) end)((erlang:get({This, '$class'})):getHashtable(This)).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'RTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):setBasicColorP(Target_N67285, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})),
        (fun(Target_N67327) -> (erlang:get({Target_N67327, '$class'})):setBasicColorP(Target_N67327, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, newUnitGameNotificationEvent})).

% throws Exception
processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, ItemIndex) when is_integer(ItemIndex) ->
        'RTSFormInput':process(This, LayerManager),
        AssociatedRtsLayer2 = AssociatedRtsLayer,
        GeographicMapCellPositionArea = erlang:get({AssociatedRtsLayer2, geographicMapCellPositionAreaBase}),
        GeographicMapCellPosition = (erlang:get({GeographicMapCellPositionArea, '$class'})):getNextSurroundingGeographicMapCellPosition(GeographicMapCellPositionArea),
        (fun(Target_N67623) -> (erlang:get({Target_N67623, '$class'})):put(Target_N67623, erlang:get(allbinary_java:static_key('Layer', 'ID')), AssociatedRtsLayer) end)((erlang:get({This, '$class'})):getHashtable(This)),
        (fun(Target_N67673) -> (erlang:get({Target_N67673, '$class'})):put(Target_N67673, erlang:get(allbinary_java:static_key('UnitRTSFormInput', 'DECAL_ID')), (erlang:get({(RtsPlayerLayerInterface), '$class'})):getDecalBasicColor((RtsPlayerLayerInterface))) end)((erlang:get({This, '$class'})):getHashtable(This)),
        case (array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})) =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, (erlang:get({This, '$class'})):getInstance(This, LayerManager, Item, GeographicMapCellPosition), erlang:get({This, newUnconstructedRTSLayerInterfaceArray})));
            false ->
            SelectedCellPoint = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
            PositionedLayer = array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
            (erlang:get({PositionedLayer, '$class'})):setPosition(PositionedLayer, (erlang:get({SelectedCellPoint, '$class'})):getX(SelectedCellPoint), (erlang:get({SelectedCellPoint, '$class'})):getY(SelectedCellPoint), (erlang:get({PositionedLayer, '$class'})):getZP(PositionedLayer)),
            GeographicMapCompositeInterface = erlang:get({PositionedLayer, allBinaryGameLayerManagerP}),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            (fun(Target_N68106) -> (erlang:get({Target_N68106, '$class'})):update(Target_N68106, GeographicMapInterface) end)(erlang:get({PositionedLayer, geographicMapCellPositionAreaBase}))
        end,
        CellPoint = (erlang:get({GeographicMapCellPosition, '$class'})):getMidPoint(GeographicMapCellPosition),
        RtsLayer = array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
        (erlang:get({RtsLayer, '$class'})):setPosition(RtsLayer, ((erlang:get({CellPoint, '$class'})):getX(CellPoint) - (erlang:get({RtsLayer, '$class'})):getHalfWidth(RtsLayer)), ((erlang:get({CellPoint, '$class'})):getY(CellPoint) - (erlang:get({RtsLayer, '$class'})):getHalfHeight(RtsLayer)), (erlang:get({RtsLayer, '$class'})):getZP(RtsLayer)),
        (erlang:get({This, '$class'})):attemptBuild(This, AssociatedRtsLayer2, RtsPlayerLayerInterface, LayerManager, RtsLayer, ItemIndex);
processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
attemptBuild(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, LayerInterface, ItemIndex) when is_integer(ItemIndex) ->
        Cost = (erlang:get({LayerInterface, '$class'})):getCost(LayerInterface),
        Capital = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCapital(RtsPlayerLayerInterface),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying to Build: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " for: $"),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Cost),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({Capital, '$class'})):getTotalMoney(Capital))),
        (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):putF(Target_N69033, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "attemptBuild") end)(erlang:get({This, logUtil})),
        case (Cost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
            true ->
            (erlang:get({LayerInterface, '$class'})):construct(LayerInterface, RtsPlayerLayerInterface),
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, 'CollidableDestroyableDamageableLayer':getNullInstance(), erlang:get({This, newUnconstructedRTSLayerInterfaceArray}))),
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'BuildingSound':getInstance()),
            (erlang:get({Capital, '$class'})):removeMoney(Capital, Cost),
            (fun(Target_N69392) -> (erlang:get({Target_N69392, '$class'})):set(Target_N69392, LayerInterface, AssociatedRtsLayer) end)('AssignWaypointsUtil':getInstance()),
            (erlang:get({LayerManager, '$class'})):appendAt(LayerManager, LayerInterface, erlang:get(allbinary_java:static_key('PlayersSingletonFactory', total))),
            AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
            AdvancedPlayerOwnedRTSLayers = (erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):getAdvancedPlayerOwnedRTSLayers(AdvancedRTSPlayerLayerInterface),
            (erlang:get({AdvancedPlayerOwnedRTSLayers, '$class'})):addUnit(AdvancedPlayerOwnedRTSLayers, LayerInterface),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N69682) -> (erlang:get({Target_N69682, '$class'})):fireEvent(Target_N69682, erlang:get({This, newUnitGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end;
            false ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N69191) -> (erlang:get({Target_N69191, '$class'})):fireEvent(Target_N69191, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end
        end;
attemptBuild(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':attemptBuild(This, Argument1, Argument2, Argument3, Argument4, Argument5).

