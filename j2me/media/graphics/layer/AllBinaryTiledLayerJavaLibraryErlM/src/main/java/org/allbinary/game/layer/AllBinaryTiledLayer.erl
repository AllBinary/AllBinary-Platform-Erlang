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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.layer.Layer
% import org.allbinary.layer.NamedInterface
% import org.allbinary.string.CommonStrings

-module('AllBinaryTiledLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements NamedInterface
% implements PaintableInterface
-allbinary_super(['Layer']).
-allbinary_implements(['NamedInterface', 'PaintableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Layer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, cellWidth, 0),
    allbinary_java:init_field(This, cellHeight, 0),
    allbinary_java:init_field(This, halfWidth, 0),
    allbinary_java:init_field(This, halfHeight, 0),
    allbinary_java:init_field(This, halfCellWidth, 0),
    allbinary_java:init_field(This, halfCellHeight, 0),
    allbinary_java:init_field(This, dataId, undefined),
    ok.


new(DataId, Width, Height, CellWidth, CellHeight) when is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DataId, Width, Height, CellWidth, CellHeight),
    This.

'$init'(This, DataId, Width, Height, CellWidth, CellHeight) when is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight) ->
        'Layer':'$init'(This, 0, 0),
        init_fields(This),
        erlang:put({This, dataId}, DataId),
        (erlang:get({This, '$class'})):setLayerWidth(This, Width),
        (erlang:get({This, '$class'})):setLayerHeight(This, Height),
        'Layer':setPosition(This, 0, 0, 0),
        erlang:put({This, cellWidth}, CellWidth),
        erlang:put({This, cellHeight}, CellHeight),
        erlang:put({This, halfWidth}, (((erlang:get({This, '$class'})):getWidth(This) bsr 1))),
        erlang:put({This, halfHeight}, (((erlang:get({This, '$class'})):getHeight(This) bsr 1))),
        erlang:put({This, halfCellWidth}, ((CellWidth bsr 1))),
        erlang:put({This, halfCellHeight}, ((CellHeight bsr 1))).

setCells(This, MapTwoDArray) when (is_tuple(MapTwoDArray) orelse MapTwoDArray =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Start: r: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:size(MapTwoDArray)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " c: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:size(array:get(0, MapTwoDArray))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " rows: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getRows(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " columns: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getColumns(This)),
        (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):putF(Target_N66834, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setCells") end)(erlang:get({This, logUtil})),
        Rows = (erlang:get({This, '$class'})):getRows(This),
        Columns = (erlang:get({This, '$class'})):getColumns(This),
        lists:foreach(fun(Col) ->
            lists:foreach(fun(Row) ->
                (erlang:get({This, '$class'})):setCell(This, Col, Row, array:get(Col, array:get(Row, MapTwoDArray)))
            end, lists:seq(0, Rows - 1))
        end, lists:seq(0, Columns - 1));
setCells(This, Argument1) ->
    'Layer':setCells(This, Argument1).

updateCells(This, MapTwoDArray, FromTileId, ToTileId) when (is_tuple(MapTwoDArray) orelse MapTwoDArray =:= undefined), is_integer(FromTileId), is_integer(ToTileId) ->
        erlang:put({local, ?MODULE, 'N67226', mapTwoDArray}, MapTwoDArray),
        Rows = (erlang:get({This, '$class'})):getRows(This),
        Columns = (erlang:get({This, '$class'})):getColumns(This),
        lists:foreach(fun(Col) ->
            lists:foreach(fun(Row) ->
                case (FromTileId =:= array:get(Col, array:get(Row, erlang:get({local, ?MODULE, 'N67226', mapTwoDArray})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67226', mapTwoDArray}, array:set(Row, array:set(Col, ToTileId, array:get(Row, erlang:get({local, ?MODULE, 'N67226', mapTwoDArray}))), erlang:get({local, ?MODULE, 'N67226', mapTwoDArray}))),
                    (erlang:get({This, '$class'})):setCell(This, Col, Row, array:get(Col, array:get(Row, erlang:get({local, ?MODULE, 'N67226', mapTwoDArray}))));
                    false -> ok
                end
            end, lists:seq(0, Rows - 1))
        end, lists:seq(0, Columns - 1));
updateCells(This, Argument1, Argument2, Argument3) ->
    'Layer':updateCells(This, Argument1, Argument2, Argument3).

getName(This) ->
        'Class':getName(erlang:get({This, '$class'})).

paint(This, Graphics) ->
        ok.

paintThreed(This, Graphics) ->
        ok.

getX2(This) ->
        (erlang:get({This, x}) + (erlang:get({This, '$class'})):getWidth(This)).

getY2(This) ->
        (erlang:get({This, y}) + (erlang:get({This, '$class'})):getHeight(This)).

getZ2(This) ->
        trunc(((erlang:get({This, z}) + (erlang:get({This, '$class'})):getDepth(This)))).

getCellWidth(This) ->
        erlang:get({This, cellWidth}).

getCellHeight(This) ->
        erlang:get({This, cellHeight}).

getCell(This, Col, Row) when is_integer(Col), is_integer(Row) ->
        (-1);
getCell(This, Argument1, Argument2) ->
    'Layer':getCell(This, Argument1, Argument2).

getColumns(This) ->
        (-1).

getRows(This) ->
        (-1).

setCell(This, Col, Row, TileIndex) when is_integer(Col), is_integer(Row), is_integer(TileIndex) ->
        ok;
setCell(This, Argument1, Argument2, Argument3) ->
    'Layer':setCell(This, Argument1, Argument2, Argument3).

getHalfWidth(This) ->
        erlang:get({This, halfWidth}).

getHalfHeight(This) ->
        erlang:get({This, halfHeight}).

getDataId(This) ->
        erlang:get({This, dataId}).

getHalfCellWidth(This) ->
        erlang:get({This, halfCellWidth}).

getHalfCellHeight(This) ->
        erlang:get({This, halfCellHeight}).

isOnTileLayer(This, Column, Row) when is_integer(Column), is_integer(Row) ->
        try
        case (((((erlang:get({This, '$class'})):getColumns(This) > Column) andalso ((erlang:get({This, '$class'})):getRows(This) > Row)) andalso (Row >= 0)) andalso (Column >= 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isOnTileLayer(This, Argument1, Argument2) ->
    'Layer':isOnTileLayer(This, Argument1, Argument2).

getAnimatedTile(This, AnimationTileIndex) when is_integer(AnimationTileIndex) ->
        AnimationTileIndex;
getAnimatedTile(This, Argument1) ->
    'Layer':getAnimatedTile(This, Argument1).

