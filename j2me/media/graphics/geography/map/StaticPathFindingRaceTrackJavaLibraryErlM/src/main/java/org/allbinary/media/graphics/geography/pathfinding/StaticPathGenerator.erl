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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.graphics.CellPosition
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.PathData
% import org.allbinary.util.BasicArrayListUtil

-module('StaticPathGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PathGeneratorInterface
-allbinary_implements(['PathGeneratorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        'PreLogUtil':put("Using Static Path Finding", This, erlang:get({'CommonStrings':getInstance(), 'CONSTRUCTOR'})).

% throws Exception
init(This, GeographicMapInterface, TotalPaths) when is_integer(TotalPaths) ->
        ok.

% throws Exception
getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(This, GeographicMapCellPositionFactory, PathList) ->
        List = 'BasicArrayListD':new(),
        Size = (erlang:get({PathList, '$class'})):size(PathList),
        erlang:put({local, ?MODULE, 'N66348', basicGeographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N66348', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66348', basicGeographicMapCellPosition}, (erlang:get({PathList, '$class'})):get(PathList, Index)),
            erlang:put({local, ?MODULE, 'N66348', geographicMapCellPosition}, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (fun(Target_N66598) -> (erlang:get({Target_N66598, '$class'})):getColumn(Target_N66598) end)(erlang:get({local, ?MODULE, 'N66348', basicGeographicMapCellPosition})), (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):getRow(Target_N66614) end)(erlang:get({local, ?MODULE, 'N66348', basicGeographicMapCellPosition})))),
            (erlang:get({List, '$class'})):add(List, erlang:get({local, ?MODULE, 'N66348', geographicMapCellPosition}))
        end, lists:seq(0, Size - 1)),
        List.

% throws Exception
createList(This, GeographicMapInterface, GeographicMapCellHistory, PathFindingInfo, TotalPaths) when is_integer(TotalPaths) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            PathCacheFactory = 'PathCacheFactory':getInstance(),
            MapIdInteger = (fun(Target_N66965) -> (erlang:get({Target_N66965, '$class'})):getDataId(Target_N66965) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)),
            erlang:put({local, ?MODULE, 'N66831', list}, (erlang:get({PathCacheFactory, '$class'})):getOrCreate(PathCacheFactory, MapIdInteger)),
            case (erlang:get({local, ?MODULE, 'N66831', list}) =:= (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):getImmutableInstance(Target_N67074) end)(erlang:get({This, basicArrayListUtil}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66831', list}, 'BasicArrayListD':new()),
                SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
                GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
                Id = (erlang:get({'PathData':getInstance(), 'OFFSET'}) + (erlang:get({MapIdInteger, '$class'})):intValue(MapIdInteger)),
                BasicList = (erlang:get({PathCacheFactory, '$class'})):getOrCreate(PathCacheFactory, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id)),
                Size = (erlang:get({BasicList, '$class'})):size(BasicList),
                erlang:put({local, ?MODULE, 'N66831', pathList}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N66831', pathList}, (erlang:get({This, '$class'})):getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(This, GeographicMapCellPositionFactory, (erlang:get({BasicList, '$class'})):get(BasicList, Index))),
                    (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):add(Target_N67545, erlang:get({local, ?MODULE, 'N66831', pathList})) end)(erlang:get({local, ?MODULE, 'N66831', list}))
                end, lists:seq(0, Size - 1)),
                (erlang:get({PathCacheFactory, '$class'})):add(PathCacheFactory, MapIdInteger, erlang:get({local, ?MODULE, 'N66831', list})),
                (erlang:get({PathCacheFactory, '$class'})):remove(PathCacheFactory, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id));
                false -> ok
            end,
            (fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):putF(Target_N67734, (fun(Target_N67754) -> (erlang:get({Target_N67754, '$class'})):toString(Target_N67754) end)((fun(Target_N67761) -> (erlang:get({Target_N67761, '$class'})):append(Target_N67761, (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):toString(Target_N67797, erlang:get({local, ?MODULE, 'N66831', list})) end)('StringUtil':getInstance())) end)((fun(Target_N67768) -> (erlang:get({Target_N67768, '$class'})):append(Target_N67768, "Using Cached Path(s): ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({local, ?MODULE, 'N66831', list})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67884) -> (erlang:get({Target_N67884, '$class'})):put(Target_N67884, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', 'BasicArrayListD':new()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

