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
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker

-module('AllBinaryJ2METiledLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryTiledLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryTiledLayer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, tiledLayerP, undefined),
    allbinary_java:init_field(This, debugColor, 0),
    erlang:put({This, font2}, 'Font':getFont(erlang:get(allbinary_java:static_key('Font', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('Font', 'STYLE_PLAIN')), 4)),
    ok.


new(DataId, TiledLayer, MapTwoDArray, DebugColor) when (is_tuple(MapTwoDArray) orelse MapTwoDArray =:= undefined), is_integer(DebugColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DataId, TiledLayer, MapTwoDArray, DebugColor),
    This.

'$init'(This, DataId, TiledLayer, MapTwoDArray, DebugColor) when (is_tuple(MapTwoDArray) orelse MapTwoDArray =:= undefined), is_integer(DebugColor) ->
        'AllBinaryTiledLayer':'$init'(This, DataId, (erlang:get({TiledLayer, '$class'})):getWidth(TiledLayer), (erlang:get({TiledLayer, '$class'})):getHeight(TiledLayer), (erlang:get({TiledLayer, '$class'})):getCellWidth(TiledLayer), (erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer)),
        init_fields(This),
        erlang:put({This, tiledLayerP}, TiledLayer),
        erlang:put({This, debugColor}, DebugColor),
        (erlang:get({This, '$class'})):setCells(This, MapTwoDArray).

paint(This, Graphics) ->
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):paint(Target_N66097, Graphics) end)(erlang:get({This, tiledLayerP})).

paintDebug(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (erlang:get({Graphics, '$class'})):setFont(Graphics, erlang:get({This, font2})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, debugColor})),
        erlang:put({local, ?MODULE, 'N66272', x}, (fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):getX(Target_N66413) end)(erlang:get({This, tiledLayerP}))),
        erlang:put({local, ?MODULE, 'N66272', y}, (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):getY(Target_N66459) end)(erlang:get({This, tiledLayerP}))),
        FirstColumn = 0,
        FirstRow = 0,
        TotalColumns = (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):getColumns(Target_N66562) end)(erlang:get({This, tiledLayerP})),
        TotalRows = (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):getRows(Target_N66611) end)(erlang:get({This, tiledLayerP})),
        X0 = erlang:get({local, ?MODULE, 'N66272', x}),
        erlang:put({local, ?MODULE, 'N66272', tile}, 0),
        TileHeight = (fun(Target_N66722) -> (erlang:get({Target_N66722, '$class'})):getCellHeight(Target_N66722) end)(erlang:get({This, tiledLayerP})),
        TileWidth = (fun(Target_N66771) -> (erlang:get({Target_N66771, '$class'})):getCellWidth(Target_N66771) end)(erlang:get({This, tiledLayerP})),
        CommonSeps = 'CommonSeps':getInstance(),
        StringMaker = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N66272', rowIndex}, FirstRow),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66272', rowIndex}) < TotalRows) of true ->
            erlang:put({local, ?MODULE, 'N66272', x}, X0),
            erlang:put({local, ?MODULE, 'N66272', columnIndex}, FirstColumn),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66272', columnIndex}) < TotalColumns) of true ->
                try
                erlang:put({local, ?MODULE, 'N66272', tile}, (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):getCell(Target_N66954, erlang:get({local, ?MODULE, 'N66272', columnIndex}), erlang:get({local, ?MODULE, 'N66272', rowIndex})) end)(erlang:get({This, tiledLayerP}))),
                case (erlang:get({local, ?MODULE, 'N66272', tile}) < 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66272', tile}, (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):getAnimatedTile(Target_N67034, erlang:get({local, ?MODULE, 'N66272', tile})) end)(erlang:get({This, tiledLayerP})));
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N66272', tile}) =:= 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66272', tile}, erlang:get({local, ?MODULE, 'N66272', tile}) - 1),
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):toString(Target_N67180) end)((fun(Target_N67187) -> (erlang:get({Target_N67187, '$class'})):appendint(Target_N67187, erlang:get({local, ?MODULE, 'N66272', tile})) end)((fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):append(Target_N67194, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):appendint(Target_N67201, erlang:get({local, ?MODULE, 'N66272', rowIndex})) end)((fun(Target_N67208) -> (erlang:get({Target_N67208, '$class'})):append(Target_N67208, erlang:get({CommonSeps, 'COMMA'})) end)((erlang:get({StringMaker, '$class'})):appendint(StringMaker, erlang:get({local, ?MODULE, 'N66272', columnIndex}))))))), (erlang:get({local, ?MODULE, 'N66272', x}) + 5), (erlang:get({local, ?MODULE, 'N66272', y}) + 10), 0)
                catch throw:'$continue' -> ok end,
                erlang:put({local, ?MODULE, 'N66272', columnIndex}, erlang:get({local, ?MODULE, 'N66272', columnIndex}) + 1),
                erlang:put({local, ?MODULE, 'N66272', x}, (erlang:get({local, ?MODULE, 'N66272', x}) + TileWidth)),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N66272', rowIndex}, erlang:get({local, ?MODULE, 'N66272', rowIndex}) + 1),
            erlang:put({local, ?MODULE, 'N66272', y}, (erlang:get({local, ?MODULE, 'N66272', y}) + TileHeight)),
            Loop();
        false -> ok end end)(),
        (erlang:get({Graphics, '$class'})):setFont(Graphics, Font).

moveDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (fun(Target_N67616) -> (erlang:get({Target_N67616, '$class'})):move(Target_N67616, Dx, Dy) end)(erlang:get({This, tiledLayerP})),
        'AllBinaryTiledLayer':moveDXY(This, (-Dx), (-Dy));
moveDXY(This, Argument1, Argument2) ->
    'AllBinaryTiledLayer':moveDXY(This, Argument1, Argument2).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67789) -> (erlang:get({Target_N67789, '$class'})):setPosition(Target_N67789, X, Y) end)(erlang:get({This, tiledLayerP})),
        'AllBinaryTiledLayer':setPosition(This, (-X), (-Y), Z);
setPosition(This, Argument1, Argument2, Argument3) ->
    'AllBinaryTiledLayer':setPosition(This, Argument1, Argument2, Argument3).

getTiledLayer(This) ->
        erlang:get({This, tiledLayerP}).

getCellWidth(This) ->
        (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):getCellWidth(Target_N68035) end)(erlang:get({This, tiledLayerP})).

getCellHeight(This) ->
        (fun(Target_N68095) -> (erlang:get({Target_N68095, '$class'})):getCellHeight(Target_N68095) end)(erlang:get({This, tiledLayerP})).

getCell(This, Col, Row) when is_integer(Col), is_integer(Row) ->
        (fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):getCell(Target_N68155, Col, Row) end)(erlang:get({This, tiledLayerP}));
getCell(This, Argument1, Argument2) ->
    'AllBinaryTiledLayer':getCell(This, Argument1, Argument2).

getColumns(This) ->
        (fun(Target_N68277) -> (erlang:get({Target_N68277, '$class'})):getColumns(Target_N68277) end)(erlang:get({This, tiledLayerP})).

getRows(This) ->
        (fun(Target_N68337) -> (erlang:get({Target_N68337, '$class'})):getRows(Target_N68337) end)(erlang:get({This, tiledLayerP})).

setCell(This, Col, Row, Index) when is_integer(Col), is_integer(Row), is_integer(Index) ->
        (fun(Target_N68397) -> (erlang:get({Target_N68397, '$class'})):setCell(Target_N68397, Col, Row, Index) end)(erlang:get({This, tiledLayerP}));
setCell(This, Argument1, Argument2, Argument3) ->
    'AllBinaryTiledLayer':setCell(This, Argument1, Argument2, Argument3).

getAnimatedTile(This, AnimationTileIndex) when is_integer(AnimationTileIndex) ->
        (fun(Target_N68550) -> (erlang:get({Target_N68550, '$class'})):getAnimatedTile(Target_N68550, AnimationTileIndex) end)(erlang:get({This, tiledLayerP}));
getAnimatedTile(This, Argument1) ->
    'AllBinaryTiledLayer':getAnimatedTile(This, Argument1).

