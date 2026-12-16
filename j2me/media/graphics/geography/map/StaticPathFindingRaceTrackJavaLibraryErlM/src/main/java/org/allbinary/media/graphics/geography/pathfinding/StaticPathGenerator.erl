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
% import org.allbinary.media.graphics.geography.map.GeographicMapPathData
% import org.allbinary.util.BasicArrayListUtil

-module('StaticPathGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PathGeneratorInterface
-allbinary_implements(['PathGeneratorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'basicArrayListUtil_pStaticPathGenerator'}, 'BasicArrayListUtil':getInstance()),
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
        erlang:put({local, ?MODULE, 'N66349', basicGeographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N66349', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66349', basicGeographicMapCellPosition}, (erlang:get({PathList, '$class'})):get(PathList, Index)),
            erlang:put({local, ?MODULE, 'N66349', geographicMapCellPosition}, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (fun(Target_N66599) -> (erlang:get({Target_N66599, '$class'})):getColumn(Target_N66599) end)(erlang:get({local, ?MODULE, 'N66349', basicGeographicMapCellPosition})), (fun(Target_N66615) -> (erlang:get({Target_N66615, '$class'})):getRow(Target_N66615) end)(erlang:get({local, ?MODULE, 'N66349', basicGeographicMapCellPosition})))),
            (erlang:get({List, '$class'})):add(List, erlang:get({local, ?MODULE, 'N66349', geographicMapCellPosition}))
        end, allbinary_java:seq(0, Size - 1)),
        List.

% throws Exception
createList(This, GeographicMapInterface, GeographicMapCellHistory, PathFindingInfo, TotalPaths) when is_integer(TotalPaths) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            PathCacheFactory = 'PathCacheFactory':getInstance(),
            MapIdInteger = (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):getDataId(Target_N66966) end)((erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface)),
            erlang:put({local, ?MODULE, 'N66832', list}, (erlang:get({PathCacheFactory, '$class'})):getOrCreate(PathCacheFactory, MapIdInteger)),
            case (erlang:get({local, ?MODULE, 'N66832', list}) =:= (fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):getImmutableInstance(Target_N67075) end)(erlang:get({This, 'basicArrayListUtil_pStaticPathGenerator'}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66832', list}, 'BasicArrayListD':new()),
                SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
                GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
                Id = (erlang:get({'GeographicMapPathData':getInstance(), 'OFFSET'}) + (erlang:get({MapIdInteger, '$class'})):intValue(MapIdInteger)),
                BasicList = (erlang:get({PathCacheFactory, '$class'})):getOrCreate(PathCacheFactory, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id)),
                Size = (erlang:get({BasicList, '$class'})):size(BasicList),
                erlang:put({local, ?MODULE, 'N66832', pathList}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N66832', pathList}, (erlang:get({This, '$class'})):getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(This, GeographicMapCellPositionFactory, (erlang:get({BasicList, '$class'})):get(BasicList, Index))),
                    (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):add(Target_N67547, erlang:get({local, ?MODULE, 'N66832', pathList})) end)(erlang:get({local, ?MODULE, 'N66832', list}))
                end, allbinary_java:seq(0, Size - 1)),
                (erlang:get({PathCacheFactory, '$class'})):add(PathCacheFactory, MapIdInteger, erlang:get({local, ?MODULE, 'N66832', list})),
                (erlang:get({PathCacheFactory, '$class'})):remove(PathCacheFactory, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id));
                false -> ok
            end,
            (fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):putF(Target_N67736, (fun(Target_N67756) -> (erlang:get({Target_N67756, '$class'})):toString(Target_N67756) end)((fun(Target_N67763) -> (erlang:get({Target_N67763, '$class'})):append(Target_N67763, (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):toString(Target_N67799, erlang:get({local, ?MODULE, 'N66832', list})) end)('StringUtil':getInstance())) end)((fun(Target_N67770) -> (erlang:get({Target_N67770, '$class'})):append(Target_N67770, "Using Cached Path(s): ") end)('StringMaker':new()))), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({local, ?MODULE, 'N66832', list})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67886) -> (erlang:get({Target_N67886, '$class'})):put(Target_N67886, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', 'BasicArrayListD':new()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

