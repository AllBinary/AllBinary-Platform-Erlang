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
% package org.allbinary.media.graphics.geography.map.racetrack
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory

-module('RaceTrackGeographicMapCellTypeFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellTypeFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellTypeFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'RaceTrackGeographicMapCellTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EMPTY_CELL_TYPE'}, 'GeographicMapCellType':new(0, (-1))),
    erlang:put({This, 'EASY_CELL_TYPE'}, erlang:get({This, 'EMPTY_CELL_TYPE'})),
    allbinary_java:init_field(This, 'BOTTOM_LEFT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'TOP_LEFT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'TOP_RIGHT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'START_LINE_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'DEFAULT_FINISH_LINE_ROAD_CELL_TYPE', undefined),
    erlang:put({This, 'FINISH_LINE_ROAD_CELL_TYPE'}, erlang:get(allbinary_java:static_key('GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RaceTrackGeographicMapCellTypeFactory', instanceC)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GeographicMapCellTypeFactory':'$init'(This),
    init_fields(This),
        RaceTrackGeographicMapCellTypes = 'RaceTrackGeographicMapCellTypes':getInstance(),
        erlang:put({This, 'BOTTOM_LEFT_TURN_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'BOTTOM_LEFT_TURN_ROAD_CELL_TYPE'})),
        erlang:put({This, 'BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE'})),
        erlang:put({This, 'TOP_LEFT_TURN_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'TOP_LEFT_TURN_ROAD_CELL_TYPE'})),
        erlang:put({This, 'TOP_RIGHT_TURN_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'TOP_RIGHT_TURN_ROAD_CELL_TYPE'})),
        erlang:put({This, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE'})),
        erlang:put({This, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE'})),
        erlang:put({This, 'START_LINE_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'START_LINE_ROAD_CELL_TYPE'})),
        erlang:put({This, 'DEFAULT_FINISH_LINE_ROAD_CELL_TYPE'}, erlang:get({RaceTrackGeographicMapCellTypes, 'DEFAULT_FINISH_LINE_ROAD_CELL_TYPE'})).

getStartType(This) ->
        (fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):getType(Target_N66581) end)(erlang:get({This, 'START_LINE_ROAD_CELL_TYPE'})).

getEndType(This) ->
        (fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):getType(Target_N66641) end)(erlang:get({This, 'FINISH_LINE_ROAD_CELL_TYPE'})).

getEmptyType(This) ->
        (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):getType(Target_N66701) end)(erlang:get({This, 'EMPTY_CELL_TYPE'})).

isPath(This, CellType) ->
        try
        case ((CellType =/= erlang:get({This, 'EMPTY_CELL_TYPE'})) andalso (CellType =/= erlang:get({This, 'EASY_CELL_TYPE'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

