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
% package org.allbinary.game.layer.geographic.map
% import org.allbinary.util.BasicArrayList
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.CellPositionsUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

-module('LayerCoveringCellPositionsUtil').
-allbinary_package('org.allbinary.game.layer.geographic.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerCoveringCellPositionsUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'cellPositionsUtil_pLayerCoveringCellPositionsUtil'}, 'CellPositionsUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('LayerCoveringCellPositionsUtil', instance)).

% throws Exception
getAllXY(This, GeographicMapInterface, LayerInterface, X, Y, ReusableList) when is_integer(X), is_integer(Y) ->
        TopLeftGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, X, Y),
        (erlang:get({This, '$class'})):getAll(This, GeographicMapInterface, TopLeftGeographicMapCellPosition, LayerInterface, ReusableList).

% throws Exception
getAll(This, GeographicMapInterface, TopLeftGeographicMapCellPosition, LayerInterface, ReusableList) ->
        (erlang:get({ReusableList, '$class'})):clear(ReusableList),
        erlang:put({local, ?MODULE, 'N66208', columns}, allbinary_java:divide((erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface), (fun(Target_N66267) -> (erlang:get({Target_N66267, '$class'})):getCellWidth(Target_N66267) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)))),
        erlang:put({local, ?MODULE, 'N66208', rows}, allbinary_java:divide((erlang:get({LayerInterface, '$class'})):getHeight(LayerInterface), (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):getCellHeight(Target_N66335) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)))),
        case (erlang:get({local, ?MODULE, 'N66208', columns}) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66208', columns}, 1);
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N66208', rows}) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66208', rows}, 1);
            false -> ok
        end,
        (fun(Target_N66463) -> (erlang:get({Target_N66463, '$class'})):getAll(Target_N66463, GeographicMapInterface, TopLeftGeographicMapCellPosition, erlang:get({local, ?MODULE, 'N66208', columns}), erlang:get({local, ?MODULE, 'N66208', rows}), ReusableList) end)(erlang:get({This, 'cellPositionsUtil_pLayerCoveringCellPositionsUtil'})).

