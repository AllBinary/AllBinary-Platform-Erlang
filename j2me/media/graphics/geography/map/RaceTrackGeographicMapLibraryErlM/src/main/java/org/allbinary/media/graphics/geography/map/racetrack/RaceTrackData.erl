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
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.CellPosition
% import org.allbinary.logic.NullUtil

-module('RaceTrackData').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'tileSetImage_pRaceTrackData'}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    erlang:put({This, 'miniTileSetImage_pRaceTrackData'}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    erlang:put({This, 'cellWidth_pRaceTrackData'}, 0),
    erlang:put({This, 'cellHeight_pRaceTrackData'}, 0),
    erlang:put({This, 'miniCellWidth_pRaceTrackData'}, 0),
    erlang:put({This, 'miniCellHeight_pRaceTrackData'}, 0),
    erlang:put({This, 'mapArray_pRaceTrackData'}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY'})),
    erlang:put({This, 'cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData'}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    erlang:put({This, 'NO_OVER_PASSES_ARRAY_pRaceTrackData'}, array:new(0, {default, undefined})),
    erlang:put({This, 'overPassGeographicMapCellPositionArray_pRaceTrackData'}, erlang:get({This, 'NO_OVER_PASSES_ARRAY_pRaceTrackData'})),
    allbinary_java:init_field(This, 'id_pRaceTrackData', undefined),
    ok.


new(Id, CellWidth, CellHeight, MiniCellWidth, MiniCellHeight, CellTypeIdToGeographicMapCellTypeArray, MapArray) when is_integer(CellWidth), is_integer(CellHeight), is_integer(MiniCellWidth), is_integer(MiniCellHeight), (is_tuple(CellTypeIdToGeographicMapCellTypeArray) orelse CellTypeIdToGeographicMapCellTypeArray =:= undefined), (is_tuple(MapArray) orelse MapArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, CellWidth, CellHeight, MiniCellWidth, MiniCellHeight, CellTypeIdToGeographicMapCellTypeArray, MapArray),
    This.

'$init'(This, Id, CellWidth, CellHeight, MiniCellWidth, MiniCellHeight, CellTypeIdToGeographicMapCellTypeArray, MapArray) when is_integer(CellWidth), is_integer(CellHeight), is_integer(MiniCellWidth), is_integer(MiniCellHeight), (is_tuple(CellTypeIdToGeographicMapCellTypeArray) orelse CellTypeIdToGeographicMapCellTypeArray =:= undefined), (is_tuple(MapArray) orelse MapArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'id_pRaceTrackData'}, Id),
        erlang:put({This, 'cellWidth_pRaceTrackData'}, CellWidth),
        erlang:put({This, 'cellHeight_pRaceTrackData'}, CellHeight),
        erlang:put({This, 'miniCellWidth_pRaceTrackData'}, MiniCellWidth),
        erlang:put({This, 'miniCellHeight_pRaceTrackData'}, MiniCellHeight),
        erlang:put({This, 'mapArray_pRaceTrackData'}, MapArray),
        erlang:put({This, 'cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData'}, CellTypeIdToGeographicMapCellTypeArray).

setMapArray(This, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
        erlang:put({This, 'mapArray_pRaceTrackData'}, MapArray).

getMapArray(This) ->
        erlang:get({This, 'mapArray_pRaceTrackData'}).

setCellTypeIdToGeographicMapCellTypeArray(This, CellTypeIdToGeographicMapCellTypeArray) when (is_tuple(CellTypeIdToGeographicMapCellTypeArray) orelse CellTypeIdToGeographicMapCellTypeArray =:= undefined) ->
        erlang:put({This, 'cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData'}, CellTypeIdToGeographicMapCellTypeArray).

getCellTypeIdToGeographicMapCellTypeArray(This) ->
        erlang:get({This, 'cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData'}).

setCellWidth(This, CellWidth) when is_integer(CellWidth) ->
        erlang:put({This, 'cellWidth_pRaceTrackData'}, CellWidth).

getCellWidth(This) ->
        erlang:get({This, 'cellWidth_pRaceTrackData'}).

setCellHeight(This, CellHeight) when is_integer(CellHeight) ->
        erlang:put({This, 'cellHeight_pRaceTrackData'}, CellHeight).

getCellHeight(This) ->
        erlang:get({This, 'cellHeight_pRaceTrackData'}).

getOverPassGeographicMapCellPositionArray(This) ->
        erlang:get({This, 'overPassGeographicMapCellPositionArray_pRaceTrackData'}).

setOverPassGeographicMapCellPositionArray(This, OverPassGeographicMapCellPositionArray) when (is_tuple(OverPassGeographicMapCellPositionArray) orelse OverPassGeographicMapCellPositionArray =:= undefined) ->
        erlang:put({This, 'overPassGeographicMapCellPositionArray_pRaceTrackData'}, OverPassGeographicMapCellPositionArray).

getTileSetImage(This) ->
        erlang:get({This, 'tileSetImage_pRaceTrackData'}).

setTileSetImage(This, TileSetImage) ->
        erlang:put({This, 'tileSetImage_pRaceTrackData'}, TileSetImage).

getMiniTileSetImage(This) ->
        erlang:get({This, 'miniTileSetImage_pRaceTrackData'}).

setMiniTileSetImage(This, MiniTileSetImage) ->
        erlang:put({This, 'miniTileSetImage_pRaceTrackData'}, MiniTileSetImage).

getMiniCellWidth(This) ->
        erlang:get({This, 'miniCellWidth_pRaceTrackData'}).

setMiniCellWidth(This, MiniCellWidth) when is_integer(MiniCellWidth) ->
        erlang:put({This, 'miniCellWidth_pRaceTrackData'}, MiniCellWidth).

getMiniCellHeight(This) ->
        erlang:get({This, 'miniCellHeight_pRaceTrackData'}).

setMiniCellHeight(This, MiniCellHeight) when is_integer(MiniCellHeight) ->
        erlang:put({This, 'miniCellHeight_pRaceTrackData'}, MiniCellHeight).

setId(This, Id) ->
        erlang:put({This, 'id_pRaceTrackData'}, Id).

getId(This) ->
        erlang:get({This, 'id_pRaceTrackData'}).

