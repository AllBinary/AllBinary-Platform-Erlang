% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.behavior.topview
% import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.terrain.BasicTerrainInfo
% import org.allbinary.game.terrain.TerrainEvent
% import org.allbinary.game.terrain.TerrainEventCircularStaticPool
% import org.allbinary.game.terrain.TerrainEventHandler
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.math.AngleFactory
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('NonPlayerTopViewCharacterBehavior').
-allbinary_package('org.allbinary.game.behavior.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TopViewCharacterBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TopViewCharacterBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, geographicMapBehavior}, 'MultiGeographicMapBehavior':new()),
    erlang:put({This, 'CLIFF'}, 'BasicTerrainInfo':new(erlang:get({'AngleFactory':getInstance(), 'DOWN'}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TopViewCharacterBehavior':'$init'(This),
    init_fields(This).


% throws Exception
terrainEvent(This, Layer, Direction, X, Y, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when is_integer(X), is_integer(Y), (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        MaxColumns = (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):getColumns(Target_N66212) end)((fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):getAllBinaryTiledLayer(Target_N66219) end)(array:get(0, GeographicMapInterfaceArray))),
        case (((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) > 0) andalso ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) < MaxColumns)) of
            true ->
            erlang:put({local, ?MODULE, 'N66186', nextTerrainGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
            GeographicMapCellPositionFactory = (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):getGeographicMapCellPositionFactory(Target_N66384) end)(array:get(0, GeographicMapInterfaceArray)),
            case (Direction =:= erlang:get({'DirectionFactory':getInstance(), 'LEFT'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66186', nextTerrainGeographicMapCellPosition}, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) - 1), (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition)));
                false ->
                case (Direction =:= erlang:get({'DirectionFactory':getInstance(), 'RIGHT'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66186', nextTerrainGeographicMapCellPosition}, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) + 1), (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition)));
                false -> ok
            end
            end,
            (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):getCellTypeAt(Target_N66677, GeographicMapInterfaceArray, GeographicMapCellTypeArray, erlang:get({local, ?MODULE, 'N66186', nextTerrainGeographicMapCellPosition})) end)(erlang:get({This, geographicMapBehavior})),
            HasSolidBlock = (erlang:get({This, '$class'})):hasSolidBlock(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray),
            case (not HasSolidBlock) of
                true ->
                TerrainEvent = (fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):getNext(Target_N66823, erlang:get({This, 'CLIFF'})) end)('TerrainEventCircularStaticPool':getInstance()),
                (fun(Target_N66884) -> (erlang:get({Target_N66884, '$class'})):fireEvent(Target_N66884, TerrainEvent) end)('TerrainEventHandler':getInstance(Layer));
                false -> ok
            end;
            false -> ok
        end;
terrainEvent(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'TopViewCharacterBehavior':terrainEvent(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

terrainMove(This, Layer, GeographicMapInterfaceArray, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        (erlang:get({Layer, '$class'})):moveDXY(Layer, X, Y);
terrainMove(This, Argument1, Argument2, Argument3, Argument4) ->
    'TopViewCharacterBehavior':terrainMove(This, Argument1, Argument2, Argument3, Argument4).

