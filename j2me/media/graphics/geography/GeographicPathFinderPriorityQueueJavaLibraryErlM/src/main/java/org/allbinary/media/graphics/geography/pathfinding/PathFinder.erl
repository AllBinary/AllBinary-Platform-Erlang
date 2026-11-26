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
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.util.ABHashSet
% import org.allbinary.util.ABPriorityQueue
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('PathFinder').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicPathFinderBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicPathFinderBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
    erlang:put({This, openPriorityQueue}, 'ABPriorityQueue':new()),
    erlang:put({This, closedSet}, 'ABHashSet':new()),
    erlang:put({This, geographicMapInterface}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, costArray}, erlang:get(allbinary_java:static_key('PathFindingNodeCost', 'NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY'))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GeographicPathFinderBase':'$init'(This),
    init_fields(This).


% throws Exception
init(This, GeographicMapInterface) ->
        erlang:put({This, geographicMapInterface}, GeographicMapInterface),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        erlang:put({This, costArray}, array:new((erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer), {default, array:new((erlang:get({TiledLayer, '$class'})):getRows(TiledLayer), {default, undefined})})),
        BasicGeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        erlang:put({local, ?MODULE, 'N66479', node}, undefined),
        SizeX = array:size(erlang:get({This, costArray})),
        SizeY = array:size(array:get(0, erlang:get({This, costArray}))),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                GeographicMapCellType = (erlang:get({GeographicMapInterface, '$class'})):getCellTypeAt(GeographicMapInterface, (erlang:get({BasicGeographicMapCellPositionFactory, '$class'})):getAt(BasicGeographicMapCellPositionFactory, Column, Row)),
                RaceTrackGeographicMapCellType = GeographicMapCellType,
                erlang:put({local, ?MODULE, 'N66479', node}, 'PathFindingNodeCost':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}), (erlang:get({BasicGeographicMapCellPositionFactory, '$class'})):getAt(BasicGeographicMapCellPositionFactory, Column, Row), 'PathFindingNodeCostInfo':new(trunc((erlang:get({RaceTrackGeographicMapCellType, '$class'})):getTravelCost(RaceTrackGeographicMapCellType)), (-1)))),
                erlang:put({This, costArray}, array:set(Column, array:set(Row, erlang:get({local, ?MODULE, 'N66479', node}), array:get(Column, erlang:get({This, costArray}))), erlang:get({This, costArray})))
            end, lists:seq(0, SizeY - 1))
        end, lists:seq(0, SizeX - 1)).

