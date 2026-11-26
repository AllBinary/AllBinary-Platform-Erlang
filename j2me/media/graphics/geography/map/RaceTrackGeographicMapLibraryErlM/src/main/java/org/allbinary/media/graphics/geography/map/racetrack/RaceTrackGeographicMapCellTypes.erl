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

-module('RaceTrackGeographicMapCellTypes').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RaceTrackGeographicMapCellTypes':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'BOTTOM_LEFT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'TOP_LEFT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'TOP_RIGHT_TURN_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'START_LINE_ROAD_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'DEFAULT_FINISH_LINE_ROAD_CELL_TYPE', undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RaceTrackGeographicMapCellTypes', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, 'BOTTOM_LEFT_TURN_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Bottom Left Turn", 1, 1, 0)),
        erlang:put({This, 'BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Bottom Right Turn", 2, 1, 0)),
        erlang:put({This, 'TOP_LEFT_TURN_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Top Left Turn", 3, 1, 0)),
        erlang:put({This, 'TOP_RIGHT_TURN_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Top Right Turne", 4, 1, 0)),
        erlang:put({This, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Horizontal Straight", 5, 1, 0)),
        erlang:put({This, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Vertical Straight", 6, 1, 0)),
        erlang:put({This, 'START_LINE_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Start Line", 7, 1, 0)),
        erlang:put({This, 'DEFAULT_FINISH_LINE_ROAD_CELL_TYPE'}, 'RaceTrackGeographicMapCellType':new("Finish Line", 8, 1, 0)).

