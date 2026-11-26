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
% package org.allbinary.game.input.form
% import org.allbinary.game.input.LayerPositionFinderInterface
% import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory

-module('AdvancedRTSGameLayerPositionFinder').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LayerPositionFinderInterface
-allbinary_implements(['LayerPositionFinderInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'AdvancedRTSGameLayerPositionFinder':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AdvancedRTSGameLayerPositionFinder', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getLayerInterface(This, GeographicMapCellPosition) ->
        erlang:put({local, ?MODULE, 'N65904', layerInterface}, (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):getLayerInterface(Target_N65923, GeographicMapCellPosition) end)('DropCellPositionHistory':getInstance())),
        case (erlang:get({local, ?MODULE, 'N65904', layerInterface}) =:= erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))) of
            true ->
            erlang:put({local, ?MODULE, 'N65904', layerInterface}, (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):getLayerInterface(Target_N66026, GeographicMapCellPosition) end)('WaypointCellPositionHistory':getInstance()));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65904', layerInterface}).