searchTotalPath(This, StartPathFindingNodeList, EndPathFindingNodeList, TotalPaths) when is_integer(TotalPaths) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):search(This, (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, 0), (erlang:get({EndPathFindingNodeList, '$class'})):get(EndPathFindingNodeList, 0))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):put(Target_N67536, erlang:get({CommonStrings, 'EXCEPTION'}), This, "search", E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):getImmutableInstance(Target_N67593) end)(erlang:get({This, basicArrayListUtil}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
searchTotalPath(This, Argument1, Argument2, Argument3) ->
    'GeographicPathFinderBase':searchTotalPath(This, Argument1, Argument2, Argument3).

% throws Exception
searchTotalPathN(This, StartPathFindingNodeList, EndPathFindingNodeList, TotalPaths, MultipassState) when is_integer(TotalPaths) ->
        try
        case (erlang:get({MultipassState, step}) =:= 0) of
            true ->
            erlang:put({MultipassState, step}, erlang:get({MultipassState, step}) + 1);
            false ->
            case (erlang:get({MultipassState, step}) =:= 1) of
            true ->
            (erlang:get({This, '$class'})):searchStart(This, (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, 0), (erlang:get({EndPathFindingNodeList, '$class'})):get(EndPathFindingNodeList, 0), MultipassState);
            false ->
            case (erlang:get({MultipassState, step}) =:= 2) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):searchN(This, (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, 0), (erlang:get({EndPathFindingNodeList, '$class'})):get(EndPathFindingNodeList, 0), MultipassState)});
            false -> ok
        end
        end
        end,
        (fun(Target_N68083) -> (erlang:get({Target_N68083, '$class'})):getImmutableInstance(Target_N68083) end)(erlang:get({This, basicArrayListUtil}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
searchTotalPathN(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicPathFinderBase':searchTotalPathN(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
search(This, StartPathFindingNode, EndPathFindingNode) ->
        List = (erlang:get({This, '$class'})):findPath(This, erlang:get({StartPathFindingNode, geographicMapCellPosition}), erlang:get({EndPathFindingNode, geographicMapCellPosition})),
        PathList = 'BasicArrayListD':new(),
        (erlang:get({PathList, '$class'})):add(PathList, List),
        PathList.

% throws Exception
searchStart(This, StartPathFindingNode, EndPathFindingNode, MultipassState) ->
        (erlang:get({This, '$class'})):findPathStart(This, erlang:get({StartPathFindingNode, geographicMapCellPosition}), erlang:get({EndPathFindingNode, geographicMapCellPosition}), MultipassState).

% throws Exception
searchN(This, StartPathFindingNode, EndPathFindingNode, MultipassState) ->
        try
        List = (erlang:get({This, '$class'})):findPathEnd(This, erlang:get({StartPathFindingNode, geographicMapCellPosition}), erlang:get({EndPathFindingNode, geographicMapCellPosition}), MultipassState),
        case (List =:= undefined) of
            true ->
            throw({'$return', (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):getImmutableInstance(Target_N68803) end)(erlang:get({This, basicArrayListUtil}))});
            false -> ok
        end,
        PathList = 'BasicArrayListD':new(),
        (erlang:get({PathList, '$class'})):add(PathList, List),
        erlang:put({MultipassState, iteration}, 0),
        erlang:put({MultipassState, step}, 0),
        PathList
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
findPath(This, Start, Target) ->
        try
        (fun(Target_N69096) -> (erlang:get({Target_N69096, '$class'})):clear(Target_N69096) end)(erlang:get({This, openPriorityQueue})),
        (fun(Target_N69119) -> (erlang:get({Target_N69119, '$class'})):clear(Target_N69119) end)(erlang:get({This, closedSet})),
        erlang:put({local, ?MODULE, 'N69085', discoveryCalculation}, 0),
        erlang:put({local, ?MODULE, 'N69085', node}, undefined),
        TargetColumn = (erlang:get({Target, '$class'})):getColumn(Target),
        TargetRow = (erlang:get({Target, '$class'})):getRow(Target),
        SizeX = array:size(erlang:get({This, costArray})),
        SizeY = array:size(array:get(0, erlang:get({This, costArray}))),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                erlang:put({local, ?MODULE, 'N69085', discoveryCalculation}, (trunc((fun(Target_N69425) -> (erlang:get({Target_N69425, '$class'})):abs(Target_N69425, (Column - TargetColumn)) end)(erlang:get({This, mathUtil}))) + (fun(Target_N69473) -> (erlang:get({Target_N69473, '$class'})):abs(Target_N69473, (Row - TargetRow)) end)(erlang:get({This, mathUtil})))),
                erlang:put({local, ?MODULE, 'N69085', node}, array:get(Row, array:get(Column, erlang:get({This, costArray})))),
                erlang:put({erlang:get({erlang:get({local, ?MODULE, 'N69085', node}), pathFindingNodeCostInfoP}), totalCostP}, 0),
                erlang:put({erlang:get({erlang:get({local, ?MODULE, 'N69085', node}), pathFindingNodeCostInfoP}), costToEndP}, erlang:get({local, ?MODULE, 'N69085', discoveryCalculation}))
            end, lists:seq(0, SizeY - 1))
        end, lists:seq(0, SizeX - 1)),
        StartNode = array:get((erlang:get({Start, '$class'})):getRow(Start), array:get((erlang:get({Start, '$class'})):getColumn(Start), erlang:get({This, costArray}))),
        (fun(Target_N69869) -> (erlang:get({Target_N69869, '$class'})):add(Target_N69869, StartNode) end)(erlang:get({This, openPriorityQueue})),
        GeographicMapInterface = erlang:get({This, geographicMapInterface}),
        BasicGeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        TargetNode = array:get((erlang:get({Target, '$class'})):getRow(Target), array:get((erlang:get({Target, '$class'})):getColumn(Target), erlang:get({This, costArray}))),
        erlang:put({local, ?MODULE, 'N69085', current}, undefined),
        (fun Loop() ->
            erlang:put({local, ?MODULE, 'N69085', current}, (fun(Target_N70192) -> (erlang:get({Target_N70192, '$class'})):poll(Target_N70192) end)(erlang:get({This, openPriorityQueue}))),
            (fun(Target_N70216) -> (erlang:get({Target_N70216, '$class'})):add(Target_N70216, erlang:get({local, ?MODULE, 'N69085', current})) end)(erlang:get({This, closedSet})),
            case (fun(Target_N70250) -> (erlang:get({Target_N70250, '$class'})):equals(Target_N70250, TargetNode) end)(erlang:get({local, ?MODULE, 'N69085', current})) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):extractPath(This, Start, erlang:get({local, ?MODULE, 'N69085', current}))});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69085', neighbor}, undefined),
            erlang:put({local, ?MODULE, 'N69085', neighborInfo}, undefined),
            erlang:put({local, ?MODULE, 'N69085', calculatedCost}, 0),
            lists:foreach(fun(Column) ->
                lists:foreach(fun(Row) ->
                    try
                    case (((((Column > 0) andalso (Row > 0)) andalso (Column < (erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer))) andalso (Row < (erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer))) andalso (erlang:get({GeographicMapInterface, '$class'})):isOnMap(GeographicMapInterface, (erlang:get({BasicGeographicMapCellPositionFactory, '$class'})):getAt(BasicGeographicMapCellPositionFactory, Column, Row))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N69085', neighbor}, array:get(Row, array:get(Column, erlang:get({This, costArray})))),
                        case (fun(Target_N70641) -> (erlang:get({Target_N70641, '$class'})):contains(Target_N70641, erlang:get({local, ?MODULE, 'N69085', neighbor})) end)(erlang:get({This, closedSet})) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N69085', neighborInfo}, erlang:get({erlang:get({local, ?MODULE, 'N69085', neighbor}), pathFindingNodeCostInfoP})),
                        erlang:put({local, ?MODULE, 'N69085', calculatedCost}, ((erlang:get({erlang:get({local, ?MODULE, 'N69085', neighborInfo}), costToEndP}) + erlang:get({erlang:get({local, ?MODULE, 'N69085', neighborInfo}), costFromStartP})) + erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), pathFindingNodeCostInfoP}), totalCostP}))),
                        case ((erlang:get({local, ?MODULE, 'N69085', calculatedCost}) < erlang:get({erlang:get({local, ?MODULE, 'N69085', neighborInfo}), totalCostP})) orelse (not (fun(Target_N70838) -> (erlang:get({Target_N70838, '$class'})):contains(Target_N70838, erlang:get({local, ?MODULE, 'N69085', neighbor})) end)(erlang:get({This, openPriorityQueue})))) of
                            true ->
                            erlang:put({erlang:get({local, ?MODULE, 'N69085', neighborInfo}), totalCostP}, erlang:get({local, ?MODULE, 'N69085', calculatedCost})),
                            erlang:put({erlang:get({local, ?MODULE, 'N69085', neighbor}), parent}, erlang:get({local, ?MODULE, 'N69085', current})),
                            case (not (fun(Target_N70948) -> (erlang:get({Target_N70948, '$class'})):contains(Target_N70948, erlang:get({local, ?MODULE, 'N69085', neighbor})) end)(erlang:get({This, openPriorityQueue}))) of
                                true ->
                                case (erlang:get({GeographicMapInterface, '$class'})):isOfFourDirections(GeographicMapInterface, erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), geographicMapCellPosition}), erlang:get({erlang:get({local, ?MODULE, 'N69085', neighbor}), geographicMapCellPosition})) of
                                    true ->
                                    (fun(Target_N71046) -> (erlang:get({Target_N71046, '$class'})):add(Target_N71046, erlang:get({local, ?MODULE, 'N69085', neighbor})) end)(erlang:get({This, openPriorityQueue}));
                                    false -> ok
                                end;
                                false -> ok
                            end;
                            false -> ok
                        end;
                        false -> ok
                    end
                    catch throw:'$continue' -> ok end
                end, lists:seq(((fun(Target_N71151) -> (erlang:get({Target_N71151, '$class'})):getRow(Target_N71151) end)(erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), geographicMapCellPosition})) - 1), ((fun(Target_N71107) -> (erlang:get({Target_N71107, '$class'})):getRow(Target_N71107) end)(erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), geographicMapCellPosition})) + 2) - 1))
            end, lists:seq(((fun(Target_N71271) -> (erlang:get({Target_N71271, '$class'})):getColumn(Target_N71271) end)(erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), geographicMapCellPosition})) - 1), ((fun(Target_N71227) -> (erlang:get({Target_N71227, '$class'})):getColumn(Target_N71227) end)(erlang:get({erlang:get({local, ?MODULE, 'N69085', current}), geographicMapCellPosition})) + 2) - 1)),
            case (not (fun(Target_N71335) -> (erlang:get({Target_N71335, '$class'})):isEmpty(Target_N71335) end)(erlang:get({This, openPriorityQueue}))) of true -> Loop(); false -> ok end
        end)(),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
