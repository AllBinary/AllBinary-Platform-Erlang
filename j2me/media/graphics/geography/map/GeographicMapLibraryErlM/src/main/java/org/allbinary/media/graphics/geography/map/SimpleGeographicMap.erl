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
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, cellTypeIdToGeographicMapCellType, undefined),
    allbinary_java:init_field(This, tiledLayer, undefined),
    erlang:put({This, foregroundBasicColor}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    erlang:put({This, backgroundBasicColor}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    erlang:put({This, geographicMapCellTypeFactory}, 'GeographicMapCellTypeFactory':getInstance()),
    ok.


new(Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor),
    This.

'$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    init_fields(This),
        erlang:put({This, id}, Id),
        erlang:put({This, name}, Name),
        erlang:put({This, cellTypeIdToGeographicMapCellType}, CellTypeIdToGeographicMapCellType),
        erlang:put({This, tiledLayer}, TiledLayer),
        (erlang:get({This, '$class'})):setBackgroundBasicColor(This, BackgroundBasicColor),
        (erlang:get({This, '$class'})):setForegroundBasicColor(This, ForegroundBasicColor).

getId(This) ->
        erlang:get({This, id}).

getName(This) ->
        erlang:get({This, name}).

reset(This) ->
        ok.

getAllBinaryTiledLayer(This) ->
        erlang:get({This, tiledLayer}).

% throws Exception
getCellTypeAt(This, CellPosition) ->
        I_column = (erlang:get({CellPosition, '$class'})):getColumn(CellPosition),
        I_row = (erlang:get({CellPosition, '$class'})):getRow(CellPosition),
        erlang:put({local, ?MODULE, 'N66554', cellTypeId}, (fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):getCell(Target_N66665, I_column, I_row) end)(erlang:get({This, tiledLayer}))),
        case (erlang:get({local, ?MODULE, 'N66554', cellTypeId}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66554', cellTypeId}, (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):getAnimatedTile(Target_N66755, erlang:get({local, ?MODULE, 'N66554', cellTypeId})) end)(erlang:get({This, tiledLayer})));
            false -> ok
        end,
        (fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):get(Target_N66793, array:get(erlang:get({local, ?MODULE, 'N66554', cellTypeId}), erlang:get({This, cellTypeIdToGeographicMapCellType}))) end)(erlang:get({This, geographicMapCellTypeFactory})).

getCellTypeFromMapCellTypeInt(This, CellTypeId) when is_integer(CellTypeId) ->
        array:get(CellTypeId, erlang:get({This, cellTypeIdToGeographicMapCellType})).

getForegroundBasicColor(This) ->
        erlang:get({This, foregroundBasicColor}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor).

getBackgroundBasicColor(This) ->
        erlang:get({This, backgroundBasicColor}).

setBackgroundBasicColor(This, BackgroundBasicColor) ->
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor).

