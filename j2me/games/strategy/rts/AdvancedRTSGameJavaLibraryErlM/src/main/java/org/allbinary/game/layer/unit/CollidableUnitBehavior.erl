% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.unit
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.layer.SteeringVisitor
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.CollidableRTSBehavior
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.TiledLayerUtil
% import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.string.CommonStrings
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.game.layer.unit.CollidableUnitBehavior.SimpleSteeringVisitor

-module('CollidableUnitBehavior').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableRTSBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableRTSBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, layerPartialCellPositionsUtil}, 'LayerPartialCellPositionsUtil':getInstance()),
    erlang:put({This, simpleSteeringVisitor}, 'SimpleSteeringVisitor':new(This)),
    ok.


new(Collidable) when is_boolean(Collidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Collidable),
    This.

'$init'(This, Collidable) when is_boolean(Collidable) ->
        'CollidableRTSBehavior':'$init'(This, Collidable),
        init_fields(This).

% throws Exception
collideNone(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        (erlang:get({This, '$class'})):chase(This, OwnerLayer, CollidableInterfaceCompositeInterface),
        RtsLayer = CollidableInterfaceCompositeInterface,
        case ((erlang:get({RtsLayer, '$class'})):getType(RtsLayer) =:= 'UnitLayer':getStaticType()) of
            true ->
            (erlang:get({This, '$class'})):collideUnit(This, OwnerLayer, RtsLayer);
            false -> ok
        end.

% throws Exception
steer(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        try
        OwnerUnitLayer = OwnerLayer,
        UnitLayer = CollidableInterfaceCompositeInterface,
        AngleInfo2 = (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):getAngleInfoP(Target_N66808) end)((erlang:get({UnitLayer, '$class'})):getRotationAnimationInterface(UnitLayer)),
        AngleInfo = (fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):getAngleInfoP(Target_N66866) end)((erlang:get({OwnerUnitLayer, '$class'})):getRotationAnimationInterface(OwnerUnitLayer)),
        Angle = ((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) - (erlang:get({AngleInfo2, '$class'})):getAngle(AngleInfo2)),
        case ((Angle < 90) orelse (Angle > 270)) of
            true ->
            throw({'$return', true});
            false ->
            case ((Angle >= 90) orelse (Angle =< 270)) of
            true ->
            (fun(Target_N67069) -> (erlang:get({Target_N67069, '$class'})):add(Target_N67069, (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):getInstanceForKey(Target_N67094, OwnerUnitLayer, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) end)('GameKeyEventFactory':getInstance())) end)((erlang:get({OwnerUnitLayer, '$class'})):getGameKeyEventList(OwnerUnitLayer)),
            throw({'$return', false});
            false -> ok
        end
        end,
        erlang:error({'Exception', "Error"})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
