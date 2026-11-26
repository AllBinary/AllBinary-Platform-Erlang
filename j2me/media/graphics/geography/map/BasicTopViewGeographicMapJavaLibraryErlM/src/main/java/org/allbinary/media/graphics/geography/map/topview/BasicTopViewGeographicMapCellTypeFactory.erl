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
% package org.allbinary.media.graphics.geography.map.topview
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.HashtableUtil

-module('BasicTopViewGeographicMapCellTypeFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapCellTypeFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapCellTypeFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'BLOCK_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'OFF_MAP_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'FLOOR_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'DOOR_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'STAIRS_UP_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'STAIRS_DOWN_CELL_TYPE', undefined),
    allbinary_java:init_field(This, 'OTHER_CELL_TYPE', undefined),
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
        (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):putF(Target_N66197, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, maxTileId}, MaxTileId),
        BasicTopViewGeographicMapStrings = 'BasicTopViewGeographicMapStrings':getInstance(),
        GeographicMapCellTypeFactory = 'GeographicMapCellTypeFactory':getInstance(),
        GeographicMapCellTypeArray = (erlang:get({GeographicMapCellTypeFactory, '$class'})):getGeographicMapCellTypeArray(GeographicMapCellTypeFactory),
        erlang:put({local, ?MODULE, 'N66136', type}, 0),
        case (array:get(erlang:get({local, ?MODULE, 'N66136', type}), GeographicMapCellTypeArray) =:= undefined) of
            true ->
            'RaceTrackGeographicMapCellType':new(erlang:get({'CommonStrings':getInstance(), 'UNKNOWN'}), erlang:get({local, ?MODULE, 'N66136', type}), 999, 0);
            false ->
            ok
        end,
        erlang:put({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'}, 'BasicTopViewGeographicMapCellType':createType(erlang:get({BasicTopViewGeographicMapStrings, 'DEFAULT'}), 1, 1)),
        erlang:put({local, ?MODULE, 'N66136', 'OFF_MAP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', 'FLOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', 'DOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', 'STAIRS_UP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', 'STAIRS_DOWN_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', 'OTHER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        KeyArray = (fun(Target_N66868) -> (erlang:get({Target_N66868, '$class'})):getKeysAsArray(Target_N66868, TileTypeToTileIdsMap) end)('HashtableUtil':getInstance()),
        Size = array:size(KeyArray),
        erlang:put({local, ?MODULE, 'N66136', idsWithTypeList}, undefined),
        erlang:put({local, ?MODULE, 'N66136', key}, undefined),
        erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66136', key}, array:get(Index, KeyArray)),
            erlang:put({local, ?MODULE, 'N66136', idsWithTypeList}, (erlang:get({TileTypeToTileIdsMap, '$class'})):get(TileTypeToTileIdsMap, erlang:get({local, ?MODULE, 'N66136', key}))),
            case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'WALL'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'WALL'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1000)),
                erlang:put({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'OFF_MAP'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'OFF_MAP'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1001)),
                erlang:put({local, ?MODULE, 'N66136', 'OFF_MAP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'FLOOR'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'FLOOR'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1)),
                erlang:put({local, ?MODULE, 'N66136', 'FLOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'DOOR'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'DOOR'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1)),
                erlang:put({local, ?MODULE, 'N66136', 'DOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'STAIRS_UP'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'STAIRS_UP'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1)),
                erlang:put({local, ?MODULE, 'N66136', 'STAIRS_UP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'STAIRS_DOWN'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'STAIRS_DOWN'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1)),
                erlang:put({local, ?MODULE, 'N66136', 'STAIRS_DOWN_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false ->
                case (erlang:get({local, ?MODULE, 'N66136', key}) =:= erlang:get({BasicTopViewGeographicMapStrings, 'OTHER'})) of
                true ->
                erlang:put({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}, 'BasicTopViewGeographicMapCellType':new(erlang:get({BasicTopViewGeographicMapStrings, 'OTHER'}), erlang:get({local, ?MODULE, 'N66136', idsWithTypeList}), 1)),
                erlang:put({local, ?MODULE, 'N66136', 'OTHER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', basicPlatormGeographicMapCellType}));
                false -> ok
            end
            end
            end
            end
            end
            end
            end
        end, lists:seq(0, Size - 1)),
        erlang:put({This, 'BLOCK_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'BLOCK_CELL_TYPE'})),
        erlang:put({This, 'OFF_MAP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'OFF_MAP_CELL_TYPE'})),
        erlang:put({This, 'FLOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'FLOOR_CELL_TYPE'})),
        erlang:put({This, 'DOOR_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'DOOR_CELL_TYPE'})),
        erlang:put({This, 'STAIRS_UP_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'STAIRS_UP_CELL_TYPE'})),
        erlang:put({This, 'STAIRS_DOWN_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'STAIRS_DOWN_CELL_TYPE'})),
        erlang:put({This, 'OTHER_CELL_TYPE'}, erlang:get({local, ?MODULE, 'N66136', 'OTHER_CELL_TYPE'})),
        erlang:put({local, ?MODULE, 'N66136', type}, (erlang:get({This, maxTileId}) - 1)),
        case (array:get(erlang:get({local, ?MODULE, 'N66136', type}), GeographicMapCellTypeArray) =:= undefined) of
            true ->
            'RaceTrackGeographicMapCellType':new(erlang:get({CommonStrings, 'START'}), erlang:get({local, ?MODULE, 'N66136', type}), 1, 0);
            false ->
            ok
        end,
        erlang:put({local, ?MODULE, 'N66136', type}, (erlang:get({This, maxTileId}) - 2)),
        case (array:get(erlang:get({local, ?MODULE, 'N66136', type}), GeographicMapCellTypeArray) =:= undefined) of
            true ->
            'RaceTrackGeographicMapCellType':new(erlang:get({CommonStrings, 'START'}), erlang:get({local, ?MODULE, 'N66136', type}), 1, 0);
            false ->
            ok
        end.

getStartType(This) ->
        (erlang:get({This, maxTileId}) - 1).

getEndType(This) ->
        (erlang:get({This, maxTileId}) - 2).

getEmptyType(This) ->
        array:get(0, (fun(Target_N68851) -> (erlang:get({Target_N68851, '$class'})):getTypes(Target_N68851) end)(erlang:get({This, 'FLOOR_CELL_TYPE'}))).

isPath(This, CellType) ->
        try
        case (fun(Target_N68912) -> (erlang:get({Target_N68912, '$class'})):isType(Target_N68912, CellType) end)(erlang:get({This, 'FLOOR_CELL_TYPE'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        (fun(Target_N69026) -> (erlang:get({Target_N69026, '$class'})):toString(Target_N69026) end)((fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):append(Target_N69033, (fun(Target_N69339) -> (erlang:get({Target_N69339, '$class'})):toString(Target_N69339) end)(erlang:get({This, 'STAIRS_UP_CELL_TYPE'}))) end)((fun(Target_N69040) -> (erlang:get({Target_N69040, '$class'})):append(Target_N69040, "key: STAIRS_UP_CELL_TYPE: ") end)((fun(Target_N69047) -> (erlang:get({Target_N69047, '$class'})):append(Target_N69047, (fun(Target_N69308) -> (erlang:get({Target_N69308, '$class'})):toString(Target_N69308) end)(erlang:get({This, 'STAIRS_DOWN_CELL_TYPE'}))) end)((fun(Target_N69054) -> (erlang:get({Target_N69054, '$class'})):append(Target_N69054, "key: STAIRS_DOWN_CELL_TYPE: ") end)((fun(Target_N69061) -> (erlang:get({Target_N69061, '$class'})):append(Target_N69061, (fun(Target_N69277) -> (erlang:get({Target_N69277, '$class'})):toString(Target_N69277) end)(erlang:get({This, 'DOOR_CELL_TYPE'}))) end)((fun(Target_N69068) -> (erlang:get({Target_N69068, '$class'})):append(Target_N69068, "key: DOOR_CELL_TYPE: ") end)((fun(Target_N69075) -> (erlang:get({Target_N69075, '$class'})):append(Target_N69075, (fun(Target_N69246) -> (erlang:get({Target_N69246, '$class'})):toString(Target_N69246) end)(erlang:get({This, 'OFF_MAP_CELL_TYPE'}))) end)((fun(Target_N69082) -> (erlang:get({Target_N69082, '$class'})):append(Target_N69082, "key: OFF_MAP_CELL_TYPE: ") end)((fun(Target_N69089) -> (erlang:get({Target_N69089, '$class'})):append(Target_N69089, (fun(Target_N69215) -> (erlang:get({Target_N69215, '$class'})):toString(Target_N69215) end)(erlang:get({This, 'OTHER_CELL_TYPE'}))) end)((fun(Target_N69096) -> (erlang:get({Target_N69096, '$class'})):append(Target_N69096, "key: OTHER_CELL_TYPE: ") end)((fun(Target_N69103) -> (erlang:get({Target_N69103, '$class'})):append(Target_N69103, (fun(Target_N69184) -> (erlang:get({Target_N69184, '$class'})):toString(Target_N69184) end)(erlang:get({This, 'FLOOR_CELL_TYPE'}))) end)((fun(Target_N69110) -> (erlang:get({Target_N69110, '$class'})):append(Target_N69110, "key: FLOOR_CELL_TYPE: ") end)((fun(Target_N69117) -> (erlang:get({Target_N69117, '$class'})):append(Target_N69117, (fun(Target_N69153) -> (erlang:get({Target_N69153, '$class'})):toString(Target_N69153) end)(erlang:get({This, 'BLOCK_CELL_TYPE'}))) end)((fun(Target_N69124) -> (erlang:get({Target_N69124, '$class'})):append(Target_N69124, "key: WALL/BLOCK_CELL_TYPE: ") end)('StringMaker':new()))))))))))))))).

