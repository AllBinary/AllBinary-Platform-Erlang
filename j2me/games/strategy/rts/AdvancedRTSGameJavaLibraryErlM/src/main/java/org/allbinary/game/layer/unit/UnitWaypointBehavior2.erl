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
% package org.allbinary.game.layer.unit
% import org.allbinary.J2MEUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.SteeringVisitor
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.MultipassWaypointPathRunnable
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.WaypointPathRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.WaypointPathRunnableBase
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.waypoint.WaypointBase
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.thread.ThreadPool
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.layer.unit.UnitWaypointBehavior
% import org.allbinary.game.layer.unit.UnitWaypointStrings
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.game.layer.unit.UnitWaypointBehavior2.BuildingSteeringVisitor

-module('UnitWaypointBehavior2').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['UnitWaypointBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UnitWaypointBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, runningWaypointPathList}, 'BasicArrayListD':new()),
    erlang:put({?MODULE, 'TARGET_DISTANCE'}, "Target Distance"),
    erlang:put({?MODULE, 'TARGET_LAYER'}, "Target Layer"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, unitWaypointStrings}, 'UnitWaypointStrings':getInstance()),
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, layerDistanceUtil}, 'LayerDistanceUtil':getInstance()),
    erlang:put({This, pathFindingThreadPool}, 'PathFindingThreadPool':getInstance()),
    allbinary_java:init_field(This, progressTimeDelayHelper, undefined),
    allbinary_java:init_field(This, wanderPathsList, undefined),
    allbinary_java:init_field(This, waypointPathRunnable, undefined),
    erlang:put({This, sensorRange}, 0),
    erlang:put({This, closeRange}, 0),
    erlang:put({This, nextUnvisitedPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, afterNextUnvisitedPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, waitingOnTargetPath, false),
    allbinary_java:init_field(This, waitingOnWaypointPath, false),
    erlang:put({This, targetWithoutCachedPathLayerInterface}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    erlang:put({This, buildingSteeringVisitor}, 'BuildingSteeringVisitor':new(This)),
    ok.


new(OwnerAdvancedRTSGameLayer, FakeWaypoint) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint),
    This.

'$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint) ->
        'UnitWaypointBehavior':'$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint),
        init_fields(This),
        erlang:put({This, progressTimeDelayHelper}, 'TimeDelayHelper':new(5000)),
        erlang:put({This, wanderPathsList}, 'BasicArrayListD':new()),
        Features = 'Features':getInstance(),
        erlang:put({This, waypointPathRunnable}, case 'J2MEUtil':isHTML() of true -> 'MultipassWaypointPathRunnable':new(); false -> 'WaypointPathRunnable':new() end).

initRange(This, WeaponRange) when is_integer(WeaponRange) ->
        'UnitWaypointBehavior':initRange(This, WeaponRange),
        erlang:put({This, closeRange}, WeaponRange),
        erlang:put({This, sensorRange}, (WeaponRange * 4)),
        (fun(Target_N67531) -> (erlang:get({Target_N67531, '$class'})):initRange(Target_N67531, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({This, closeRange}), erlang:get({This, sensorRange})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
initRange(This, Argument1) ->
    'UnitWaypointBehavior':initRange(This, Argument1).

getNextUnvisitedPathGeographicMapCellPosition(This) ->
        erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}).

isRunning(This) ->
        try
        case (fun(Target_N67706) -> (erlang:get({Target_N67706, '$class'})):isRunning(Target_N67706) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        try
        case (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):isRunning(Target_N67796) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            case (erlang:get({This, waypointPathsListP}) =/= erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', runningWaypointPathList))) of
                true ->
                (fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):setRunning(Target_N67873, false) end)(erlang:get({This, waypointPathRunnable})),
                case erlang:get({This, waitingOnTargetPath}) of
                    true ->
                    (erlang:get({This, '$class'})):setTargetPath(This);
                    false ->
                    case erlang:get({This, waitingOnWaypointPath}) of
                    true ->
                    (erlang:get({This, '$class'})):setWaypointPath(This, (fun(Target_N67981) -> (erlang:get({Target_N67981, '$class'})):getTargetLayer(Target_N67981) end)(erlang:get({This, waypointPathRunnable})));
                    false ->
                    erlang:error({'Exception', "Should not happen"})
                end
                end;
                false ->
                throw({'$return', ok})
            end;
            false -> ok
        end,
        (erlang:get({This, '$class'})):processTargetList(This),
        case (not (fun(Target_N68074) -> (erlang:get({Target_N68074, '$class'})):isRunning(Target_N68074) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):processWaypoint(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):isRunning(Target_N68134) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):processTargeting(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68194) -> (erlang:get({Target_N68194, '$class'})):isRunning(Target_N68194) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):teleportIfNoProgress(This);
            false ->
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
onEnemyMovement(This, LayerInterface) ->
        AnotherTargetDistance = (fun(Target_N68336) -> (erlang:get({Target_N68336, '$class'})):getDistance(Target_N68336, erlang:get({This, associatedAdvancedRTSGameLayer}), LayerInterface) end)(erlang:get({This, layerDistanceUtil})),
        case (LayerInterface =:= erlang:get({This, currentTargetLayerInterfaceP})) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance);
            false ->
            (erlang:get({This, '$class'})):processPossibleTarget(This, LayerInterface, AnotherTargetDistance)
        end.

