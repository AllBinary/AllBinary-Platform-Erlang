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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('GeographicMapCellPathHistoryInfo').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getPreviousGeographicMapCellPosition(This) ->
        erlang:get({This, 'previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}).

setPreviousGeographicMapCellPosition(This, PreviousGeographicMapCellPosition) ->
        erlang:put({This, 'previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, PreviousGeographicMapCellPosition).

getPreviousOnPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}).

setPreviousOnPathGeographicMapCellPosition(This, PreviousOnPathGeographicMapCellPosition) ->
        erlang:put({This, 'previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, PreviousOnPathGeographicMapCellPosition).

getNextUnvisitedOnPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}).

setNextUnvisitedOnPathGeographicMapCellPosition(This, NextUnvisitedOnPathGeographicMapCellPosition) ->
        erlang:put({This, 'nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, NextUnvisitedOnPathGeographicMapCellPosition).

getNextOnPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}).

setNextOnPathGeographicMapCellPosition(This, NextOnPathGeographicMapCellPosition) ->
        erlang:put({This, 'nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, NextOnPathGeographicMapCellPosition).

getNextChosenOnPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}).

setNextChosenOnPathGeographicMapCellPosition(This, NextChosenOnPathGeographicMapCellPosition) ->
        erlang:put({This, 'nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo'}, NextChosenOnPathGeographicMapCellPosition).

