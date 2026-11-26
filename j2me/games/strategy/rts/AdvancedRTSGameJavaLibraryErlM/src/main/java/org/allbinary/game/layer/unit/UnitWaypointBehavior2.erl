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
    erlang:put({This, buildingSteeringVisitor}, 'BuildingSteeringVisitor':new()),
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
        (fun(Target_N67440) -> (erlang:get({Target_N67440, '$class'})):initRange(Target_N67440, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({This, closeRange}), erlang:get({This, sensorRange})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
initRange(This, Argument1) ->
    'UnitWaypointBehavior':initRange(This, Argument1).

getNextUnvisitedPathGeographicMapCellPosition(This) ->
        erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}).

isRunning(This) ->
        try
        case (fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):isRunning(Target_N67615) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        try
        case (fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):isRunning(Target_N67705) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            case (erlang:get({This, waypointPathsListP}) =/= erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', runningWaypointPathList))) of
                true ->
                (fun(Target_N67782) -> (erlang:get({Target_N67782, '$class'})):setRunning(Target_N67782, false) end)(erlang:get({This, waypointPathRunnable})),
                case erlang:get({This, waitingOnTargetPath}) of
                    true ->
                    (erlang:get({This, '$class'})):setTargetPath(This);
                    false ->
                    case erlang:get({This, waitingOnWaypointPath}) of
                    true ->
                    (erlang:get({This, '$class'})):setWaypointPath(This, (fun(Target_N67890) -> (erlang:get({Target_N67890, '$class'})):getTargetLayer(Target_N67890) end)(erlang:get({This, waypointPathRunnable})));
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
        case (not (fun(Target_N67983) -> (erlang:get({Target_N67983, '$class'})):isRunning(Target_N67983) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):processWaypoint(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68043) -> (erlang:get({Target_N68043, '$class'})):isRunning(Target_N68043) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):processTargeting(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):isRunning(Target_N68103) end)(erlang:get({This, waypointPathRunnable}))) of
            true ->
            (erlang:get({This, '$class'})):teleportIfNoProgress(This);
            false ->
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
onEnemyMovement(This, LayerInterface) ->
        AnotherTargetDistance = (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):getDistance(Target_N68245, erlang:get({This, associatedAdvancedRTSGameLayer}), LayerInterface) end)(erlang:get({This, layerDistanceUtil})),
        case (LayerInterface =:= erlang:get({This, currentTargetLayerInterfaceP})) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance);
            false ->
            (erlang:get({This, '$class'})):processPossibleTarget(This, LayerInterface, AnotherTargetDistance)
        end.

