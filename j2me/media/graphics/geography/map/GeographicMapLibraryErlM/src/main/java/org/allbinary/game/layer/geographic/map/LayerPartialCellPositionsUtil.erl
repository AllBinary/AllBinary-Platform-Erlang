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
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('LayerPartialCellPositionsUtil').
-allbinary_package('org.allbinary.game.layer.geographic.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LayerPartialCellPositionsUtil':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
getAll(This, GeographicMapInterface, LayerInterface, ReusableList) ->
        (erlang:get({ReusableList, '$class'})):clear(ReusableList),
        TopLeftGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, (erlang:get({LayerInterface, '$class'})):getXP(LayerInterface), (erlang:get({LayerInterface, '$class'})):getYP(LayerInterface)),
        TopRightGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, ((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)), (erlang:get({LayerInterface, '$class'})):getYP(LayerInterface)),
        BottomLeftGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, (erlang:get({LayerInterface, '$class'})):getXP(LayerInterface), ((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHeight(LayerInterface))),
        BottomRightGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, ((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)), ((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHeight(LayerInterface))),
        case (TopLeftGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, TopLeftGeographicMapCellPosition);
            false -> ok
        end,
        case ((TopRightGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (TopLeftGeographicMapCellPosition =/= TopRightGeographicMapCellPosition)) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, TopRightGeographicMapCellPosition);
            false -> ok
        end,
        case ((BottomLeftGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (not (erlang:get({ReusableList, '$class'})):contains(ReusableList, BottomLeftGeographicMapCellPosition))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, BottomLeftGeographicMapCellPosition);
            false -> ok
        end,
        case ((BottomRightGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (not (erlang:get({ReusableList, '$class'})):contains(ReusableList, BottomRightGeographicMapCellPosition))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, BottomRightGeographicMapCellPosition);
            false -> ok
        end,
        ReusableList.

% throws Exception
getAllDXY(This, GeographicMapInterface, LayerInterface, Dx, Dy, ReusableList) when is_integer(Dx), is_integer(Dy) ->
        (erlang:get({ReusableList, '$class'})):clear(ReusableList),
        TopLeftGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, ((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + Dx), ((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + Dy)),
        TopRightGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, (((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)) + Dx), ((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + Dy)),
        BottomLeftGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, ((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + Dx), (((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHeight(LayerInterface)) + Dy)),
        BottomRightGeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXYNoThrow(GeographicMapInterface, (((erlang:get({LayerInterface, '$class'})):getXP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)) + Dx), (((erlang:get({LayerInterface, '$class'})):getYP(LayerInterface) + (erlang:get({LayerInterface, '$class'})):getHeight(LayerInterface)) + Dy)),
        case (TopLeftGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, TopLeftGeographicMapCellPosition);
            false -> ok
        end,
        case ((TopRightGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (TopLeftGeographicMapCellPosition =/= TopRightGeographicMapCellPosition)) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, TopRightGeographicMapCellPosition);
            false -> ok
        end,
        case ((BottomLeftGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (not (erlang:get({ReusableList, '$class'})):contains(ReusableList, BottomLeftGeographicMapCellPosition))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, BottomLeftGeographicMapCellPosition);
            false -> ok
        end,
        case ((BottomRightGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (not (erlang:get({ReusableList, '$class'})):contains(ReusableList, BottomRightGeographicMapCellPosition))) of
            true ->
            (erlang:get({ReusableList, '$class'})):add(ReusableList, BottomRightGeographicMapCellPosition);
            false -> ok
        end,
        ReusableList.

getInstance() ->
        erlang:get(allbinary_java:static_key('LayerPartialCellPositionsUtil', instance)).

