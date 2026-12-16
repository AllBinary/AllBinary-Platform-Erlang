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
% package org.allbinary.media.graphics.geography.map.racetrack.drop
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.drop.DropLayerFactory
% import org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool
% import org.allbinary.game.layer.pickup.RaceTrackPickupLayer
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

-module('RaceTrackRandomDropCellPositionGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RaceTrackDropCellPositionGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RaceTrackDropCellPositionGenerator', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'RaceTrackRandomDropCellPositionGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'myRandomFactory_pRaceTrackRandomDropCellPositionGenerator'}, 'MyRandomFactory':getInstance()),
    erlang:put({This, 'cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator'}, 3),
    erlang:put({This, 'totalCells_pRaceTrackRandomDropCellPositionGenerator'}, (erlang:get({This, 'cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator'}) * erlang:get({This, 'cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator'}))),
    erlang:put({This, 'rowArray_pRaceTrackRandomDropCellPositionGenerator'}, array:from_list([0, 1, 2, 0, 1, 2, 0, 1, 2])),
    erlang:put({This, 'columnArray_pRaceTrackRandomDropCellPositionGenerator'}, array:from_list([0, 0, 0, 1, 1, 1, 2, 2, 2])),
    allbinary_java:init_field(This, 'cellWidth_pRaceTrackRandomDropCellPositionGenerator', 0),
    allbinary_java:init_field(This, 'cellHeight_pRaceTrackRandomDropCellPositionGenerator', 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RaceTrackRandomDropCellPositionGenerator', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RaceTrackDropCellPositionGenerator':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
update(This, AllBinaryGameLayerManager, GeographicMapInterface) ->
        'RaceTrackDropCellPositionGenerator':update(This, AllBinaryGameLayerManager, GeographicMapInterface),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        erlang:put({This, 'cellWidth_pRaceTrackRandomDropCellPositionGenerator'}, allbinary_java:divide((erlang:get({TiledLayer, '$class'})):getCellWidth(TiledLayer), erlang:get({This, 'cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator'}))),
        erlang:put({This, 'cellHeight_pRaceTrackRandomDropCellPositionGenerator'}, allbinary_java:divide((erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer), erlang:get({This, 'cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator'}))).

% throws Exception
drop(This, AllBinaryLayerManager, Index) when is_integer(Index) ->
        GeographicMapCellPosition = (fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):get(Target_N66736, Index) end)(erlang:get({This, list})),
        Point = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
        RandomCell = (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):getAbsoluteNextInt(Target_N66849, erlang:get({This, 'totalCells_pRaceTrackRandomDropCellPositionGenerator'})) end)(erlang:get({This, 'myRandomFactory_pRaceTrackRandomDropCellPositionGenerator'})),
        Row = array:get(RandomCell, erlang:get({This, 'rowArray_pRaceTrackRandomDropCellPositionGenerator'})),
        Column = array:get(RandomCell, erlang:get({This, 'columnArray_pRaceTrackRandomDropCellPositionGenerator'})),
        X = ((erlang:get({Point, '$class'})):getX(Point) + ((Row * erlang:get({This, 'cellWidth_pRaceTrackRandomDropCellPositionGenerator'})))),
        Y = ((erlang:get({Point, '$class'})):getY(Point) + ((Column * erlang:get({This, 'cellHeight_pRaceTrackRandomDropCellPositionGenerator'})))),
        PickedUpLayerInterfaceFactory = (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):getRandomInstance(Target_N67141) end)('DropLayerFactory':getInstance()),
        TiledLayer = (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):getAllBinaryTiledLayer(Target_N67192) end)(erlang:get({This, raceTrackGeographicMap})),
        PickupLayer = (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):getInstanceXYZ(Target_N67241, PickedUpLayerInterfaceFactory, X, Y, ((erlang:get({TiledLayer, '$class'})):getZP(TiledLayer) + 3)) end)('PickupLayerCircularStaticPool':getInstance()),
        (erlang:get({PickupLayer, '$class'})):setTiledLayer(PickupLayer, TiledLayer),
        (erlang:get({AllBinaryLayerManager, '$class'})):append(AllBinaryLayerManager, PickupLayer);
drop(This, Argument1, Argument2) ->
    'RaceTrackDropCellPositionGenerator':drop(This, Argument1, Argument2).

