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
% import org.allbinary.layer.Layer
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.util.BasicArrayList

-module('BasicGeographicMap').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapInterface
-allbinary_super(['SimpleGeographicMap']).
-allbinary_implements(['GeographicMapInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SimpleGeographicMap', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    erlang:put({This, 'mathUtil_pBasicGeographicMap'}, 'MathUtil':getInstance()),
    allbinary_java:init_field(This, 'geographicMapCellPositionFactory_pBasicGeographicMap', undefined),
    allbinary_java:init_field(This, 'geographicMapCellPositionFactoryInterface_pBasicGeographicMap', undefined),
    allbinary_java:init_field(This, 'geographicMapCellTypeFactory_pBasicGeographicMap', undefined),
    ok.


new(Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory),
    This.

'$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor, GeographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory) when (is_list(Name) orelse Name =:= undefined), (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
        'SimpleGeographicMap':'$init'(This, Id, Name, CellTypeIdToGeographicMapCellType, TiledLayer, ForegroundBasicColor, BackgroundBasicColor),
        init_fields(This),
        erlang:put({This, 'geographicMapCellPositionFactoryInterface_pBasicGeographicMap'}, GeographicMapCellPositionFactoryInterface),
        erlang:put({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}, (erlang:get({GeographicMapCellPositionBaseFactory, '$class'})):getInstance(GeographicMapCellPositionBaseFactory, This)),
        erlang:put({This, 'geographicMapCellTypeFactory_pBasicGeographicMap'}, GeographicMapCellTypeFactory).

% throws Exception
getCellPosition(This, Direction, OldGeographicMapCellPosition) when is_integer(Direction) ->
        try
        begin
            Switch_N66388 = Direction,
            case lists:member(Switch_N66388, [0]) of true ->
                throw({'$return', (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):getAt(Target_N66418, ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) - 1), (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))}); false ->
            case lists:member(Switch_N66388, [1]) of true ->
                throw({'$return', (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):getAt(Target_N66501, ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) + 1), (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))}); false ->
            case lists:member(Switch_N66388, [2]) of true ->
                throw({'$return', (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):getAt(Target_N66584, (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition), ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) - 1)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))}); false ->
            case lists:member(Switch_N66388, [3]) of true ->
                throw({'$return', (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):getAt(Target_N66667, (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition), ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) + 1)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))}); false ->
            begin
                erlang:error({'Exception', "Only Four Directions"}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getCellPosition(This, Argument1, Argument2) ->
    'SimpleGeographicMap':getCellPosition(This, Argument1, Argument2).

% throws Exception
getCellPositionNoThrow(This, Direction, OldGeographicMapCellPosition) when is_integer(Direction) ->
        try
        begin
            Switch_N66859 = Direction,
            case lists:member(Switch_N66859, [0]) of true ->
                case (((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) - 1) >= 0) of
                    true ->
                    throw({'$return', (fun(Target_N66958) -> (erlang:get({Target_N66958, '$class'})):getAt(Target_N66958, ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) - 1), (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
                end; false ->
            case lists:member(Switch_N66859, [1]) of true ->
                case (((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) + 1) < (fun(Target_N67073) -> (erlang:get({Target_N67073, '$class'})):getColumns(Target_N67073) end)((erlang:get({This, '$class'})):getAllBinaryTiledLayer(This))) of
                    true ->
                    throw({'$return', (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):getAt(Target_N67128, ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) + 1), (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
                end; false ->
            case lists:member(Switch_N66859, [2]) of true ->
                case (((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) - 1) >= 0) of
                    true ->
                    throw({'$return', (fun(Target_N67283) -> (erlang:get({Target_N67283, '$class'})):getAt(Target_N67283, (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition), ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) - 1)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
                end; false ->
            case lists:member(Switch_N66859, [3]) of true ->
                case (((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) + 1) < (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):getRows(Target_N67398) end)((erlang:get({This, '$class'})):getAllBinaryTiledLayer(This))) of
                    true ->
                    throw({'$return', (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):getAt(Target_N67453, (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition), ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) + 1)) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))});
                    false ->
                    throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
                end; false ->
            begin
                throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getCellPositionNoThrow(This, Argument1, Argument2) ->
    'SimpleGeographicMap':getCellPositionNoThrow(This, Argument1, Argument2).

% throws Exception
isOfFourDirections(This, OldGeographicMapCellPosition, NewGeographicMapCellPosition) ->
        try
        lists:foreach(fun(Index) ->
            case (NewGeographicMapCellPosition =:= (erlang:get({This, '$class'})):getCellPositionNoThrow(This, Index, OldGeographicMapCellPosition)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, 4 - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getCellPositionAtXY(This, X, Y) when is_integer(X), is_integer(Y) ->
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        I_column = (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):abs(Target_N67932, allbinary_java:divide(X, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        I_row = (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):abs(Target_N68013, allbinary_java:divide(Y, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        (fun(Target_N68079) -> (erlang:get({Target_N68079, '$class'})):getAt(Target_N68079, I_column, I_row) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}));
getCellPositionAtXY(This, Argument1, Argument2) ->
    'SimpleGeographicMap':getCellPositionAtXY(This, Argument1, Argument2).

getCellPositionAtXYNoThrow(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        I_column = (fun(Target_N68276) -> (erlang:get({Target_N68276, '$class'})):abs(Target_N68276, allbinary_java:divide(X, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        I_row = (fun(Target_N68357) -> (erlang:get({Target_N68357, '$class'})):abs(Target_N68357, allbinary_java:divide(Y, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        case (((erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer) > I_column) andalso ((erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer) > I_row)) of
            true ->
            try
                throw({'$return', (fun(Target_N68529) -> (erlang:get({Target_N68529, '$class'})):getAt(Target_N68529, I_column, I_row) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}))})
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
            end;
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getCellPositionAtXYNoThrow(This, Argument1, Argument2) ->
    'SimpleGeographicMap':getCellPositionAtXYNoThrow(This, Argument1, Argument2).

% throws Exception
isOnMap(This, GeographicMapCellPosition) ->
        try
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        I_column = (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition),
        I_row = (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition),
        case (((erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer) > I_column) andalso ((erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer) > I_row)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getCellPositionAtNoThrow(This, X, Y, X2, Y2, GeographicMapCellPositionList) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2) ->
        (erlang:get({GeographicMapCellPositionList, '$class'})):clear(GeographicMapCellPositionList),
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        I_columnMin = (fun(Target_N69090) -> (erlang:get({Target_N69090, '$class'})):abs(Target_N69090, allbinary_java:divide(X, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        I_rowMin = (fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):abs(Target_N69171, allbinary_java:divide(Y, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})),
        I_columnMax = ((fun(Target_N69256) -> (erlang:get({Target_N69256, '$class'})):abs(Target_N69256, allbinary_java:divide(X2, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellHeight(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})) + 1),
        I_rowMax = ((fun(Target_N69346) -> (erlang:get({Target_N69346, '$class'})):abs(Target_N69346, allbinary_java:divide(Y2, (erlang:get({AllBinaryTiledLayer, '$class'})):getCellWidth(AllBinaryTiledLayer))) end)(erlang:get({This, 'mathUtil_pBasicGeographicMap'})) + 1),
        lists:foreach(fun(ColumnIndex) ->
            lists:foreach(fun(RowIndex) ->
                case (((erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer) > ColumnIndex) andalso ((erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer) > RowIndex)) of
                    true ->
                    (erlang:get({GeographicMapCellPositionList, '$class'})):add(GeographicMapCellPositionList, (fun(Target_N69521) -> (erlang:get({Target_N69521, '$class'})):getAt(Target_N69521, ColumnIndex, RowIndex) end)(erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'})));
                    false -> ok
                end
            end, allbinary_java:seq(I_rowMin, I_rowMax - 1))
        end, allbinary_java:seq(I_columnMin, I_columnMax - 1)),
        GeographicMapCellPositionList;
getCellPositionAtNoThrow(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'SimpleGeographicMap':getCellPositionAtNoThrow(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
getCellPositionsAt(This, Layer, CurrentCellPositionArray, CellPositionArray) when (is_tuple(CurrentCellPositionArray) orelse CurrentCellPositionArray =:= undefined), (is_tuple(CellPositionArray) orelse CellPositionArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69857', cellPositionArray}, CellPositionArray),
        erlang:put({local, ?MODULE, 'N69857', hasChanged}, false),
        Size = array:size(erlang:get({local, ?MODULE, 'N69857', cellPositionArray})),
        Size2 = array:size(array:get(0, erlang:get({local, ?MODULE, 'N69857', cellPositionArray}))),
        XPortion = allbinary_java:divide((erlang:get({Layer, '$class'})):getXP(Layer), ((Size - 1))),
        YPortion = allbinary_java:divide((erlang:get({Layer, '$class'})):getYP(Layer), ((Size - 1))),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                X = (XPortion * Index),
                Y = (YPortion * Index),
                erlang:put({local, ?MODULE, 'N69857', cellPositionArray}, array:set(Index, array:set(Index2, (erlang:get({This, '$class'})):getCellPositionAtXY(This, X, Y), array:get(Index, erlang:get({local, ?MODULE, 'N69857', cellPositionArray}))), erlang:get({local, ?MODULE, 'N69857', cellPositionArray}))),
                case (array:get(Index2, array:get(Index, CurrentCellPositionArray)) =/= array:get(Index2, array:get(Index, erlang:get({local, ?MODULE, 'N69857', cellPositionArray})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69857', hasChanged}, true);
                    false -> ok
                end
            end, allbinary_java:seq(0, Size2 - 1))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N69857', hasChanged});
getCellPositionsAt(This, Argument1, Argument2, Argument3) ->
    'SimpleGeographicMap':getCellPositionsAt(This, Argument1, Argument2, Argument3).

% throws Exception
getCellTypeAtXY(This, X, Y) when is_integer(X), is_integer(Y) ->
        CellPosition = (erlang:get({This, '$class'})):getCellPositionAtXY(This, X, Y),
        (erlang:get({This, '$class'})):getCellTypeAt(This, CellPosition);
getCellTypeAtXY(This, Argument1, Argument2) ->
    'SimpleGeographicMap':getCellTypeAtXY(This, Argument1, Argument2).

getGeographicMapCellPositionFactory(This) ->
        erlang:get({This, 'geographicMapCellPositionFactory_pBasicGeographicMap'}).

getGeographicMapCellPositionFactoryInterface(This) ->
        erlang:get({This, 'geographicMapCellPositionFactoryInterface_pBasicGeographicMap'}).

getGeographicMapCellTypeFactory(This) ->
        erlang:get({This, 'geographicMapCellTypeFactory_pBasicGeographicMap'}).

getId(This) ->
        'SimpleGeographicMap':getId(This).

getName(This) ->
        'SimpleGeographicMap':getName(This).

reset(This) ->
        'SimpleGeographicMap':reset(This).

getAllBinaryTiledLayer(This) ->
        'SimpleGeographicMap':getAllBinaryTiledLayer(This).

getCellTypeFromMapCellTypeInt(This, CellTypeId) when is_integer(CellTypeId) ->
        'SimpleGeographicMap':getCellTypeFromMapCellTypeInt(This, CellTypeId);
getCellTypeFromMapCellTypeInt(This, Argument1) ->
    'SimpleGeographicMap':getCellTypeFromMapCellTypeInt(This, Argument1).

% throws Exception
getCellTypeAt(This, CellPosition) ->
        'SimpleGeographicMap':getCellTypeAt(This, CellPosition).

getForegroundBasicColor(This) ->
        'SimpleGeographicMap':getForegroundBasicColor(This).

getBackgroundBasicColor(This) ->
        'SimpleGeographicMap':getBackgroundBasicColor(This).

