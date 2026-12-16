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
% import org.allbinary.layer.Layer
% import org.allbinary.logic.communication.log.LogUtil

-module('BasicGeographicMapUtil').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicGeographicMapUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('BasicGeographicMapUtil', instance)).

% throws Exception
getBorderingRow(This, Direction, OldGeographicMapCellPosition) when is_integer(Direction) ->
        try
        LOCATION_CHANGE = 1,
        begin
            Switch_N65849 = Direction,
            case lists:member(Switch_N65849, [0]) of true ->
                throw({'$return', (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)}); false ->
            case lists:member(Switch_N65849, [1]) of true ->
                throw({'$return', (erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition)}); false ->
            case lists:member(Switch_N65849, [2]) of true ->
                throw({'$return', ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) + LOCATION_CHANGE)}); false ->
            case lists:member(Switch_N65849, [3]) of true ->
                throw({'$return', ((erlang:get({OldGeographicMapCellPosition, '$class'})):getRow(OldGeographicMapCellPosition) - LOCATION_CHANGE)}); false ->
            begin
                erlang:error({'Exception', "Only Four Directions"}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getBorderingColumn(This, Direction, OldGeographicMapCellPosition) when is_integer(Direction) ->
        try
        LOCATION_CHANGE = 1,
        begin
            Switch_N66184 = Direction,
            case lists:member(Switch_N66184, [0]) of true ->
                throw({'$return', ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) - LOCATION_CHANGE)}); false ->
            case lists:member(Switch_N66184, [1]) of true ->
                throw({'$return', ((erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition) + LOCATION_CHANGE)}); false ->
            case lists:member(Switch_N66184, [2]) of true ->
                throw({'$return', (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition)}); false ->
            case lists:member(Switch_N66184, [3]) of true ->
                throw({'$return', (erlang:get({OldGeographicMapCellPosition, '$class'})):getColumn(OldGeographicMapCellPosition)}); false ->
            begin
                erlang:error({'Exception', "Only Four Directions"}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isSameCellPosition(This, FromGeographicMapCellPosition, ToGeographicMapCellPosition) ->
        try
        FromColumn = (erlang:get({FromGeographicMapCellPosition, '$class'})):getColumn(FromGeographicMapCellPosition),
        FromRow = (erlang:get({FromGeographicMapCellPosition, '$class'})):getRow(FromGeographicMapCellPosition),
        GoColumn = (erlang:get({ToGeographicMapCellPosition, '$class'})):getColumn(ToGeographicMapCellPosition),
        GoRow = (erlang:get({ToGeographicMapCellPosition, '$class'})):getRow(ToGeographicMapCellPosition),
        case ((FromColumn =:= GoColumn) andalso (FromRow =:= GoRow)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createAllBinaryTiledLayerArray(This, GeographicMapInterfaceArray) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66830', tiledLayerArray}, array:new(array:size(GeographicMapInterfaceArray), {default, undefined})),
        begin OutArrayCall_N66915 = (erlang:get({This, '$class'})):getAllBinaryTiledLayerArray(This, GeographicMapInterfaceArray, erlang:get({local, ?MODULE, 'N66830', tiledLayerArray}), 0), erlang:put({local, ?MODULE, 'N66830', tiledLayerArray}, erlang:get({local, ?MODULE, 'N67009', tiledLayerArray})), OutArrayCall_N66915 end.

getAllBinaryTiledLayerArray(This, GeographicMapInterfaceArray, TiledLayerArray, StartIndex) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(TiledLayerArray) orelse TiledLayerArray =:= undefined), is_integer(StartIndex) ->
        erlang:put({local, ?MODULE, 'N67009', tiledLayerArray}, TiledLayerArray),
        try
        erlang:put({local, ?MODULE, 'N67009', geographicMapInterface}, undefined),
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N67009', count}, 0),
        erlang:put({local, ?MODULE, 'N67009', index}, (Size + StartIndex)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67009', index}, erlang:get({local, ?MODULE, 'N67009', index}) - 1), erlang:get({local, ?MODULE, 'N67009', index}) end >= StartIndex) of true ->
            erlang:put({local, ?MODULE, 'N67009', geographicMapInterface}, array:get(erlang:get({local, ?MODULE, 'N67009', index}), GeographicMapInterfaceArray)),
            erlang:put({local, ?MODULE, 'N67009', tiledLayerArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N67009', count}), erlang:put({local, ?MODULE, 'N67009', count}, erlang:get({local, ?MODULE, 'N67009', count}) + 1)), (fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):getAllBinaryTiledLayer(Target_N67194) end)(erlang:get({local, ?MODULE, 'N67009', geographicMapInterface})), erlang:get({local, ?MODULE, 'N67009', tiledLayerArray}))), erlang:put({'$out_array', 'getAllBinaryTiledLayerArray', 3, 2}, erlang:get({local, ?MODULE, 'N67009', tiledLayerArray})),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N67009', tiledLayerArray})
        after
            case erlang:get({'$out_array_taking', 'getAllBinaryTiledLayerArray', 3, 2}) of true -> ok; _ -> allbinary_java:publish_array_update(TiledLayerArray, erlang:get({local, ?MODULE, 'N67009', tiledLayerArray})) end,
            ok end.

move(This, GeographicMapInterfaceArray, Dx, Dy) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
        erlang:put({local, ?MODULE, 'N67404', geographicMapInterface}, undefined),
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N67404', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67404', index}, erlang:get({local, ?MODULE, 'N67404', index}) - 1), erlang:get({local, ?MODULE, 'N67404', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67404', geographicMapInterface}, array:get(erlang:get({local, ?MODULE, 'N67404', index}), GeographicMapInterfaceArray)),
            (fun(Target_N67533) -> (erlang:get({Target_N67533, '$class'})):moveDXY(Target_N67533, Dx, Dy) end)((fun(Target_N67540) -> (erlang:get({Target_N67540, '$class'})):getAllBinaryTiledLayer(Target_N67540) end)(erlang:get({local, ?MODULE, 'N67404', geographicMapInterface}))),
            Loop();
        false -> ok end end)().

setPosition(This, GeographicMapInterfaceArray, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N67721', geographicMapInterface}, undefined),
        Size = array:size(GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N67721', index}, Size),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67721', index}, erlang:get({local, ?MODULE, 'N67721', index}) - 1), erlang:get({local, ?MODULE, 'N67721', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67721', geographicMapInterface}, array:get(erlang:get({local, ?MODULE, 'N67721', index}), GeographicMapInterfaceArray)),
            (fun(Target_N67854) -> (erlang:get({Target_N67854, '$class'})):setPosition(Target_N67854, X, Y, (fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):getZP(Target_N67895) end)((fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):getAllBinaryTiledLayer(Target_N67902) end)(erlang:get({local, ?MODULE, 'N67721', geographicMapInterface})))) end)((fun(Target_N67861) -> (erlang:get({Target_N67861, '$class'})):getAllBinaryTiledLayer(Target_N67861) end)(erlang:get({local, ?MODULE, 'N67721', geographicMapInterface}))),
            Loop();
        false -> ok end end)().

