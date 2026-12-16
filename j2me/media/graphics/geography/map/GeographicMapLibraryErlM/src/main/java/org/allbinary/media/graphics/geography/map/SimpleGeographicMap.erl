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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.string.CommonStrings

-module('SimpleGeographicMap').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, 'id_pSimpleGeographicMap', undefined),
    allbinary_java:init_field(This, 'name_pSimpleGeographicMap', undefined),
    allbinary_java:init_field(This, cellTypeIdToGeographicMapCellType, undefined),
    allbinary_java:init_field(This, 'tiledLayer_pSimpleGeographicMap', undefined),
    erlang:put({This, 'foregroundBasicColor_pSimpleGeographicMap'}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    erlang:put({This, 'backgroundBasicColor_pSimpleGeographicMap'}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    erlang:put({This, 'geographicMapCellTypeFactory_pSimpleGeographicMap'}, 'GeographicMapCellTypeFactory':getInstance()),
    ok.


new(Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor),
    This.

'$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'id_pSimpleGeographicMap'}, Id),
        erlang:put({This, 'name_pSimpleGeographicMap'}, Name),
        erlang:put({This, cellTypeIdToGeographicMapCellType}, CellTypeIdToGeographicMapCellType),
        erlang:put({This, 'tiledLayer_pSimpleGeographicMap'}, TiledLayer),
        (erlang:get({This, '$class'})):setBackgroundBasicColor(This, BackgroundBasicColor),
        (erlang:get({This, '$class'})):setForegroundBasicColor(This, ForegroundBasicColor).

getId(This) ->
        erlang:get({This, 'id_pSimpleGeographicMap'}).

getName(This) ->
        erlang:get({This, 'name_pSimpleGeographicMap'}).

reset(This) ->
        ok.

getAllBinaryTiledLayer(This) ->
        erlang:get({This, 'tiledLayer_pSimpleGeographicMap'}).

% throws Exception
getCellTypeAt(This, CellPosition) ->
        I_column = (erlang:get({CellPosition, '$class'})):getColumn(CellPosition),
        I_row = (erlang:get({CellPosition, '$class'})):getRow(CellPosition),
        erlang:put({local, ?MODULE, 'N66554', cellTypeId}, (fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):getCell(Target_N66665, I_column, I_row) end)(erlang:get({This, 'tiledLayer_pSimpleGeographicMap'}))),
        case (erlang:get({local, ?MODULE, 'N66554', cellTypeId}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66554', cellTypeId}, (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):getAnimatedTile(Target_N66755, erlang:get({local, ?MODULE, 'N66554', cellTypeId})) end)(erlang:get({This, 'tiledLayer_pSimpleGeographicMap'})));
            false -> ok
        end,
        (fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):get(Target_N66793, array:get(erlang:get({local, ?MODULE, 'N66554', cellTypeId}), erlang:get({This, cellTypeIdToGeographicMapCellType}))) end)(erlang:get({This, 'geographicMapCellTypeFactory_pSimpleGeographicMap'})).

getCellTypeFromMapCellTypeInt(This, CellTypeId) when is_integer(CellTypeId) ->
        array:get(CellTypeId, erlang:get({This, cellTypeIdToGeographicMapCellType})).

getForegroundBasicColor(This) ->
        erlang:get({This, 'foregroundBasicColor_pSimpleGeographicMap'}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        erlang:put({This, 'foregroundBasicColor_pSimpleGeographicMap'}, ForegroundBasicColor).

getBackgroundBasicColor(This) ->
        erlang:get({This, 'backgroundBasicColor_pSimpleGeographicMap'}).

setBackgroundBasicColor(This, BackgroundBasicColor) ->
        erlang:put({This, 'backgroundBasicColor_pSimpleGeographicMap'}, BackgroundBasicColor).

