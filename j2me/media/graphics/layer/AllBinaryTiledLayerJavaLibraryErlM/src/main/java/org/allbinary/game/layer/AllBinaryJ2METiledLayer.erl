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
% import javax.microedition.lcdui.MidpFont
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
    erlang:put({This, font2}, 'MidpFont':getFont(erlang:get(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), 4)),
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
        (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):paint(Target_N66098, Graphics) end)(erlang:get({This, tiledLayerP})).

paintDebug(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (erlang:get({Graphics, '$class'})):setFont(Graphics, erlang:get({This, font2})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, debugColor})),
        erlang:put({local, ?MODULE, 'N66277', x}, (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):getX(Target_N66419) end)(erlang:get({This, tiledLayerP}))),
        erlang:put({local, ?MODULE, 'N66277', y}, (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):getY(Target_N66465) end)(erlang:get({This, tiledLayerP}))),
        FirstColumn = 0,
        FirstRow = 0,
        TotalColumns = (fun(Target_N66568) -> (erlang:get({Target_N66568, '$class'})):getColumns(Target_N66568) end)(erlang:get({This, tiledLayerP})),
        TotalRows = (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):getRows(Target_N66617) end)(erlang:get({This, tiledLayerP})),
        X0 = erlang:get({local, ?MODULE, 'N66277', x}),
        erlang:put({local, ?MODULE, 'N66277', tile}, 0),
        TileHeight = (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):getCellHeight(Target_N66728) end)(erlang:get({This, tiledLayerP})),
        TileWidth = (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getCellWidth(Target_N66777) end)(erlang:get({This, tiledLayerP})),
        CommonSeps = 'CommonSeps':getInstance(),
        StringMaker = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N66277', rowIndex}, FirstRow),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66277', rowIndex}) < TotalRows) of true ->
            erlang:put({local, ?MODULE, 'N66277', x}, X0),
            erlang:put({local, ?MODULE, 'N66277', columnIndex}, FirstColumn),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66277', columnIndex}) < TotalColumns) of true ->
                try
                erlang:put({local, ?MODULE, 'N66277', tile}, (fun(Target_N66960) -> (erlang:get({Target_N66960, '$class'})):getCell(Target_N66960, erlang:get({local, ?MODULE, 'N66277', columnIndex}), erlang:get({local, ?MODULE, 'N66277', rowIndex})) end)(erlang:get({This, tiledLayerP}))),
                case (erlang:get({local, ?MODULE, 'N66277', tile}) < 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66277', tile}, (fun(Target_N67040) -> (erlang:get({Target_N67040, '$class'})):getAnimatedTile(Target_N67040, erlang:get({local, ?MODULE, 'N66277', tile})) end)(erlang:get({This, tiledLayerP})));
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N66277', tile}) =:= 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66277', tile}, erlang:get({local, ?MODULE, 'N66277', tile}) - 1),
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):toString(Target_N67186) end)((fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):appendint(Target_N67193, erlang:get({local, ?MODULE, 'N66277', tile})) end)((fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):append(Target_N67200, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):appendint(Target_N67207, erlang:get({local, ?MODULE, 'N66277', rowIndex})) end)((fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):append(Target_N67214, erlang:get({CommonSeps, 'COMMA'})) end)((erlang:get({StringMaker, '$class'})):appendint(StringMaker, erlang:get({local, ?MODULE, 'N66277', columnIndex}))))))), (erlang:get({local, ?MODULE, 'N66277', x}) + 5), (erlang:get({local, ?MODULE, 'N66277', y}) + 10), 0)
                catch throw:'$continue' -> ok end,
                erlang:put({local, ?MODULE, 'N66277', columnIndex}, erlang:get({local, ?MODULE, 'N66277', columnIndex}) + 1),
                erlang:put({local, ?MODULE, 'N66277', x}, (erlang:get({local, ?MODULE, 'N66277', x}) + TileWidth)),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N66277', rowIndex}, erlang:get({local, ?MODULE, 'N66277', rowIndex}) + 1),
            erlang:put({local, ?MODULE, 'N66277', y}, (erlang:get({local, ?MODULE, 'N66277', y}) + TileHeight)),
            Loop();
        false -> ok end end)(),
        (erlang:get({Graphics, '$class'})):setFont(Graphics, Font).

moveDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (fun(Target_N67622) -> (erlang:get({Target_N67622, '$class'})):move(Target_N67622, Dx, Dy) end)(erlang:get({This, tiledLayerP})),
        'AllBinaryTiledLayer':moveDXY(This, (-Dx), (-Dy));
moveDXY(This, Argument1, Argument2) ->
    'AllBinaryTiledLayer':moveDXY(This, Argument1, Argument2).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):setPosition(Target_N67795, X, Y) end)(erlang:get({This, tiledLayerP})),
        'AllBinaryTiledLayer':setPosition(This, (-X), (-Y), Z);
setPosition(This, Argument1, Argument2, Argument3) ->
    'AllBinaryTiledLayer':setPosition(This, Argument1, Argument2, Argument3).

getTiledLayer(This) ->
        erlang:get({This, tiledLayerP}).

getCellWidth(This) ->
        (fun(Target_N68041) -> (erlang:get({Target_N68041, '$class'})):getCellWidth(Target_N68041) end)(erlang:get({This, tiledLayerP})).

getCellHeight(This) ->
        (fun(Target_N68101) -> (erlang:get({Target_N68101, '$class'})):getCellHeight(Target_N68101) end)(erlang:get({This, tiledLayerP})).

getCell(This, Col, Row) when is_integer(Col), is_integer(Row) ->
        (fun(Target_N68161) -> (erlang:get({Target_N68161, '$class'})):getCell(Target_N68161, Col, Row) end)(erlang:get({This, tiledLayerP}));
getCell(This, Argument1, Argument2) ->
    'AllBinaryTiledLayer':getCell(This, Argument1, Argument2).

getColumns(This) ->
        (fun(Target_N68283) -> (erlang:get({Target_N68283, '$class'})):getColumns(Target_N68283) end)(erlang:get({This, tiledLayerP})).

getRows(This) ->
        (fun(Target_N68343) -> (erlang:get({Target_N68343, '$class'})):getRows(Target_N68343) end)(erlang:get({This, tiledLayerP})).

setCell(This, Col, Row, Index) when is_integer(Col), is_integer(Row), is_integer(Index) ->
        (fun(Target_N68403) -> (erlang:get({Target_N68403, '$class'})):setCell(Target_N68403, Col, Row, Index) end)(erlang:get({This, tiledLayerP}));
setCell(This, Argument1, Argument2, Argument3) ->
    'AllBinaryTiledLayer':setCell(This, Argument1, Argument2, Argument3).

getAnimatedTile(This, AnimationTileIndex) when is_integer(AnimationTileIndex) ->
        (fun(Target_N68556) -> (erlang:get({Target_N68556, '$class'})):getAnimatedTile(Target_N68556, AnimationTileIndex) end)(erlang:get({This, tiledLayerP}));
getAnimatedTile(This, Argument1) ->
    'AllBinaryTiledLayer':getAnimatedTile(This, Argument1).