findPathStart(This, Start, Target, MultipassState) ->
        (fun(Target_N71471) -> (erlang:get({Target_N71471, '$class'})):clear(Target_N71471) end)(erlang:get({This, openPriorityQueue})),
        (fun(Target_N71494) -> (erlang:get({Target_N71494, '$class'})):clear(Target_N71494) end)(erlang:get({This, closedSet})),
        erlang:put({local, ?MODULE, 'N71460', discoveryCalculation}, 0),
        erlang:put({local, ?MODULE, 'N71460', node}, undefined),
        TargetColumn = (erlang:get({Target, '$class'})):getColumn(Target),
        TargetRow = (erlang:get({Target, '$class'})):getRow(Target),
        SizeX = array:size(erlang:get({This, costArray})),
        SizeY = array:size(array:get(0, erlang:get({This, costArray}))),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                erlang:put({local, ?MODULE, 'N71460', discoveryCalculation}, (trunc((fun(Target_N71800) -> (erlang:get({Target_N71800, '$class'})):abs(Target_N71800, (Column - TargetColumn)) end)(erlang:get({This, mathUtil}))) + (fun(Target_N71848) -> (erlang:get({Target_N71848, '$class'})):abs(Target_N71848, (Row - TargetRow)) end)(erlang:get({This, mathUtil})))),
                erlang:put({local, ?MODULE, 'N71460', node}, array:get(Row, array:get(Column, erlang:get({This, costArray})))),
                erlang:put({erlang:get({erlang:get({local, ?MODULE, 'N71460', node}), pathFindingNodeCostInfoP}), totalCostP}, 0),
                erlang:put({erlang:get({erlang:get({local, ?MODULE, 'N71460', node}), pathFindingNodeCostInfoP}), costToEndP}, erlang:get({local, ?MODULE, 'N71460', discoveryCalculation}))
            end, lists:seq(0, SizeY - 1))
        end, lists:seq(0, SizeX - 1)),
        StartNode = array:get((erlang:get({Start, '$class'})):getRow(Start), array:get((erlang:get({Start, '$class'})):getColumn(Start), erlang:get({This, costArray}))),
        (fun(Target_N72248) -> (erlang:get({Target_N72248, '$class'})):add(Target_N72248, StartNode) end)(erlang:get({This, openPriorityQueue})),
        erlang:put({MultipassState, step}, erlang:get({MultipassState, step}) + 1).

