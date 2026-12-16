-module('RaceTrackGeographicMapCellPositionFactoryInitVisitor').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapCellPositionFactoryInitVisitorInterface
-allbinary_implements(['GeographicMapCellPositionFactoryInitVisitorInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, 'startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', 0),
    allbinary_java:init_field(This, 'finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', 0),
    allbinary_java:init_field(This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', undefined),
    allbinary_java:init_field(This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', undefined),
    allbinary_java:init_field(This, 'pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', undefined),
    allbinary_java:init_field(This, 'mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor', undefined),
    ok.

        
new(PathFindingInfoFactory, GeographicMapInterface, PathFindingInfo, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PathFindingInfoFactory, GeographicMapInterface, PathFindingInfo, MapArray),
    This.

'$init'(This, PathFindingInfoFactory, GeographicMapInterface, PathFindingInfo, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
    init_fields(This),
                erlang:put({This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, PathFindingInfoFactory),
                erlang:put({This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, GeographicMapInterface),
                erlang:put({This, 'pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, PathFindingInfo),
                erlang:put({This, 'mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, MapArray),
                RaceTrackGeographicMapCellTypeFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellTypeFactory(GeographicMapInterface),
                erlang:put({This, 'startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getStartType(RaceTrackGeographicMapCellTypeFactory)),
                erlang:put({This, 'finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}, (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getEndType(RaceTrackGeographicMapCellTypeFactory)).
        
% throws Exception
visit(This, TiledLayer, CellPosition) ->
                Row = (erlang:get({CellPosition, '$class'})):getRow(CellPosition),
                Column = (erlang:get({CellPosition, '$class'})):getColumn(CellPosition),
                try
                    CellTypeId = array:get(Column, array:get(Row, erlang:get({This, 'mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}))),
                    GeographicCellType = (fun(Target_N66819) -> (erlang:get({Target_N66819, '$class'})):getCellTypeFromMapCellTypeInt(Target_N66819, CellTypeId) end)(erlang:get({This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})),
                    case (GeographicCellType =:= erlang:get({This, 'startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})) of
                        true ->
                        (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):addStartPathFindingNode(Target_N66896, erlang:get({This, 'pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}), CellPosition) end)(erlang:get({This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}));
                        false -> ok
                    end,
                    case (GeographicCellType =:= erlang:get({This, 'finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})) of
                        true ->
                        case (GeographicCellType =:= erlang:get({This, 'startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})) of
                            true ->
                            (fun(Target_N67060) -> (erlang:get({Target_N67060, '$class'})):addEndPathFindingNode(Target_N67060, erlang:get({This, 'pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}), (fun(Target_N67091) -> (erlang:get({Target_N67091, '$class'})):getInstance(Target_N67091, erlang:get({This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}), (erlang:get({CellPosition, '$class'})):getColumn(CellPosition), (erlang:get({CellPosition, '$class'})):getRow(CellPosition), (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer), (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer), (erlang:get({TiledLayer, '$class'})):getCellWidth(TiledLayer), (erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer)) end)((fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):getGeographicMapCellPositionFactoryInterface(Target_N67098) end)(erlang:get({This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})))) end)(erlang:get({This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}));
                            false ->
                            (fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):addEndPathFindingNode(Target_N67008, erlang:get({This, 'pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}), CellPosition) end)(erlang:get({This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}))
                        end;
                        false -> ok
                    end,
                    RaceTrackGeographicMapCellTypeFactory = (fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):getGeographicMapCellTypeFactory(Target_N67255) end)(erlang:get({This, 'geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})),
                    GeographicMapCellTypeFactory = 'GeographicMapCellTypeFactory':getInstance(),
                    case (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):isPath(RaceTrackGeographicMapCellTypeFactory, (erlang:get({GeographicMapCellTypeFactory, '$class'})):get(GeographicMapCellTypeFactory, GeographicCellType)) of
                        true ->
                        (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):track(Target_N67400, CellPosition) end)('RaceTrackRoadsGeographicMapCellHistoryFactory':getInstance());
                        false ->
                        ok
                    end
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    CommonSeps = 'CommonSeps':getInstance(),
                    (fun(Target_N67508) -> (erlang:get({Target_N67508, '$class'})):put(Target_N67508, (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):toString(Target_N67536) end)((fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):append(Target_N67543, erlang:get({CommonSeps, 'BRACKET_CLOSE'})) end)((fun(Target_N67550) -> (erlang:get({Target_N67550, '$class'})):appendint(Target_N67550, array:size(array:get(0, erlang:get({This, 'mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'})))) end)((fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):append(Target_N67557, erlang:get({CommonSeps, 'BRACKET_OPEN'})) end)((fun(Target_N67564) -> (erlang:get({Target_N67564, '$class'})):append(Target_N67564, erlang:get({CommonSeps, 'BRACKET_CLOSE'})) end)((fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):appendint(Target_N67571, array:size(erlang:get({This, 'mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}))) end)((fun(Target_N67578) -> (erlang:get({Target_N67578, '$class'})):append(Target_N67578, "] in [") end)((fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):appendint(Target_N67585, Column) end)((fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):append(Target_N67592, erlang:get({CommonSeps, 'BRACKET_OPEN'})) end)((fun(Target_N67599) -> (erlang:get({Target_N67599, '$class'})):append(Target_N67599, erlang:get({CommonSeps, 'BRACKET_CLOSE'})) end)((fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):appendint(Target_N67606, Row) end)((fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):append(Target_N67613, erlang:get({CommonSeps, 'BRACKET_OPEN'})) end)('StringMaker':new())))))))))))), This, "visit", E) end)(erlang:get({erlang:get({This, 'pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor'}), logUtil})),
                    erlang:error(E)
                end.