% throws Exception
processPossibleTarget(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        IsShorterThanCurrentTargetDistance = ((erlang:get({This, '$class'})):getCurrentTargetDistance(This) > AnotherTargetDistance),
        IsCurrentTargetDestroyed = ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (fun(Target_N68562) -> (erlang:get({Target_N68562, '$class'})):isDestroyed(Target_N68562) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
        (fun(Target_N68597) -> (erlang:get({Target_N68597, '$class'})):processPossibleTarget(Target_N68597, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance, IsShorterThanCurrentTargetDistance, IsCurrentTargetDestroyed) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        case (((erlang:get({This, '$class'})):isWaypointListEmptyOrOnlyTargets(This) andalso (erlang:get({This, '$class'})):isInSensorRange(This, LayerInterface, AnotherTargetDistance)) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N68946) -> (erlang:get({Target_N68946, '$class'})):processSetTarget(Target_N68946, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):setTarget(This, LayerInterface, AnotherTargetDistance);
            false ->
            case ((erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N68836) -> (erlang:get({Target_N68836, '$class'})):processPossibleTargetCloser(Target_N68836, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):setTarget(This, LayerInterface, AnotherTargetDistance);
            false -> ok
        end
        end;
processPossibleTarget(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':processPossibleTarget(This, Argument1, Argument2).

% throws Exception
teleportIfNoProgress(This) ->
        case ((erlang:get({This, '$class'})):isTrackingWaypoint(This) orelse (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):isDestroyed(Target_N69145) end)((fun(Target_N69152) -> (erlang:get({Target_N69152, '$class'})):getParentLayer(Target_N69152) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) of
            true ->
            case ((fun(Target_N69185) -> (erlang:get({Target_N69185, '$class'})):isTimeTNT(Target_N69185) end)(erlang:get({This, progressTimeDelayHelper})) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}) =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))) of
                true ->
                (fun(Target_N69245) -> (erlang:get({Target_N69245, '$class'})):teleportTo(Target_N69245, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end,
            case (fun(Target_N69289) -> (erlang:get({Target_N69289, '$class'})):isTimeTNT(Target_N69289) end)((erlang:get({This, '$class'})):getCompleteTimeDelayHelper(This)) of
                true ->
                GeographicMapCellPosition = (fun(Target_N69334) -> (erlang:get({Target_N69334, '$class'})):get(Target_N69334, ((fun(Target_N69366) -> (erlang:get({Target_N69366, '$class'})):getSize(Target_N69366) end)(erlang:get({This, currentGeographicMapCellHistoryP})) - 1)) end)((fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):getTracked(Target_N69341) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
                (fun(Target_N69420) -> (erlang:get({Target_N69420, '$class'})):teleportTo(Target_N69420, GeographicMapCellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
setTarget(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        (fun(Target_N69500) -> (erlang:get({Target_N69500, '$class'})):setTarget(Target_N69500, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N69564) -> (erlang:get({Target_N69564, '$class'})):update(Target_N69564, erlang:get({erlang:get({This, unitWaypointStrings}), 'TARGET'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):getCaptionAnimationHelper(Target_N69571) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N69641) -> (erlang:get({Target_N69641, '$class'})):setLoad(Target_N69641, 0) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, LayerInterface),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        (fun(Target_N69753) -> (erlang:get({Target_N69753, '$class'})):clear(Target_N69753) end)(erlang:get({This, targetList})),
        case ((not (erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance)) andalso (erlang:get({This, '$class'})):canInsertWaypoint(This, 0, erlang:get({This, currentTargetLayerInterfaceP}))) of
            true ->
            GeographicMapCellPosition = (fun(Target_N69872) -> (erlang:get({Target_N69872, '$class'})):getCurrentGeographicMapCellPosition(Target_N69872) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
            PathFindingLayerInterface = (erlang:get({This, currentTargetLayerInterfaceP})),
            Waypoint = (fun(Target_N69986) -> (erlang:get({Target_N69986, '$class'})):getWaypoint(Target_N69986) end)((erlang:get({PathFindingLayerInterface, '$class'})):getWaypointBehavior(PathFindingLayerInterface)),
            List = (erlang:get({Waypoint, '$class'})):getPathsListFromCacheOnly(Waypoint, GeographicMapCellPosition),
            (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
            case (erlang:get({This, waypointPathsListP}) =:= undefined) of
                true ->
                erlang:put({This, targetWithoutCachedPathLayerInterface}, erlang:get({This, currentTargetLayerInterfaceP}));
                false ->
                case ((fun(Target_N70150) -> (erlang:get({Target_N70150, '$class'})):size(Target_N70150) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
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
            case (fun(Target_N70365) -> (erlang:get({Target_N70365, '$class'})):isDestroyed(Target_N70365) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N70392) -> (erlang:get({Target_N70392, '$class'})):setTargetPath(Target_N70392, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                (fun(Target_N70437) -> (erlang:get({Target_N70437, '$class'})):update(Target_N70437, erlang:get({erlang:get({This, unitWaypointStrings}), 'KILL'}), erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'})) end)((fun(Target_N70444) -> (erlang:get({Target_N70444, '$class'})):getCaptionAnimationHelper(Target_N70444) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, currentTargetLayerInterfaceP}) =:= (fun(Target_N70545) -> (erlang:get({Target_N70545, '$class'})):getTargetLayer(Target_N70545) end)(erlang:get({This, waypointPathRunnable}))) of
                true ->
                (fun(Target_N70573) -> (erlang:get({Target_N70573, '$class'})):setTargetPathIgnoreNewPath(Target_N70573, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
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
        Size = (fun(Target_N70914) -> (erlang:get({Target_N70914, '$class'})):size(Target_N70914) end)(erlang:get({This, targetList})),
        case (Size > 0) of
            true ->
            TargetLayer = (fun(Target_N70991) -> (erlang:get({Target_N70991, '$class'})):get(Target_N70991, 0) end)(erlang:get({This, targetList})),
            (fun(Target_N71045) -> (erlang:get({Target_N71045, '$class'})):processWaypoint(Target_N71045, erlang:get({This, associatedAdvancedRTSGameLayer}), This, TargetLayer, Size) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            case (erlang:get({TargetLayer, '$class'})):isDestroyed(TargetLayer) of
                true ->
                (fun(Target_N72005) -> (erlang:get({Target_N72005, '$class'})):update(Target_N72005, erlang:get({erlang:get({This, unitWaypointStrings}), 'WAYPOINT_DESTROYED_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N72012) -> (erlang:get({Target_N72012, '$class'})):getCaptionAnimationHelper(Target_N72012) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):removeWaypoint(This, TargetLayer, erlang:get({erlang:get({This, unitWaypointStrings}), 'WAYPOINT_DESTROYED'}));
                false ->
                GeographicMapCellPosition = (fun(Target_N71152) -> (erlang:get({Target_N71152, '$class'})):getCurrentGeographicMapCellPosition(Target_N71152) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
                case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                    true ->
                    (fun(Target_N71551) -> (erlang:get({Target_N71551, '$class'})):processWaypointTracked(Target_N71551, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                    case (erlang:get({This, '$class'})):visitIfAtMidPoint(This, GeographicMapCellPosition) of
                        true ->
                        (fun(Target_N71629) -> (erlang:get({Target_N71629, '$class'})):processWaypointTrackedVisit(Target_N71629, erlang:get({This, associatedAdvancedRTSGameLayer}), GeographicMapCellPosition) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
                        false -> ok
                    end,
                    case ((fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):isAllVisited2(Target_N71689) end)(erlang:get({This, currentGeographicMapCellHistoryP})) andalso (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
                        true ->
                        OldWaypointLayer = erlang:get({This, currentTargetLayerInterfaceP}),
                        (fun(Target_N71806) -> (erlang:get({Target_N71806, '$class'})):visit(Target_N71806, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N71813) -> (erlang:get({Target_N71813, '$class'})):getWaypoint(Target_N71813) end)((erlang:get({OldWaypointLayer, '$class'})):getWaypointBehavior(OldWaypointLayer))),
                        (fun(Target_N71860) -> (erlang:get({Target_N71860, '$class'})):update(Target_N71860, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALL_VISITED_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N71867) -> (erlang:get({Target_N71867, '$class'})):getCaptionAnimationHelper(Target_N71867) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                        (erlang:get({This, '$class'})):removeWaypoint(This, erlang:get({This, currentTargetLayerInterfaceP}), erlang:get({erlang:get({This, unitWaypointStrings}), 'ALL_VISITED'}));
                        false -> ok
                    end;
                    false ->
                    case ((erlang:get({This, currentTargetLayerInterfaceP}) =:= undefined) orelse erlang:get({This, waypointOverridesAttacking})) of
                    true ->
                    List = (fun(Target_N71262) -> (erlang:get({Target_N71262, '$class'})):getPathsListFromCacheOnly(Target_N71262, GeographicMapCellPosition) end)((fun(Target_N71269) -> (erlang:get({Target_N71269, '$class'})):getWaypoint(Target_N71269) end)((erlang:get({TargetLayer, '$class'})):getWaypointBehavior(TargetLayer))),
                    (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
                    case (erlang:get({This, waypointPathsListP}) =:= undefined) of
                        true ->
                        erlang:put({This, waitingOnWaypointPath}, true),
                        (fun(Target_N71405) -> (erlang:get({Target_N71405, '$class'})):update(Target_N71405, erlang:get({erlang:get({This, unitWaypointStrings}), 'THINKING'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N71412) -> (erlang:get({Target_N71412, '$class'})):getCaptionAnimationHelper(Target_N71412) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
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
        case (fun(Target_N72168) -> (erlang:get({Target_N72168, '$class'})):isAllVisited2(Target_N72168) end)(erlang:get({This, currentGeographicMapCellHistoryP})) of
            true ->
            (fun(Target_N72195) -> (erlang:get({Target_N72195, '$class'})):wander(Target_N72195, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (fun(Target_N72240) -> (erlang:get({Target_N72240, '$class'})):update(Target_N72240, erlang:get({erlang:get({This, unitWaypointStrings}), 'WANDERING'}), erlang:get({erlang:get({This, basicColorFactory}), 'RED'})) end)((fun(Target_N72247) -> (erlang:get({Target_N72247, '$class'})):getCaptionAnimationHelper(Target_N72247) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (fun(Target_N72312) -> (erlang:get({Target_N72312, '$class'})):clear(Target_N72312) end)(erlang:get({This, wanderPathsList})),
            (fun(Target_N72335) -> (erlang:get({Target_N72335, '$class'})):add(Target_N72335, (fun(Target_N72355) -> (erlang:get({Target_N72355, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N72355) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)(erlang:get({This, wanderPathsList})),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, wanderPathsList}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):visitIfAtMidPoint(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
        (fun(Target_N72456) -> (erlang:get({Target_N72456, '$class'})):trackTo(Target_N72456, erlang:get({erlang:get({This, unitWaypointStrings}), 'NEXT_PATH_NODE'})) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).

visitIfAtMidPoint(This, GeographicMapCellPosition) ->
        try
        UnitLayer = erlang:get({This, associatedAdvancedRTSGameLayer}),
        case ((GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPosition}) =:= GeographicMapCellPosition)) of
            true ->
            Point = (erlang:get({GeographicMapCellPosition, '$class'})):getMidPoint(GeographicMapCellPosition),
            AfterNextPoint = (fun(Target_N72713) -> (erlang:get({Target_N72713, '$class'})):getMidPoint(Target_N72713) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition})),
            erlang:put({local, ?MODULE, 'N72526', beyondMidPoint}, true),
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) =:= (fun(Target_N72798) -> (erlang:get({Target_N72798, '$class'})):getColumn(Target_N72798) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getX(Point) < (erlang:get({AfterNextPoint, '$class'})):getX(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) < (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72526', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) > (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72526', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) =:= (fun(Target_N73080) -> (erlang:get({Target_N73080, '$class'})):getRow(Target_N73080) end)(erlang:get({This, afterNextUnvisitedPathGeographicMapCellPosition}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getY(Point) < (erlang:get({AfterNextPoint, '$class'})):getY(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) < (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72526', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) > (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72526', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case erlang:get({local, ?MODULE, 'N72526', beyondMidPoint}) of
                true ->
                throw({'$return', (fun(Target_N73358) -> (erlang:get({Target_N73358, '$class'})):visit(Target_N73358, GeographicMapCellPosition) end)(erlang:get({This, currentGeographicMapCellHistoryP}))});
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
            LayerInterface = (fun(Target_N73521) -> (erlang:get({Target_N73521, '$class'})):get(Target_N73521, Index) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)),
            case (erlang:get({LayerInterface, '$class'})):isDestroyed(LayerInterface) of
                true ->
                (fun(Target_N73636) -> (erlang:get({Target_N73636, '$class'})):remove(Target_N73636, LayerInterface) end)((erlang:get({This, '$class'})):getPossibleTargetList(This));
                false ->
                (erlang:get({This, '$class'})):onEnemyMovement(This, LayerInterface)
            end
        end, lists:seq(((fun(Target_N73707) -> (erlang:get({Target_N73707, '$class'})):size(Target_N73707) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)) - 1), 0, -1)),
        case (erlang:get({This, targetWithoutCachedPathLayerInterface}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, waitingOnTargetPath}, true),
            (fun(Target_N73827) -> (erlang:get({Target_N73827, '$class'})):update(Target_N73827, erlang:get({erlang:get({This, unitWaypointStrings}), 'THINKING_ABOUT_TARGET'}), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)((fun(Target_N73834) -> (erlang:get({Target_N73834, '$class'})):getCaptionAnimationHelper(Target_N73834) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):runWaypointPathTask(This, erlang:get({This, currentTargetLayerInterfaceP}));
            false -> ok
        end,
        (fun(Target_N73947) -> (erlang:get({Target_N73947, '$class'})):clear(Target_N73947) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)).

% throws Exception
processTargeting(This) ->
        try
        case ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (((erlang:get({This, '$class'})):isInSensorRange(This, erlang:get({This, currentTargetLayerInterfaceP}), (erlang:get({This, '$class'})):getCurrentTargetDistance(This)) orelse (erlang:get({This, '$class'})):isTrackingWaypoint(This)))) of
            true ->
            case (fun(Target_N74307) -> (erlang:get({Target_N74307, '$class'})):isDestroyed(Target_N74307) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N74334) -> (erlang:get({Target_N74334, '$class'})):targetDestroyed(Target_N74334, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                (fun(Target_N74379) -> (erlang:get({Target_N74379, '$class'})):update(Target_N74379, erlang:get({erlang:get({This, unitWaypointStrings}), 'KILL'}), erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'})) end)((fun(Target_N74386) -> (erlang:get({Target_N74386, '$class'})):getCaptionAnimationHelper(Target_N74386) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N73999', dx}, 0),
            erlang:put({local, ?MODULE, 'N73999', dy}, 0),
            case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                true ->
                (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
                Point = (fun(Target_N74883) -> (erlang:get({Target_N74883, '$class'})):getMidPoint(Target_N74883) end)(erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})),
                erlang:put({local, ?MODULE, 'N73999', dx}, (((fun(Target_N74941) -> (erlang:get({Target_N74941, '$class'})):getXP(Target_N74941) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N74960) -> (erlang:get({Target_N74960, '$class'})):getHalfWidth(Target_N74960) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) - (erlang:get({Point, '$class'})):getX(Point))),
                erlang:put({local, ?MODULE, 'N73999', dy}, (((fun(Target_N75022) -> (erlang:get({Target_N75022, '$class'})):getYP(Target_N75022) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N75041) -> (erlang:get({Target_N75041, '$class'})):getHalfHeight(Target_N75041) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) - (erlang:get({Point, '$class'})):getY(Point))),
                (fun(Target_N75083) -> (erlang:get({Target_N75083, '$class'})):processTargeting(Target_N75083, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N73999', dx}), erlang:get({local, ?MODULE, 'N73999', dy})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP}));
                false ->
                (fun(Target_N74553) -> (erlang:get({Target_N74553, '$class'})):processTargetingNonWayPoint(Target_N74553, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N73999', dx}), erlang:get({local, ?MODULE, 'N73999', dy})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
                erlang:put({local, ?MODULE, 'N73999', dx}, ((((fun(Target_N74637) -> (erlang:get({Target_N74637, '$class'})):getXP(Target_N74637) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N74656) -> (erlang:get({Target_N74656, '$class'})):getHalfWidth(Target_N74656) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) - (((fun(Target_N74684) -> (erlang:get({Target_N74684, '$class'})):getXP(Target_N74684) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N74703) -> (erlang:get({Target_N74703, '$class'})):getHalfWidth(Target_N74703) end)(erlang:get({This, currentTargetLayerInterfaceP})))))),
                erlang:put({local, ?MODULE, 'N73999', dy}, ((((fun(Target_N74753) -> (erlang:get({Target_N74753, '$class'})):getYP(Target_N74753) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) + (fun(Target_N74772) -> (erlang:get({Target_N74772, '$class'})):getHalfHeight(Target_N74772) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) - (((fun(Target_N74800) -> (erlang:get({Target_N74800, '$class'})):getYP(Target_N74800) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N74819) -> (erlang:get({Target_N74819, '$class'})):getHalfHeight(Target_N74819) end)(erlang:get({This, currentTargetLayerInterfaceP}))))))
            end,
            (fun(Target_N75147) -> (erlang:get({Target_N75147, '$class'})):trackToDXY(Target_N75147, erlang:get({local, ?MODULE, 'N73999', dx}), erlang:get({local, ?MODULE, 'N73999', dy})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
            false ->
            case (fun(Target_N74111) -> (erlang:get({Target_N74111, '$class'})):isDestroyed(Target_N74111) end)((fun(Target_N74118) -> (erlang:get({Target_N74118, '$class'})):getParentLayer(Target_N74118) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) of
                true ->
                (erlang:get({This, '$class'})):wander(This);
                false ->
                case erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), showMoreCaptionStates}) of
                    true ->
                    (fun(Target_N74173) -> (erlang:get({Target_N74173, '$class'})):update(Target_N74173, erlang:get({erlang:get({This, unitWaypointStrings}), 'STOP'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N74180) -> (erlang:get({Target_N74180, '$class'})):getCaptionAnimationHelper(Target_N74180) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                    false -> ok
                end,
                (fun(Target_N74248) -> (erlang:get({Target_N74248, '$class'})):allStop(Target_N74248) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateCurrentPathGeographicMapCellPosition(This) ->
        (erlang:get({This, '$class'})):setLastPathGeographicMapCellPosition(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):setCurrentPathGeographicMapCellPosition(This, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})),
        erlang:put({This, nextUnvisitedPathGeographicMapCellPosition}, (fun(Target_N75301) -> (erlang:get({Target_N75301, '$class'})):getFirstUnvisited(Target_N75301) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        erlang:put({This, afterNextUnvisitedPathGeographicMapCellPosition}, (fun(Target_N75340) -> (erlang:get({Target_N75340, '$class'})):getAfterIfNotLast(Target_N75340, erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        case ((erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This) =/= erlang:get({This, nextUnvisitedPathGeographicMapCellPosition})) of
            true ->
            (fun(Target_N75413) -> (erlang:get({Target_N75413, '$class'})):setStartTimeTNT(Target_N75413) end)(erlang:get({This, progressTimeDelayHelper}));
            false -> ok
        end.

% throws Exception
setWaypointPath(This, WaypointLayer) ->
        case ((fun(Target_N75468) -> (erlang:get({Target_N75468, '$class'})):size(Target_N75468) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, WaypointLayer),
            MAX = 'Integer':'MAX_VALUE'(),
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, MAX),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, waypointPathsListP}));
            false ->
            (fun(Target_N75500) -> (erlang:get({Target_N75500, '$class'})):visit(Target_N75500, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N75507) -> (erlang:get({Target_N75507, '$class'})):getWaypoint(Target_N75507) end)((erlang:get({WaypointLayer, '$class'})):getWaypointBehavior(WaypointLayer))),
            (fun(Target_N75554) -> (erlang:get({Target_N75554, '$class'})):update(Target_N75554, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALREADY_THERE_SHORT'}), erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})) end)((fun(Target_N75561) -> (erlang:get({Target_N75561, '$class'})):getCaptionAnimationHelper(Target_N75561) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):removeWaypoint(This, WaypointLayer, erlang:get({erlang:get({This, unitWaypointStrings}), 'ALREADY_THERE'}))
        end.

% throws Exception
runWaypointPathTask(This, WaypointLayer) ->
        (erlang:get({This, '$class'})):setWaypointPathsList(This, erlang:get(allbinary_java:static_key('UnitWaypointBehavior2', runningWaypointPathList))),
        case (fun(Target_N75955) -> (erlang:get({Target_N75955, '$class'})):isRunning(Target_N75955) end)(erlang:get({This, waypointPathRunnable})) of
            true ->
            erlang:error({'Exception', "Should never be running here"});
            false -> ok
        end,
        (fun(Target_N76008) -> (erlang:get({Target_N76008, '$class'})):setRunning(Target_N76008, true) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76038) -> (erlang:get({Target_N76038, '$class'})):setUnitLayer(Target_N76038, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76075) -> (erlang:get({Target_N76075, '$class'})):setTargetLayer(Target_N76075, WaypointLayer) end)(erlang:get({This, waypointPathRunnable})),
        (fun(Target_N76109) -> (erlang:get({Target_N76109, '$class'})):runTask(Target_N76109, erlang:get({This, waypointPathRunnable})) end)(erlang:get({This, pathFindingThreadPool})).

% throws Exception
removeWaypoint(This, WaypointLayer, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        (fun(Target_N76209) -> (erlang:get({Target_N76209, '$class'})):removeWaypoint(Target_N76209, erlang:get({This, associatedAdvancedRTSGameLayer}), This, WaypointLayer, Reason) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N76273) -> (erlang:get({Target_N76273, '$class'})):remove(Target_N76273, WaypointLayer) end)(erlang:get({This, targetList})),
        (fun(Target_N76307) -> (erlang:get({Target_N76307, '$class'})):removeWaypointList(Target_N76307, erlang:get({This, associatedAdvancedRTSGameLayer}), This, erlang:get({This, targetList})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =:= WaypointLayer) of
            true ->
            (fun(Target_N76398) -> (erlang:get({Target_N76398, '$class'})):removeWaypointClear(Target_N76398, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
            (erlang:get({This, '$class'})):clearTarget(This);
            false -> ok
        end;
removeWaypoint(This, Argument1, Argument2) ->
    'UnitWaypointBehavior':removeWaypoint(This, Argument1, Argument2).

% throws Exception
clearTarget(This) ->
        (fun(Target_N76548) -> (erlang:get({Target_N76548, '$class'})):clearTarget(Target_N76548, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, 'CollidableDestroyableDamageableLayer':getNullInstance()),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        MAX = 'Integer':'MAX_VALUE'(),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, MAX),
        (fun(Target_N76725) -> (erlang:get({Target_N76725, '$class'})):fireEvent(Target_N76725, (fun(Target_N76750) -> (erlang:get({Target_N76750, '$class'})):getTrackingEvent(Target_N76750) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)('TrackingEventHandler':getInstance()).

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
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N77690) -> (erlang:get({Target_N77690, '$class'})):getName(Target_N77690) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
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
        (fun(Target_N77984) -> (erlang:get({Target_N77984, '$class'})):addWaypointFromUser(Target_N77984, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypoint2LogHelperP})),
        (fun(Target_N78037) -> (erlang:get({Target_N78037, '$class'})):clear(Target_N78037) end)(erlang:get({This, targetList})),
        (fun(Target_N78064) -> (erlang:get({Target_N78064, '$class'})):add(Target_N78064, AdvancedRTSGameLayer) end)(erlang:get({This, targetList})),
        (erlang:get({This, '$class'})):clearTarget(This).

% throws Exception
addBuildingChase(This, AllbinaryLayer, CellPosition) ->
        case (not (fun(Target_N79048) -> (erlang:get({Target_N79048, '$class'})):contains(Target_N79048, AllbinaryLayer) end)((fun(Target_N79055) -> (erlang:get({Target_N79055, '$class'})):getList(Target_N79055) end)(erlang:get({This, buildingSteeringVisitor})))) of
            true ->
            (fun(Target_N79095) -> (erlang:get({Target_N79095, '$class'})):add(Target_N79095, AllbinaryLayer) end)((fun(Target_N79102) -> (erlang:get({Target_N79102, '$class'})):getList(Target_N79102) end)(erlang:get({This, buildingSteeringVisitor}))),
            (fun(Target_N79137) -> (erlang:get({Target_N79137, '$class'})):add(Target_N79137, CellPosition) end)((fun(Target_N79144) -> (erlang:get({Target_N79144, '$class'})):getPositionList(Target_N79144) end)(erlang:get({This, buildingSteeringVisitor})));
            false -> ok
        end,
        case (not (fun(Target_N79190) -> (erlang:get({Target_N79190, '$class'})):contains(Target_N79190, erlang:get({This, buildingSteeringVisitor})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This))) of
            true ->
            (fun(Target_N79232) -> (erlang:get({Target_N79232, '$class'})):add(Target_N79232, erlang:get({This, buildingSteeringVisitor})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This));
            false -> ok
        end.

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        (fun(Target_N79370) -> (erlang:get({Target_N79370, '$class'})):buildingChase(Target_N79370, AllbinaryLayer, CellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).
% Java nested class BuildingSteeringVisitor: move it to its own module 'BuildingSteeringVisitor'