chase(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        RtsLayer = CollidableInterfaceCompositeInterface,
        case ((erlang:get({RtsLayer, '$class'})):getType(RtsLayer) =:= 'UnitLayer':getStaticType()) of
            true ->
            case (not (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):contains(Target_N67401, CollidableInterfaceCompositeInterface) end)((fun(Target_N67408) -> (erlang:get({Target_N67408, '$class'})):getList(Target_N67408) end)(erlang:get({This, simpleSteeringVisitor})))) of
                true ->
                (fun(Target_N67448) -> (erlang:get({Target_N67448, '$class'})):add(Target_N67448, CollidableInterfaceCompositeInterface) end)((fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):getList(Target_N67455) end)(erlang:get({This, simpleSteeringVisitor})));
                false -> ok
            end,
            OwnerUnitLayer = OwnerLayer,
            List = (fun(Target_N67562) -> (erlang:get({Target_N67562, '$class'})):getSteeringVisitorList(Target_N67562) end)((erlang:get({OwnerUnitLayer, '$class'})):getUnitWaypointBehavior(OwnerUnitLayer)),
            case (not (erlang:get({List, '$class'})):contains(List, erlang:get({This, simpleSteeringVisitor}))) of
                true ->
                (erlang:get({List, '$class'})):add(List, erlang:get({This, simpleSteeringVisitor}));
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
collideUnit(This, OwnerLayer, UnitLayer) ->
        OwnerUnitLayer = OwnerLayer,
        PartialPositionList = 'UnitLayer':getPartialpositionlist(),
        GeographicMapCompositeInterface = erlang:get({OwnerUnitLayer, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        BasicGeographicMap = GeographicMapInterface,
        DropCellPositionHistory = 'DropCellPositionHistory':getInstance(),
        TiledLayerUtil = 'TiledLayerUtil':getInstance(),
        TiledLayer = (erlang:get({BasicGeographicMap, '$class'})):getAllBinaryTiledLayer(BasicGeographicMap),
        case (((erlang:get({OwnerLayer, '$class'})):getXP(OwnerLayer) < (erlang:get({UnitLayer, '$class'})):getXP(UnitLayer)) andalso ((erlang:get({OwnerLayer, '$class'})):getX2(OwnerLayer) > (erlang:get({UnitLayer, '$class'})):getXP(UnitLayer))) of
            true ->
            erlang:put({local, ?MODULE, 'N67768', diff}, ((erlang:get({OwnerLayer, '$class'})):getWidth(OwnerLayer) + 1)),
            (fun(Target_N68341) -> (erlang:get({Target_N68341, '$class'})):getAllDXY(Target_N68341, BasicGeographicMap, OwnerLayer, (-erlang:get({local, ?MODULE, 'N67768', diff})), 0, PartialPositionList) end)(erlang:get({This, layerPartialCellPositionsUtil})),
            case (not (erlang:get({DropCellPositionHistory, '$class'})):anyCellPositionWithDrop(DropCellPositionHistory, PartialPositionList)) of
                true ->
                erlang:put({local, ?MODULE, 'N67768', x}, ((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) - erlang:get({local, ?MODULE, 'N67768', diff}))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({OwnerLayer, '$class'})):getYP(OwnerLayer)),
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', x}), (erlang:get({OwnerLayer, '$class'})):getWidth(OwnerLayer))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({OwnerLayer, '$class'})):getHeight(OwnerLayer))),
                (erlang:get({OwnerLayer, '$class'})):setPosition(OwnerLayer, erlang:get({local, ?MODULE, 'N67768', x}), erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({OwnerLayer, '$class'})):getZP(OwnerLayer));
                false -> ok
            end,
            (fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):getAllDXY(Target_N68733, BasicGeographicMap, UnitLayer, erlang:get({local, ?MODULE, 'N67768', diff}), 0, PartialPositionList) end)(erlang:get({This, layerPartialCellPositionsUtil})),
            case (not (erlang:get({DropCellPositionHistory, '$class'})):anyCellPositionWithDrop(DropCellPositionHistory, PartialPositionList)) of
                true ->
                erlang:put({local, ?MODULE, 'N67768', x}, ((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + erlang:get({local, ?MODULE, 'N67768', diff}))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({UnitLayer, '$class'})):getYP(UnitLayer)),
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', x}), (erlang:get({UnitLayer, '$class'})):getWidth(UnitLayer))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({UnitLayer, '$class'})):getHeight(UnitLayer))),
                (erlang:get({UnitLayer, '$class'})):setPosition(UnitLayer, erlang:get({local, ?MODULE, 'N67768', x}), erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({UnitLayer, '$class'})):getZP(UnitLayer));
                false -> ok
            end;
            false -> ok
        end,
        case (((erlang:get({OwnerLayer, '$class'})):getYP(OwnerLayer) < (erlang:get({UnitLayer, '$class'})):getYP(UnitLayer)) andalso ((erlang:get({OwnerLayer, '$class'})):getY2(OwnerLayer) > (erlang:get({UnitLayer, '$class'})):getYP(UnitLayer))) of
            true ->
            erlang:put({local, ?MODULE, 'N67768', diff}, ((erlang:get({OwnerLayer, '$class'})):getHeight(OwnerLayer) + 1)),
            (fun(Target_N69258) -> (erlang:get({Target_N69258, '$class'})):getAllDXY(Target_N69258, BasicGeographicMap, OwnerLayer, 0, (-erlang:get({local, ?MODULE, 'N67768', diff})), PartialPositionList) end)(erlang:get({This, layerPartialCellPositionsUtil})),
            case (not (erlang:get({DropCellPositionHistory, '$class'})):anyCellPositionWithDrop(DropCellPositionHistory, PartialPositionList)) of
                true ->
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({OwnerLayer, '$class'})):getXP(OwnerLayer)),
                erlang:put({local, ?MODULE, 'N67768', y}, ((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) - erlang:get({local, ?MODULE, 'N67768', diff}))),
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', x}), (erlang:get({OwnerLayer, '$class'})):getWidth(OwnerLayer))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({OwnerLayer, '$class'})):getHeight(OwnerLayer))),
                (erlang:get({OwnerLayer, '$class'})):setPosition(OwnerLayer, erlang:get({local, ?MODULE, 'N67768', x}), erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({OwnerLayer, '$class'})):getZP(OwnerLayer));
                false -> ok
            end,
            (fun(Target_N69650) -> (erlang:get({Target_N69650, '$class'})):getAllDXY(Target_N69650, BasicGeographicMap, UnitLayer, 0, erlang:get({local, ?MODULE, 'N67768', diff}), PartialPositionList) end)(erlang:get({This, layerPartialCellPositionsUtil})),
            case (not (erlang:get({DropCellPositionHistory, '$class'})):anyCellPositionWithDrop(DropCellPositionHistory, PartialPositionList)) of
                true ->
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({UnitLayer, '$class'})):getXP(UnitLayer)),
                erlang:put({local, ?MODULE, 'N67768', y}, ((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + erlang:get({local, ?MODULE, 'N67768', diff}))),
                erlang:put({local, ?MODULE, 'N67768', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', x}), (erlang:get({UnitLayer, '$class'})):getWidth(UnitLayer))),
                erlang:put({local, ?MODULE, 'N67768', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({UnitLayer, '$class'})):getHeight(UnitLayer))),
                (erlang:get({UnitLayer, '$class'})):setPosition(UnitLayer, erlang:get({local, ?MODULE, 'N67768', x}), erlang:get({local, ?MODULE, 'N67768', y}), (erlang:get({UnitLayer, '$class'})):getZP(UnitLayer));
                false -> ok
            end;
            false -> ok
        end.