% throws Exception
processPossibleTarget(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        IsShorterThanCurrentTargetDistance = ((erlang:get({This, '$class'})):getCurrentTargetDistance(This) > AnotherTargetDistance),
        IsCurrentTargetDestroyed = ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):isDestroyed(Target_N68653) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
        (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):processPossibleTarget(Target_N68688, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance, IsShorterThanCurrentTargetDistance, IsCurrentTargetDestroyed) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        case (((erlang:get({This, '$class'})):isWaypointListEmptyOrOnlyTargets(This) andalso (erlang:get({This, '$class'})):isInSensorRange(This, LayerInterface, AnotherTargetDistance)) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N69037) -> (erlang:get({Target_N69037, '$class'})):processSetTarget(Target_N69037, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):setTarget(This, LayerInterface, AnotherTargetDistance);
            false ->
            case ((erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N68927) -> (erlang:get({Target_N68927, '$class'})):processPossibleTargetCloser(Target_N68927, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):setTarget(This, LayerInterface, AnotherTargetDistance);
            false -> ok
        end
        end;
processPossibleTarget(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':processPossibleTarget(This, Argument1, Argument2).

% throws Exception
teleportIfNoProgress(This) ->
        case ((erlang:get({This, '$class'})):isTrackingWaypoint(This) orelse (fun(Target_N69236) -> (erlang:get({Target_N69236, '$class'})):isDestroyed(Target_N69236) end)((fun(Target_N69243) -> (erlang:get({Target_N69243, '$class'})):getParentLayer(Target_N69243) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) of
            true ->
            case ((fun(Target_N69276) -> (erlang:get({Target_N69276, '$class'})):isTimeTNT(Target_N69276) end)(erlang:get({This, progressTimeDelayHelper})) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}) =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))) of
                true ->
                (fun(Target_N69336) -> (erlang:get({Target_N69336, '$class'})):teleportTo(Target_N69336, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end,
            case (fun(Target_N69380) -> (erlang:get({Target_N69380, '$class'})):isTimeTNT(Target_N69380) end)((erlang:get({This, '$class'})):getCompleteTimeDelayHelper(This)) of
                true ->
                GeographicMapCellPosition = (fun(Target_N69425) -> (erlang:get({Target_N69425, '$class'})):get(Target_N69425, ((fun(Target_N69457) -> (erlang:get({Target_N69457, '$class'})):getSize(Target_N69457) end)(erlang:get({This, currentGeographicMapCellHistoryP})) - 1)) end)((fun(Target_N69432) -> (erlang:get({Target_N69432, '$class'})):getTracked(Target_N69432) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
                (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):teleportTo(Target_N69511, GeographicMapCellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
setTarget(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        (fun(Target_N69591) -> (erlang:get({Target_N69591, '$class'})):setTarget(Target_N69591, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N69655) -> (erlang:get({Target_N69655, '$class'})):update(Target_N69655, erlang:get({erlang:get({This, unitWaypointStrings}), 'TARGET'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N69662) -> (erlang:get({Target_N69662, '$class'})):getCaptionAnimationHelper(Target_N69662) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N69732) -> (erlang:get({Target_N69732, '$class'})):setLoad(Target_N69732, 0) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, LayerInterface),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        (fun(Target_N69844) -> (erlang:get({Target_N69844, '$class'})):clear(Target_N69844) end)(erlang:get({This, targetList})),
        case ((not (erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance)) andalso (erlang:get({This, '$class'})):canInsertWaypoint(This, 0, erlang:get({This, currentTargetLayerInterfaceP}))) of
            true ->
            GeographicMapCellPosition = (fun(Target_N69963) -> (erlang:get({Target_N69963, '$class'})):getCurrentGeographicMapCellPosition(Target_N69963) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
            PathFindingLayerInterface = (erlang:get({This, currentTargetLayerInterfaceP})),
            Waypoint = (fun(Target_N70077) -> (erlang:get({Target_N70077, '$class'})):getWaypoint(Target_N70077) end)((erlang:get({PathFindingLayerInterface, '$class'})):getWaypointBehavior(PathFindingLayerInterface)),
            List = (erlang:get({Waypoint, '$class'})):getPathsListFromCacheOnly(Waypoint, GeographicMapCellPosition),
            (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
            case (erlang:get({This, waypointPathsListP}) =:= undefined) of
                true ->
                erlang:put({This, targetWithoutCachedPathLayerInterface}, erlang:get({This, currentTargetLayerInterfaceP}));
                false ->
                case ((fun(Target_N70241) -> (erlang:get({Target_N70241, '$class'})):size(Target_N70241) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
                true ->
                (erlang:get({This, '$class'})):setTargetPath(This);
                false -> ok
            end
            end;
            false -> ok
        end;
setTarget(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':setTarget(This, Argument1, Argument2).

% throws Exception
setTargetPath(This) ->
        try
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            case (fun(Target_N70456) -> (erlang:get({Target_N70456, '$class'})):isDestroyed(Target_N70456) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N70483) -> (erlang:get({Target_N70483, '$class'})):setTargetPath(Target_N70483, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                (fun(Target_N70528) -> (erlang:get({Target_N70528, '$class'})):update(Target_N70528, erlang:get({erlang:get({This, unitWaypointStrings}), 'KILL'}), erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'})) end)((fun(Target_N70535) -> (erlang:get({Target_N70535, '$class'})):getCaptionAnimationHelper(Target_N70535) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, currentTargetLayerInterfaceP}) =:= (fun(Target_N70636) -> (erlang:get({Target_N70636, '$class'})):getTargetLayer(Target_N70636) end)(erlang:get({This, waypointPathRunnable}))) of
                true ->
                (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):setTargetPathIgnoreNewPath(Target_N70664, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                (erlang:get({This, '$class'})):insertWaypoint(This, 0, erlang:get({This, currentTargetLayerInterfaceP})),
                (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, waypointPathsListP}));
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList) ->
        (erlang:get({This, '$class'})):setCurrentPathGeographicMapCellPosition(This, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        erlang:put({This, nextUnvisitedPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        'UnitWaypointBehavior':setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList).

% throws Exception
processWaypoint(This) ->
        try
        Size = (fun(Target_N71005) -> (erlang:get({Target_N71005, '$class'})):size(Target_N71005) end)(erlang:get({This, targetList})),
        case (Size > 0) of
            true ->
            TargetLayer = (fun(Target_N71082) -> (erlang:get({Target_N71082, '$class'})):get(Target_N71082, 0) end)(erlang:get({This, targetList})),
            (fun(Target_N71136) -> (erlang:get({Target_N71136, '$class'})):processWaypoint(Target_N71136, erlang:get({This, associatedAdvancedRTSGameLayer}), This, TargetLayer, Size) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            case (erlang:get({TargetLayer, '$class'})):isDestroyed(TargetLayer) of
                true ->
                (fun(Target_N72096) -> (erlang:get({Target_N72096, '$class'})):update(Target_N72096, erlang:get({erlang:get({This, unitWaypointStrings}), 'WAYPOINT_DESTROYED_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N72103) -> (erlang:get({Target_N72103, '$class'})):getCaptionAnimationHelper(Target_N72103) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):removeWaypoint(This, TargetLayer, erlang:get({erlang:get({This, unitWaypointStrings}), 'WAYPOINT_DESTROYED'}));
                false ->
                GeographicMapCellPosition = (fun(Target_N71243) -> (erlang:get({Target_N71243, '$class'})):getCurrentGeographicMapCellPosition(Target_N71243) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
                case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                    true ->
                    (fun(Target_N71642) -> (erlang:get({Target_N71642, '$class'})):processWaypointTracked(Target_N71642, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                    case (erlang:get({This, '$class'})):visitIfAtMidPoint(This, GeographicMapCellPosition) of
                        true ->
                        (fun(Target_N71720) -> (erlang:get({Target_N71720, '$class'})):processWaypointTrackedVisit(Target_N71720, erlang:get({This, associatedAdvancedRTSGameLayer}), GeographicMapCellPosition) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
                        false -> ok
                    end,
                    case ((fun(Target_N71780) -> (erlang:get({Target_N71780, '$class'})):isAllVisited2(Target_N71780) end)(erlang:get({This, currentGeographicMapCellHistoryP})) andalso (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
                        true ->
                        OldWaypointLayer = erlang:get({This, currentTargetLayerInterfaceP}),
                        (fun(Target_N71897) -> (erlang:get({Target_N71897, '$class'})):visit(Target_N71897, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N71904) -> (erlang:get({Target_N71904, '$class'})):getWaypoint(Target_N71904) end)((erlang:get({OldWaypointLayer, '$class'})):getWaypointBehavior(OldWaypointLayer))),
                        (fun(Target_N71951) -> (erlang:get({Target_N71951, '$class'})):update(Target_N71951, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALL_VISITED_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N71958) -> (erlang:get({Target_N71958, '$class'})):getCaptionAnimationHelper(Target_N71958) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                        (erlang:get({This, '$class'})):removeWaypoint(This, erlang:get({This, currentTargetLayerInterfaceP}), erlang:get({erlang:get({This, unitWaypointStrings}), 'ALL_VISITED'}));
                        false -> ok
                    end;
                    false ->
                    case ((erlang:get({This, currentTargetLayerInterfaceP}) =:= undefined) orelse erlang:get({This, waypointOverridesAttacking})) of
                    true ->
                    List = (fun(Target_N71353) -> (erlang:get({Target_N71353, '$class'})):getPathsListFromCacheOnly(Target_N71353, GeographicMapCellPosition) end)((fun(Target_N71360) -> (erlang:get({Target_N71360, '$class'})):getWaypoint(Target_N71360) end)((erlang:get({TargetLayer, '$class'})):getWaypointBehavior(TargetLayer))),
                    (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
                    case (erlang:get({This, waypointPathsListP}) =:= undefined) of
                        true ->
                        erlang:put({This, waitingOnWaypointPath}, true),
                        (fun(Target_N71496) -> (erlang:get({Target_N71496, '$class'})):update(Target_N71496, erlang:get({erlang:get({This, unitWaypointStrings}), 'THINKING'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N71503) -> (erlang:get({Target_N71503, '$class'})):getCaptionAnimationHelper(Target_N71503) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                        (erlang:get({This, '$class'})):runWaypointPathTask(This, TargetLayer),
                        throw({'$return', ok});
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):setWaypointPath(This, TargetLayer);
                    false -> ok
                end
                end
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
wander(This) ->
        case (fun(Target_N72259) -> (erlang:get({Target_N72259, '$class'})):isAllVisited2(Target_N72259) end)(erlang:get({This, currentGeographicMapCellHistoryP})) of
            true ->
            (fun(Target_N72286) -> (erlang:get({Target_N72286, '$class'})):wander(Target_N72286, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (fun(Target_N72331) -> (erlang:get({Target_N72331, '$class'})):update(Target_N72331, erlang:get({erlang:get({This, unitWaypointStrings}), 'WANDERING'}), erlang:get({erlang:get({This, basicColorFactory}), 'RED'})) end)((fun(Target_N72338) -> (erlang:get({Target_N72338, '$class'})):getCaptionAnimationHelper(Target_N72338) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (fun(Target_N72403) -> (erlang:get({Target_N72403, '$class'})):clear(Target_N72403) end)(erlang:get({This, wanderPathsList})),
            (fun(Target_N72426) -> (erlang:get({Target_N72426, '$class'})):add(Target_N72426, (fun(Target_N72446) -> (erlang:get({Target_N72446, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N72446) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)(erlang:get({This, wanderPathsList})),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, wanderPathsList}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):visitIfAtMidPoint(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
        (fun(Target_N72547) -> (erlang:get({Target_N72547, '$class'})):trackTo(Target_N72547, erlang:get({erlang:get({This, unitWaypointStrings}), 'NEXT_PATH_NODE'})) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).

visitIfAtMidPoint(This, GeographicMapCellPosition) ->
        try
        UnitLayer = erlang:get({This, associatedAdvancedRTSGameLayer}),
        case ((GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}) =:= GeographicMapCellPosition)) of
            true ->
            Point = (erlang:get({GeographicMapCellPosition, '$class'})):getMidPoint(GeographicMapCellPosition),
            AfterNextPoint = (fun(Target_N72804) -> (erlang:get({Target_N72804, '$class'})):getMidPoint(Target_N72804) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition})),
            erlang:put({local, ?MODULE, 'N72617', beyondMidPoint}, true),
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) =:= (fun(Target_N72889) -> (erlang:get({Target_N72889, '$class'})):getColumn(Target_N72889) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getX(Point) < (erlang:get({AfterNextPoint, '$class'})):getX(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) < (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72617', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) > (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72617', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) =:= (fun(Target_N73171) -> (erlang:get({Target_N73171, '$class'})):getRow(Target_N73171) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getY(Point) < (erlang:get({AfterNextPoint, '$class'})):getY(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) < (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72617', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) > (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72617', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case erlang:get({local, ?MODULE, 'N72617', beyondMidPoint}) of
                true ->
                throw({'$return', (fun(Target_N73449) -> (erlang:get({Target_N73449, '$class'})):visit(Target_N73449, GeographicMapCellPosition) end)(erlang:get({This, currentGeographicMapCellHistoryP}))});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processTargetList(This) ->
        erlang:put({This, targetWithoutCachedPathLayerInterface}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
        lists:foreach(fun(Index) ->
            LayerInterface = (fun(Target_N73612) -> (erlang:get({Target_N73612, '$class'})):get(Target_N73612, Index) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)),
            case (erlang:get({LayerInterface, '$class'})):isDestroyed(LayerInterface) of
                true ->
                (fun(Target_N73727) -> (erlang:get({Target_N73727, '$class'})):remove(Target_N73727, LayerInterface) end)((erlang:get({This, '$class'})):getPossibleTargetList(This));
                false ->
                (erlang:get({This, '$class'})):onEnemyMovement(This, LayerInterface)
            end
        end, lists:seq(((fun(Target_N73798) -> (erlang:get({Target_N73798, '$class'})):size(Target_N73798) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)) - 1), 0, -1)),
        case (erlang:get({This, targetWithoutCachedPathLayerInterface}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, waitingOnTargetPath}, true),
            (fun(Target_N73918) -> (erlang:get({Target_N73918, '$class'})):update(Target_N73918, erlang:get({erlang:get({This, unitWaypointStrings}), 'THINKING_ABOUT_TARGET'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N73925) -> (erlang:get({Target_N73925, '$class'})):getCaptionAnimationHelper(Target_N73925) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):runWaypointPathTask(This, erlang:get({This, currentTargetLayerInterfaceP}));
            false -> ok
        end,
        (fun(Target_N74038) -> (erlang:get({Target_N74038, '$class'})):clear(Target_N74038) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)).

% throws Exception
processTargeting(This) ->
        try
        case ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (((erlang:get({This, '$class'})):isInSensorRange(This, erlang:get({This, currentTargetLayerInterfaceP}), (erlang:get({This, '$class'})):getCurrentTargetDistance(This)) orelse (erlang:get({This, '$class'})):isTrackingWaypoint(This)))) of
            true ->
            case (fun(Target_N74398) -> (erlang:get({Target_N74398, '$class'})):isDestroyed(Target_N74398) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N74425) -> (erlang:get({Target_N74425, '$class'})):targetDestroyed(Target_N74425, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                (fun(Target_N74470) -> (erlang:get({Target_N74470, '$class'})):update(Target_N74470, erlang:get({erlang:get({This, unitWaypointStrings}), 'KILL'}), erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'})) end)((fun(Target_N74477) -> (erlang:get({Target_N74477, '$class'})):getCaptionAnimationHelper(Target_N74477) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N74090', dx}, 0),
            erlang:put({local, ?MODULE, 'N74090', dy}, 0),
            case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                true ->
                (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
                Point = (fun(Target_N74974) -> (erlang:get({Target_N74974, '$class'})):getMidPoint(Target_N74974) end)(erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})),
                erlang:put({local, ?MODULE, 'N74090', dx}, (((fun(Target_N75032) -> (erlang:get({Target_N75032, '$class'})):getXP(Target_N75032) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N75051) -> (erlang:get({Target_N75051, '$class'})):getHalfWidth(Target_N75051) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) - (erlang:get({Point, '$class'})):getX(Point))),
                erlang:put({local, ?MODULE, 'N74090', dy}, (((fun(Target_N75113) -> (erlang:get({Target_N75113, '$class'})):getYP(Target_N75113) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N75132) -> (erlang:get({Target_N75132, '$class'})):getHalfHeight(Target_N75132) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) - (erlang:get({Point, '$class'})):getY(Point))),
                (fun(Target_N75174) -> (erlang:get({Target_N75174, '$class'})):processTargeting(Target_N75174, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N74090', dx}), erlang:get({local, ?MODULE, 'N74090', dy})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
                false ->
                (fun(Target_N74644) -> (erlang:get({Target_N74644, '$class'})):processTargetingNonWayPoint(Target_N74644, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N74090', dx}), erlang:get({local, ?MODULE, 'N74090', dy})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                erlang:put({local, ?MODULE, 'N74090', dx}, ((((fun(Target_N74728) -> (erlang:get({Target_N74728, '$class'})):getXP(Target_N74728) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N74747) -> (erlang:get({Target_N74747, '$class'})):getHalfWidth(Target_N74747) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) - (((fun(Target_N74775) -> (erlang:get({Target_N74775, '$class'})):getXP(Target_N74775) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N74794) -> (erlang:get({Target_N74794, '$class'})):getHalfWidth(Target_N74794) end)(erlang:get({This, currentTargetLayerInterfaceP})))))),
                erlang:put({local, ?MODULE, 'N74090', dy}, ((((fun(Target_N74844) -> (erlang:get({Target_N74844, '$class'})):getYP(Target_N74844) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N74863) -> (erlang:get({Target_N74863, '$class'})):getHalfHeight(Target_N74863) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) - (((fun(Target_N74891) -> (erlang:get({Target_N74891, '$class'})):getYP(Target_N74891) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N74910) -> (erlang:get({Target_N74910, '$class'})):getHalfHeight(Target_N74910) end)(erlang:get({This, currentTargetLayerInterfaceP}))))))
            end,
            (fun(Target_N75238) -> (erlang:get({Target_N75238, '$class'})):trackToDXY(Target_N75238, erlang:get({local, ?MODULE, 'N74090', dx}), erlang:get({local, ?MODULE, 'N74090', dy})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
            false ->
            case (fun(Target_N74202) -> (erlang:get({Target_N74202, '$class'})):isDestroyed(Target_N74202) end)((fun(Target_N74209) -> (erlang:get({Target_N74209, '$class'})):getParentLayer(Target_N74209) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) of
                true ->
                (erlang:get({This, '$class'})):wander(This);
                false ->
                case erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), showMoreCaptionStates}) of
                    true ->
                    (fun(Target_N74264) -> (erlang:get({Target_N74264, '$class'})):update(Target_N74264, erlang:get({erlang:get({This, unitWaypointStrings}), 'STOP'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N74271) -> (erlang:get({Target_N74271, '$class'})):getCaptionAnimationHelper(Target_N74271) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                    false -> ok
                end,
                (fun(Target_N74339) -> (erlang:get({Target_N74339, '$class'})):allStop(Target_N74339) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateCurrentPathGeographicMapCellPosition(This) ->
        (erlang:get({This, '$class'})):setLastPathGeographicMapCellPosition(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):setCurrentPathGeographicMapCellPosition(This, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})),
        erlang:put({This, nextUnvisitedPathGeographicMapCellPosition}, (fun(Target_N75392) -> (erlang:get({Target_N75392, '$class'})):getFirstUnvisited(Target_N75392) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        erlang:put({This, afterNextUnvisitedPathGeographicMapCellPosition}, (fun(Target_N75431) -> (erlang:get({Target_N75431, '$class'})):getAfterIfNotLast(Target_N75431, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        case ((erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This) =/= erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) of
            true ->
            (fun(Target_N75504) -> (erlang:get({Target_N75504, '$class'})):setStartTimeTNT(Target_N75504) end)(erlang:get({This, progressTimeDelayHelper}));
            false -> ok
        end.

% throws Exception
setWaypointPath(This, WaypointLayer) ->
        case ((fun(Target_N75559) -> (erlang:get({Target_N75559, '$class'})):size(Target_N75559) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, WaypointLayer),
            MAX = 'Integer':'MAX_VALUE'(),
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, MAX),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, waypointPathsListP}));
            false ->
            (fun(Target_N75591) -> (erlang:get({Target_N75591, '$class'})):visit(Target_N75591, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N75598) -> (erlang:get({Target_N75598, '$class'})):getWaypoint(Target_N75598) end)((erlang:get({WaypointLayer, '$class'})):getWaypointBehavior(WaypointLayer))),
            (fun(Target_N75645) -> (erlang:get({Target_N75645, '$class'})):update(Target_N75645, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALREADY_THERE_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N75652) -> (erlang:get({Target_N75652, '$class'})):getCaptionAnimationHelper(Target_N75652) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):removeWaypoint(This, WaypointLayer, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALREADY_THERE'}))
        end.

% throws Exception
runWaypointPathTask(This, WaypointLayer) ->
        (erlang:get({This, '$class'})):setWaypointPathsList(This, erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', runningWaypointPathList))),
        case (fun(Target_N76046) -> (erlang:get({Target_N76046, '$class'})):isRunning(Target_N76046) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            erlang:error({'Exception', "Should never be running here"});
            false -> ok
        end,
        (fun(Target_N76099) -> (erlang:get({Target_N76099, '$class'})):setRunning(Target_N76099, true) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76129) -> (erlang:get({Target_N76129, '$class'})):setUnitLayer(Target_N76129, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76166) -> (erlang:get({Target_N76166, '$class'})):setTargetLayer(Target_N76166, WaypointLayer) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76200) -> (erlang:get({Target_N76200, '$class'})):runTask(Target_N76200, erlang:get({This, waypointPathRunnable})) end)(erlang:get({This, pathFindingThreadPool})).

% throws Exception
removeWaypoint(This, WaypointLayer, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        (fun(Target_N76300) -> (erlang:get({Target_N76300, '$class'})):removeWaypoint(Target_N76300, erlang:get({This, associatedAdvancedRTSGameLayer}), This, WaypointLayer, Reason) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N76364) -> (erlang:get({Target_N76364, '$class'})):remove(Target_N76364, WaypointLayer) end)(erlang:get({This, targetList})),
        (fun(Target_N76398) -> (erlang:get({Target_N76398, '$class'})):removeWaypointList(Target_N76398, erlang:get({This, associatedAdvancedRTSGameLayer}), This, erlang:get({This, targetList})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =:= WaypointLayer) of
            true ->
            (fun(Target_N76489) -> (erlang:get({Target_N76489, '$class'})):removeWaypointClear(Target_N76489, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):clearTarget(This);
            false -> ok
        end;
removeWaypoint(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':removeWaypoint(This, Argument1, Argument2).

% throws Exception
clearTarget(This) ->
        (fun(Target_N76639) -> (erlang:get({Target_N76639, '$class'})):clearTarget(Target_N76639, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, 'CollidableDestroyableDamageableLayer':getNullInstance()),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        MAX = 'Integer':'MAX_VALUE'(),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, MAX),
        (fun(Target_N76816) -> (erlang:get({Target_N76816, '$class'})):fireEvent(Target_N76816, (fun(Target_N76841) -> (erlang:get({Target_N76841, '$class'})):getTrackingEvent(Target_N76841) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)('TrackingEventHandler':getInstance()).

isWaypointListEmptyOrOnlyTargets(This) ->
        try
        List = erlang:get({This, targetList}),
        case ((erlang:get({List, '$class'})):size(List) =:= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            LayerInterface = (erlang:get({List, '$class'})):get(List, Index),
            case (erlang:get({LayerInterface, '$class'})):isWaypointListEmptyOrOnlyTargets(LayerInterface) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isCloseRange(This, LayerInterface, TargetDistance) when is_integer(TargetDistance) ->
        (TargetDistance < (erlang:get({This, closeRange}) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface)));
isCloseRange(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':isCloseRange(This, Argument1, Argument2).

isInSensorRange(This, LayerInterface, TargetDistance) when is_integer(TargetDistance) ->
        (TargetDistance < (erlang:get({This, sensorRange}) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface)));
isInSensorRange(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':isInSensorRange(This, Argument1, Argument2).

getCurrentTargetingStateString(This) ->
        StringBuffer = 'StringMaker':new(),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', 'TARGET_LAYER'))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N77781) -> (erlang:get({Target_N77781, '$class'})):getName(Target_N77781) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', 'TARGET_DISTANCE'))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, '$class'})):getCurrentTargetDistance(This)));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
addWaypointFromUser(This, AdvancedRTSGameLayer) ->
        case (erlang:get({AdvancedRTSGameLayer, '$class'})):isDestroyed(AdvancedRTSGameLayer) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", AdvancedRTSGameLayer])});
            false -> ok
        end,
        (fun(Target_N78075) -> (erlang:get({Target_N78075, '$class'})):addWaypointFromUser(Target_N78075, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N78128) -> (erlang:get({Target_N78128, '$class'})):clear(Target_N78128) end)(erlang:get({This, targetList})),
        (fun(Target_N78155) -> (erlang:get({Target_N78155, '$class'})):add(Target_N78155, AdvancedRTSGameLayer) end)(erlang:get({This, targetList})),
        (erlang:get({This, '$class'})):clearTarget(This).

% throws Exception
addBuildingChase(This, AllbinaryLayer, CellPosition) ->
        case (not (fun(Target_N78335) -> (erlang:get({Target_N78335, '$class'})):contains(Target_N78335, AllbinaryLayer) end)((fun(Target_N78342) -> (erlang:get({Target_N78342, '$class'})):getList(Target_N78342) end)(erlang:get({This, buildingSteeringVisitor})))) of
            true ->
            (fun(Target_N78382) -> (erlang:get({Target_N78382, '$class'})):add(Target_N78382, AllbinaryLayer) end)((fun(Target_N78389) -> (erlang:get({Target_N78389, '$class'})):getList(Target_N78389) end)(erlang:get({This, buildingSteeringVisitor}))),
            (fun(Target_N78424) -> (erlang:get({Target_N78424, '$class'})):add(Target_N78424, CellPosition) end)((fun(Target_N78431) -> (erlang:get({Target_N78431, '$class'})):getPositionList(Target_N78431) end)(erlang:get({This, buildingSteeringVisitor})));
            false -> ok
        end,
        case (not (fun(Target_N78477) -> (erlang:get({Target_N78477, '$class'})):contains(Target_N78477, erlang:get({This, buildingSteeringVisitor})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This))) of
            true ->
            (fun(Target_N78519) -> (erlang:get({Target_N78519, '$class'})):add(Target_N78519, erlang:get({This, buildingSteeringVisitor})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This));
            false -> ok
        end.

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        (fun(Target_N78657) -> (erlang:get({Target_N78657, '$class'})):buildingChase(Target_N78657, AllbinaryLayer, CellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).

