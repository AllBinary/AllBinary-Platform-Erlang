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
% package org.allbinary.media.graphics.geography.map.drop
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.NullUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap

-module('AnyRandomDropCellPositionGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.map.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseDropCellPositionGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseDropCellPositionGenerator', Function, Arguments).

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, geographicMapInterface}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseDropCellPositionGenerator':'$init'(This),
    init_fields(This).


% throws Exception
update(This, AllBinaryGameLayerManager, GeographicMapInterface) ->
        erlang:put({This, geographicMapInterface}, GeographicMapInterface),
        BasicGeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        RandomFactory = 'MyRandomFactory':getInstance(),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        Total = ((erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer) * (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer)),
        erlang:put({local, ?MODULE, 'N66019', randomColumn}, 0),
        erlang:put({local, ?MODULE, 'N66019', randomRow}, 0),
        erlang:put({local, ?MODULE, 'N66019', geographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N66019', index}, Total),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66019', index}, erlang:get({local, ?MODULE, 'N66019', index}) - 1), erlang:get({local, ?MODULE, 'N66019', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66019', randomColumn}, (erlang:get({RandomFactory, '$class'})):getAbsoluteNextInt(RandomFactory, (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer))),
            erlang:put({local, ?MODULE, 'N66019', randomRow}, (erlang:get({RandomFactory, '$class'})):getAbsoluteNextInt(RandomFactory, (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer))),
            erlang:put({local, ?MODULE, 'N66019', geographicMapCellPosition}, (erlang:get({BasicGeographicMapCellPositionFactory, '$class'})):getAt(BasicGeographicMapCellPositionFactory, erlang:get({local, ?MODULE, 'N66019', randomColumn}), erlang:get({local, ?MODULE, 'N66019', randomRow}))),
            case (erlang:get({This, '$class'})):isDropAllowedAt(This, erlang:get({local, ?MODULE, 'N66019', geographicMapCellPosition})) of
                true ->
                (fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):add(Target_N66542, erlang:get({local, ?MODULE, 'N66019', geographicMapCellPosition})) end)(erlang:get({This, list}));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        ok.

