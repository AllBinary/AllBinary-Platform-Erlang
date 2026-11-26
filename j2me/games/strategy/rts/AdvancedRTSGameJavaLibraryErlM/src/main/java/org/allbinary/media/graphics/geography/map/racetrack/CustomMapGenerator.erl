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
% package org.allbinary.media.graphics.geography.map.racetrack
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.waypoint.WaypointLayer
% import org.allbinary.graphics.CellPosition
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory

-module('CustomMapGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomMapGeneratorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomMapGeneratorBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, customMapArray, undefined),
    allbinary_java:init_field(This, raceTrackGeographicMap, undefined),
    allbinary_java:init_field(This, geographicMapCellTypeFactory, undefined),
    erlang:put({This, dropCellPositionHistory}, 'DropCellPositionHistory':getInstance()),
    ok.


new(RaceTrackGeographicMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RaceTrackGeographicMap),
    This.

'$init'(This, RaceTrackGeographicMap) ->
    'CustomMapGeneratorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, raceTrackGeographicMap}, RaceTrackGeographicMap),
        erlang:put({This, geographicMapCellTypeFactory}, (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):getGeographicMapCellTypeFactory(Target_N66011) end)(erlang:get({This, raceTrackGeographicMap}))),
        MapArray = (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):getMapArray(Target_N66050) end)((erlang:get({RaceTrackGeographicMap, '$class'})):getRaceTrackData(RaceTrackGeographicMap)),
        Size2 = array:size(array:get(0, MapArray)),
        erlang:put({This, customMapArray}, array:new(array:size(MapArray), {default, array:new(Size2, {default, 0})})),
        case ((array:size(MapArray) =/= array:size(erlang:get({This, customMapArray}))) orelse (array:size(array:get(0, MapArray)) =/= array:size(array:get(0, erlang:get({This, customMapArray}))))) of
            true ->
            erlang:error({'Exception', "Array Incorrect"});
            false -> ok
        end.

% throws Exception
copyMapIntoCustomMap(This) ->
        MapArray = (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):getMapArray(Target_N66419) end)((fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):getRaceTrackData(Target_N66426) end)(erlang:get({This, raceTrackGeographicMap}))),
        StartIndex2 = (array:size(array:get(0, MapArray)) - 1),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                erlang:put({This, customMapArray}, array:set(Index, array:set(Index2, (erlang:get({This, '$class'})):getCustomType(This, Index2, Index, array:get(Index2, array:get(Index, MapArray))), array:get(Index, erlang:get({This, customMapArray}))), erlang:get({This, customMapArray})))
            end, lists:seq(StartIndex2, 0, -1))
        end, lists:seq((array:size(MapArray) - 1), 0, -1)).

% throws Exception
getCustomType(This, Column, Row, CurrentType) when is_integer(Column), is_integer(Row), is_integer(CurrentType) ->
        try
        EmptyType = (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):getEmptyType(Target_N66914) end)(erlang:get({This, geographicMapCellTypeFactory})),
        GeographicMapCellPositionFactory = (fun(Target_N66963) -> (erlang:get({Target_N66963, '$class'})):getGeographicMapCellPositionFactory(Target_N66963) end)(erlang:get({This, raceTrackGeographicMap})),
        CellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, Row),
        case (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):isCellPositionWithDrop(Target_N67074, CellPosition) end)(erlang:get({This, dropCellPositionHistory})) of
            true ->
            Layer = (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):getLayerInterface(Target_N67127, CellPosition) end)(erlang:get({This, dropCellPositionHistory})),
            case (Layer =:= erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))) of
                true ->
                throw({'$return', EmptyType});
                false -> ok
            end,
            RtsLayer = Layer,
            case (not ((erlang:get({RtsLayer, '$class'})):getType(RtsLayer) =:= 'WaypointLayer':getStaticType())) of
                true ->
                throw({'$return', EmptyType});
                false -> ok
            end;
            false -> ok
        end,
        CurrentType
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getCustomType(This, Argument1, Argument2, Argument3) ->
    'CustomMapGeneratorBase':getCustomType(This, Argument1, Argument2, Argument3).

getCustomMapArray(This) ->
        erlang:get({This, customMapArray}).

