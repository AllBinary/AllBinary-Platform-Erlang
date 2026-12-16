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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.util.BasicArrayListS

-module('CellPositionsUtil').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CellPositionsUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'reusableSingleThreadedSurroundingList_pCellPositionsUtil'}, 'BasicArrayListS':new(8)),
    erlang:put({This, 'surroundArray_pCellPositionsUtil'}, array:from_list([array:from_list([(-1), (-1)]), array:from_list([0, (-1)]), array:from_list([1, (-1)]), array:from_list([(-1), 1]), array:from_list([0, 1]), array:from_list([1, 1]), array:from_list([1, 0]), array:from_list([(-1), 0])])),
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
        erlang:get(allbinary_java:static_key('CellPositionsUtil', instance)).

% throws Exception
getAll(This, GeographicMapInterface, TopRightGeographicMapCellPosition, Columns, Rows, ReusableList) when is_integer(Columns), is_integer(Rows) ->
        try
        (erlang:get({ReusableList, '$class'})):clear(ReusableList),
        GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        LastColumn = ((erlang:get({TopRightGeographicMapCellPosition, '$class'})):getColumn(TopRightGeographicMapCellPosition) + Columns),
        LastRow = ((erlang:get({TopRightGeographicMapCellPosition, '$class'})):getRow(TopRightGeographicMapCellPosition) + Rows),
        case ((((Columns > 1) andalso (LastColumn > (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):getColumns(Target_N66024) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface))))) orelse (((Rows > 1) andalso (LastRow > (fun(Target_N66087) -> (erlang:get({Target_N66087, '$class'})):getRows(Target_N66087) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)))))) of
            true ->
            throw({'$return', ReusableList});
            false -> ok
        end,
        lists:foreach(fun(RowIndex) ->
            lists:foreach(fun(ColumnIndex) ->
                GeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, ((erlang:get({TopRightGeographicMapCellPosition, '$class'})):getColumn(TopRightGeographicMapCellPosition) + ColumnIndex), ((erlang:get({TopRightGeographicMapCellPosition, '$class'})):getRow(TopRightGeographicMapCellPosition) + RowIndex)),
                (erlang:get({ReusableList, '$class'})):add(ReusableList, GeographicMapCellPosition)
            end, allbinary_java:seq(0, Columns - 1))
        end, allbinary_java:seq(0, Rows - 1)),
        ReusableList
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getAllSurrounding(This, GeographicMapInterface, OccupyList, ReusableList) ->
        (erlang:get({ReusableList, '$class'})):clear(ReusableList),
        lists:foreach(fun(Index) ->
            LayerGeographicMapCellPosition = (erlang:get({OccupyList, '$class'})):get(OccupyList, Index),
            SurroundingGeographicMapCellPositionList = (erlang:get({This, '$class'})):getAllSurroundingAt(This, GeographicMapInterface, LayerGeographicMapCellPosition, erlang:get({This, 'reusableSingleThreadedSurroundingList_pCellPositionsUtil'})),
            lists:foreach(fun(Index2) ->
                GeographicMapCellPosition = (erlang:get({SurroundingGeographicMapCellPositionList, '$class'})):get(SurroundingGeographicMapCellPositionList, Index2),
                case ((not (erlang:get({ReusableList, '$class'})):contains(ReusableList, GeographicMapCellPosition)) andalso (not (erlang:get({OccupyList, '$class'})):contains(OccupyList, GeographicMapCellPosition))) of
                    true ->
                    (erlang:get({ReusableList, '$class'})):add(ReusableList, GeographicMapCellPosition);
                    false -> ok
                end
            end, allbinary_java:seq(((erlang:get({SurroundingGeographicMapCellPositionList, '$class'})):size(SurroundingGeographicMapCellPositionList) - 1), 0, -1))
        end, allbinary_java:seq(((erlang:get({OccupyList, '$class'})):size(OccupyList) - 1), 0, -1)),
        ReusableList.

% throws Exception
getAllSurroundingAt(This, GeographicMapInterface, LayerGeographicMapCellPosition, ReusableSurroundingList) ->
        (erlang:get({ReusableSurroundingList, '$class'})):clear(ReusableSurroundingList),
        GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        erlang:put({local, ?MODULE, 'N67522', row}, 0),
        erlang:put({local, ?MODULE, 'N67522', column}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67522', column}, ((erlang:get({LayerGeographicMapCellPosition, '$class'})):getColumn(LayerGeographicMapCellPosition) + array:get(0, array:get(Index, erlang:get({This, 'surroundArray_pCellPositionsUtil'}))))),
            erlang:put({local, ?MODULE, 'N67522', row}, ((erlang:get({LayerGeographicMapCellPosition, '$class'})):getRow(LayerGeographicMapCellPosition) + array:get(1, array:get(Index, erlang:get({This, 'surroundArray_pCellPositionsUtil'}))))),
            case (erlang:get({TiledLayer, '$class'})):isOnTileLayer(TiledLayer, erlang:get({local, ?MODULE, 'N67522', column}), erlang:get({local, ?MODULE, 'N67522', row})) of
                true ->
                GeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, erlang:get({local, ?MODULE, 'N67522', column}), erlang:get({local, ?MODULE, 'N67522', row})),
                (erlang:get({ReusableSurroundingList, '$class'})):add(ReusableSurroundingList, GeographicMapCellPosition);
                false -> ok
            end
        end, allbinary_java:seq(0, 8 - 1)),
        ReusableSurroundingList.

