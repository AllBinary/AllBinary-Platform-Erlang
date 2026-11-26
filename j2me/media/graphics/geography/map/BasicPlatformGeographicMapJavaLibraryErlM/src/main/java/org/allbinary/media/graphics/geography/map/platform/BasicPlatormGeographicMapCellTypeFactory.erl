% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.media.graphics.geography.map.platform
% import java.util.Enumeration
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.EnumerationUtil

-module('BasicPlatormGeographicMapCellTypeFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map.platform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellTypeFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellTypeFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    allbinary_java:init_field(This, 'BLOCK_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'JUMP_THRU_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'LADDER_CELL_TYPE', undefined),
    allbinary_java:init_field(This, maxTileId, 0),
    ok.


new(TileTypeToTileIdsMap, MaxTileId) when is_integer(MaxTileId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TileTypeToTileIdsMap, MaxTileId),
    This.

'$init'(This, TileTypeToTileIdsMap, MaxTileId) when is_integer(MaxTileId) ->
    'GeographicMapCellTypeFactory':'$init'(This),
    init_fields(This),
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):putF(Target_N66056, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, maxTileId}, MaxTileId),
        'GeographicMapCellType':new(0, 0),
        erlang:put({local, ?MODULE, 'N65995', 'BLOCK_CELL_TYPE'}, 'BasicPlatormGeographicMapCellType':createType(1)),
        erlang:put({local, ?MODULE, 'N65995', 'JUMP_THRU_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N65995', 'LADDER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', 'BLOCK_CELL_TYPE'})),
        PLATFORM = "Platform",
        JUMP_TRHU = "JumpThru",
        LADDER = "Ladder",
        Enumeration = (erlang:get({TileTypeToTileIdsMap, '$class'})):keys(TileTypeToTileIdsMap),
        erlang:put({local, ?MODULE, 'N65995', idsWithTypeList}, undefined),
        erlang:put({local, ?MODULE, 'N65995', key}, undefined),
        erlang:put({local, ?MODULE, 'N65995', basicPlatormGeographicMapCellType}, undefined),
        (fun Loop() -> case (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):hasMoreElements(Target_N66953, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N65995', key}, (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):nextElement(Target_N66572, Enumeration) end)(erlang:get({This, enumerationUtil}))),
            (fun(Target_N66616) -> (erlang:get({Target_N66616, '$class'})):putF(Target_N66616, erlang:get({local, ?MODULE, 'N65995', key}), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N65995', idsWithTypeList}, (erlang:get({TileTypeToTileIdsMap, '$class'})):get(TileTypeToTileIdsMap, erlang:get({local, ?MODULE, 'N65995', key}))),
            erlang:put({local, ?MODULE, 'N65995', basicPlatormGeographicMapCellType}, 'BasicPlatormGeographicMapCellType':new(erlang:get({local, ?MODULE, 'N65995', idsWithTypeList}))),
            case (erlang:get({local, ?MODULE, 'N65995', key}) =:= PLATFORM) of
                true ->
                erlang:put({local, ?MODULE, 'N65995', 'BLOCK_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', basicPlatormGeographicMapCellType}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N65995', key}) =:= JUMP_TRHU) of
                true ->
                erlang:put({local, ?MODULE, 'N65995', 'JUMP_THRU_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', basicPlatormGeographicMapCellType}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N65995', key}) =:= LADDER) of
                true ->
                erlang:put({local, ?MODULE, 'N65995', 'LADDER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', basicPlatormGeographicMapCellType}));
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        erlang:put({This, 'BLOCK_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', 'BLOCK_CELL_TYPE'})),
        erlang:put({This, 'JUMP_THRU_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', 'JUMP_THRU_CELL_TYPE'})),
        erlang:put({This, 'LADDER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N65995', 'LADDER_CELL_TYPE'})),
        'GeographicMapCellType':new((erlang:get({This, maxTileId}) - 1), 0),
        'GeographicMapCellType':new((erlang:get({This, maxTileId}) - 2), 0).

getStartType(This) ->
        (erlang:get({This, maxTileId}) - 1).

getEndType(This) ->
        (erlang:get({This, maxTileId}) - 2).

getEmptyType(This) ->
        0.

isPath(This, CellType) ->
        try
        case ((erlang:get({CellType, '$class'})):getType(CellType) =:= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