% throws Exception
findPathEnd(This, Start, Target, MultipassState) ->
        try
        GeographicMapInterface = erlang:get({This, geographicMapInterface}),
        BasicGeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        TargetNode = array:get((erlang:get({Target, '$class'})):getRow(Target), array:get((erlang:get({Target, '$class'})):getColumn(Target), erlang:get({This, costArray}))),
        erlang:put({local, ?MODULE, 'N72411', current}, undefined),
        erlang:put({local, ?MODULE, 'N72411', total}, 0),
        (fun Loop() ->
            erlang:put({local, ?MODULE, 'N72411', current}, (fun(Target_N72738) -> (erlang:get({Target_N72738, '$class'})):poll(Target_N72738) end)(erlang:get({This, openPriorityQueue}))),
            (fun(Target_N72762) -> (erlang:get({Target_N72762, '$class'})):add(Target_N72762, erlang:get({local, ?MODULE, 'N72411', current})) end)(erlang:get({This, closedSet})),
            case (fun(Target_N72796) -> (erlang:get({Target_N72796, '$class'})):equals(Target_N72796, TargetNode) end)(erlang:get({local, ?MODULE, 'N72411', current})) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):extractPath(This, Start, erlang:get({local, ?MODULE, 'N72411', current}))});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N72411', neighbor}, undefined),
            erlang:put({local, ?MODULE, 'N72411', neighborInfo}, undefined),
            erlang:put({local, ?MODULE, 'N72411', calculatedCost}, 0),
            lists:foreach(fun(Column) ->
                lists:foreach(fun(Row) ->
                    try
                    case (((((Column > 0) andalso (Row > 0)) andalso (Column < (erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer))) andalso (Row < (erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer))) andalso (erlang:get({GeographicMapInterface, '$class'})):isOnMap(GeographicMapInterface, (erlang:get({BasicGeographicMapCellPositionFactory, '$class'})):getAt(BasicGeographicMapCellPositionFactory, Column, Row))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N72411', neighbor}, array:get(Row, array:get(Column, erlang:get({This, costArray})))),
                        case (fun(Target_N73187) -> (erlang:get({Target_N73187, '$class'})):contains(Target_N73187, erlang:get({local, ?MODULE, 'N72411', neighbor})) end)(erlang:get({This, closedSet})) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N72411', neighborInfo}, erlang:get({erlang:get({local, ?MODULE, 'N72411', neighbor}), pathFindingNodeCostInfoP})),
                        erlang:put({local, ?MODULE, 'N72411', calculatedCost}, ((erlang:get({erlang:get({local, ?MODULE, 'N72411', neighborInfo}), costToEndP}) + erlang:get({erlang:get({local, ?MODULE, 'N72411', neighborInfo}), costFromStartP})) + erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), pathFindingNodeCostInfoP}), totalCostP}))),
                        case ((erlang:get({local, ?MODULE, 'N72411', calculatedCost}) < erlang:get({erlang:get({local, ?MODULE, 'N72411', neighborInfo}), totalCostP})) orelse (not (fun(Target_N73384) -> (erlang:get({Target_N73384, '$class'})):contains(Target_N73384, erlang:get({local, ?MODULE, 'N72411', neighbor})) end)(erlang:get({This, openPriorityQueue})))) of
                            true ->
                            erlang:put({erlang:get({local, ?MODULE, 'N72411', neighborInfo}), totalCostP}, erlang:get({local, ?MODULE, 'N72411', calculatedCost})),
                            erlang:put({erlang:get({local, ?MODULE, 'N72411', neighbor}), parent}, erlang:get({local, ?MODULE, 'N72411', current})),
                            case (not (fun(Target_N73494) -> (erlang:get({Target_N73494, '$class'})):contains(Target_N73494, erlang:get({local, ?MODULE, 'N72411', neighbor})) end)(erlang:get({This, openPriorityQueue}))) of
                                true ->
                                case (erlang:get({GeographicMapInterface, '$class'})):isOfFourDirections(GeographicMapInterface, erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), geographicMapCellPosition}), erlang:get({erlang:get({local, ?MODULE, 'N72411', neighbor}), geographicMapCellPosition})) of
                                    true ->
                                    (fun(Target_N73592) -> (erlang:get({Target_N73592, '$class'})):add(Target_N73592, erlang:get({local, ?MODULE, 'N72411', neighbor})) end)(erlang:get({This, openPriorityQueue}));
                                    false -> ok
                                end;
                                false -> ok
                            end;
                            false -> ok
                        end;
                        false -> ok
                    end
                    catch throw:'$continue' -> ok end
                end, lists:seq(((fun(Target_N73697) -> (erlang:get({Target_N73697, '$class'})):getRow(Target_N73697) end)(erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), geographicMapCellPosition})) - 1), ((fun(Target_N73653) -> (erlang:get({Target_N73653, '$class'})):getRow(Target_N73653) end)(erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), geographicMapCellPosition})) + 2) - 1))
            end, lists:seq(((fun(Target_N73817) -> (erlang:get({Target_N73817, '$class'})):getColumn(Target_N73817) end)(erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), geographicMapCellPosition})) - 1), ((fun(Target_N73773) -> (erlang:get({Target_N73773, '$class'})):getColumn(Target_N73773) end)(erlang:get({erlang:get({local, ?MODULE, 'N72411', current}), geographicMapCellPosition})) + 2) - 1)),
            erlang:put({local, ?MODULE, 'N72411', total}, erlang:get({local, ?MODULE, 'N72411', total}) + 1),
            case (erlang:get({local, ?MODULE, 'N72411', total}) > 10) of
                true ->
                throw({'$return', (fun(Target_N73920) -> (erlang:get({Target_N73920, '$class'})):getImmutableInstance(Target_N73920) end)(erlang:get({This, basicArrayListUtil}))});
                false -> ok
            end,
            case (not (fun(Target_N73949) -> (erlang:get({Target_N73949, '$class'})):isEmpty(Target_N73949) end)(erlang:get({This, openPriorityQueue}))) of true -> Loop(); false -> ok end
        end)(),
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

extractPath(This, Start, Current) ->
        erlang:put({local, ?MODULE, 'N74098', current}, Current),
        Path = 'BasicArrayListD':new(),
        (fun Loop() -> case (erlang:get({erlang:get({local, ?MODULE, 'N74098', current}), parent}) =/= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of true ->
            (erlang:get({Path, '$class'})):add(Path, erlang:get({erlang:get({local, ?MODULE, 'N74098', current}), geographicMapCellPosition})),
            erlang:put({local, ?MODULE, 'N74098', current}, erlang:get({erlang:get({local, ?MODULE, 'N74098', current}), parent})),
            Loop();
        false -> ok end end)(),
        (erlang:get({Path, '$class'})):add(Path, Start),
        (fun(Target_N74326) -> (erlang:get({Target_N74326, '$class'})):reverse(Target_N74326, Path) end)(erlang:get({This, basicArrayListUtil})),
        Path.

