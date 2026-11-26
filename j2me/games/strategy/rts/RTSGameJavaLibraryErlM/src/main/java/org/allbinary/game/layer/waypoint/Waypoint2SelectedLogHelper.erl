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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.WaypointBehaviorBase
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.PositionStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.util.BasicArrayList

-module('Waypoint2SelectedLogHelper').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Waypoint2LogHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Waypoint2LogHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'Waypoint2SelectedLogHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, positionStrings}, 'PositionStrings':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, 'ENEMY_POSSIBLE_TARGET'}, " Enemy Possible Target: "),
    erlang:put({This, 'CLOSE_RANGE'}, "closeRange: "),
    erlang:put({This, 'SENSOR_RANGE'}, " sensorRange: "),
    erlang:put({This, 'ONLY_TARGETS'}, " Only Targets: "),
    erlang:put({This, 'SHORTER_THAN_CURRENT_TARGET_DISTANCE'}, " isShorterThanCurrentTargetDistance: "),
    erlang:put({This, 'CURRENT_TARGET_DESTROYED'}, " isCurrentTargetDestroyed: "),
    erlang:put({This, 'CURRENT_TARGET_NOT_AVAILABLE'}, " isCurrentTargetNotAvailable: "),
    erlang:put({This, 'PROCESS_POSSIBLE_TARGET'}, "selected: processPossibleTarget1"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Waypoint2LogHelper':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('Waypoint2SelectedLogHelper', instanceC)).

initRange(This, AssociatedAdvancedRTSGameLayer, CloseRange, SensorRange) when is_integer(CloseRange), is_integer(SensorRange) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CLOSE_RANGE'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, CloseRange),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SENSOR_RANGE'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, SensorRange),
        (fun(Target_N66750) -> (erlang:get({Target_N66750, '$class'})):putF(Target_N66750, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: initRange") end)(erlang:get({This, logUtil}));
initRange(This, Argument1, Argument2, Argument3) ->
    'Waypoint2LogHelper':initRange(This, Argument1, Argument2, Argument3).

processPossibleTarget(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase, LayerInterface, AnotherTargetDistance, IsShorterThanCurrentTargetDistance, IsCurrentTargetDestroyed) when is_integer(AnotherTargetDistance), is_boolean(IsShorterThanCurrentTargetDistance), is_boolean(IsCurrentTargetDestroyed) ->
        case ((erlang:get({WaypointBehaviorBase, '$class'})):isWaypointListEmptyOrOnlyTargets(WaypointBehaviorBase) andalso (erlang:get({WaypointBehaviorBase, '$class'})):isInSensorRange(WaypointBehaviorBase, LayerInterface, AnotherTargetDistance)) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ONLY_TARGETS'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):isWaypointListEmptyOrOnlyTargets(WaypointBehaviorBase)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SHORTER_THAN_CURRENT_TARGET_DISTANCE'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsShorterThanCurrentTargetDistance),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CURRENT_TARGET_DESTROYED'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsCurrentTargetDestroyed),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CURRENT_TARGET_NOT_AVAILABLE'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (((erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetLayerInterface(WaypointBehaviorBase) =:= undefined))),
            (fun(Target_N67351) -> (erlang:get({Target_N67351, '$class'})):putF(Target_N67351, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'PROCESS_POSSIBLE_TARGET'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end;
processPossibleTarget(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'Waypoint2LogHelper':processPossibleTarget(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

processSetTarget(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetingStateString(WaypointBehaviorBase)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ENEMY_POSSIBLE_TARGET'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " anotherTargetDistance: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, AnotherTargetDistance),
        (fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):putF(Target_N67878, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processPossibleTarget2") end)(erlang:get({This, logUtil}));
processSetTarget(This, Argument1, Argument2, Argument3, Argument4) ->
    'Waypoint2LogHelper':processSetTarget(This, Argument1, Argument2, Argument3, Argument4).

processPossibleTargetCloser(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetingStateString(WaypointBehaviorBase)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ENEMY_POSSIBLE_TARGET'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " anotherTargetDistance: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, AnotherTargetDistance),
        (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):putF(Target_N68355, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processPossibleTarget3") end)(erlang:get({This, logUtil}));
processPossibleTargetCloser(This, Argument1, Argument2, Argument3, Argument4) ->
    'Waypoint2LogHelper':processPossibleTargetCloser(This, Argument1, Argument2, Argument3, Argument4).

setTarget(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):getName(WaypointBehaviorBase)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " targeting: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " at: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, AnotherTargetDistance),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " instead of: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetingStateString(WaypointBehaviorBase)),
        (fun(Target_N68891) -> (erlang:get({Target_N68891, '$class'})):putF(Target_N68891, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: setTarget") end)(erlang:get({This, logUtil}));
setTarget(This, Argument1, Argument2, Argument3, Argument4) ->
    'Waypoint2LogHelper':setTarget(This, Argument1, Argument2, Argument3, Argument4).

setTargetPath(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69071) -> (erlang:get({Target_N69071, '$class'})):putF(Target_N69071, "Target Destroyed", This, "selected: setTargetPath") end)(erlang:get({This, logUtil})).

setTargetPathIgnoreNewPath(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Set Path To Target: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):getName(Target_N69300) end)((erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetLayerInterface(WaypointBehaviorBase))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69389) -> (erlang:get({Target_N69389, '$class'})):toString(Target_N69389, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetLayerInterface(WaypointBehaviorBase)) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N69433) -> (erlang:get({Target_N69433, '$class'})):putF(Target_N69433, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: setTargetPath") end)(erlang:get({This, logUtil})).

processWaypoint(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase, TargetLayer, Size) when is_integer(Size) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Size: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Waypoint: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TargetLayer, '$class'})):getName(TargetLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Target: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69822) -> (erlang:get({Target_N69822, '$class'})):toString(Target_N69822, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentTargetLayerInterface(WaypointBehaviorBase)) end)(erlang:get({This, stringUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isTrackingWaypoint: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):isTrackingWaypoint(WaypointBehaviorBase)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " WaypointOverridesAttacking: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({WaypointBehaviorBase, '$class'})):isWaypointOverridesAttacking(WaypointBehaviorBase)),
        (fun(Target_N69998) -> (erlang:get({Target_N69998, '$class'})):putF(Target_N69998, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processWaypoint") end)(erlang:get({This, logUtil}));
processWaypoint(This, Argument1, Argument2, Argument3, Argument4) ->
    'Waypoint2LogHelper':processWaypoint(This, Argument1, Argument2, Argument3, Argument4).

processWaypointTracked(This, AssociatedAdvancedRTSGameLayer, WaypointBehaviorBase) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " currentPathGeographicMapCellPosition: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70307) -> (erlang:get({Target_N70307, '$class'})):toString(Target_N70307, (erlang:get({WaypointBehaviorBase, '$class'})):getCurrentPathGeographicMapCellPosition(WaypointBehaviorBase)) end)(erlang:get({This, stringUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " nextUnvisitedPathGeographicMapCellPosition: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70395) -> (erlang:get({Target_N70395, '$class'})):toString(Target_N70395, (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase)) end)(erlang:get({This, stringUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Tracked: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70483) -> (erlang:get({Target_N70483, '$class'})):toString(Target_N70483, (fun(Target_N70503) -> (erlang:get({Target_N70503, '$class'})):getTracked(Target_N70503) end)((erlang:get({WaypointBehaviorBase, '$class'})):getCurrentGeographicMapCellHistory(WaypointBehaviorBase))) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N70535) -> (erlang:get({Target_N70535, '$class'})):putF(Target_N70535, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processWaypoint") end)(erlang:get({This, logUtil})).

processWaypointTrackedVisit(This, AssociatedAdvancedRTSGameLayer, GeographicMapCellPosition) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Visited: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70800) -> (erlang:get({Target_N70800, '$class'})):toString(Target_N70800, GeographicMapCellPosition) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N70836) -> (erlang:get({Target_N70836, '$class'})):putF(Target_N70836, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processWaypoint") end)(erlang:get({This, logUtil})).

processWaypointTrackedWithoutProgress(This, AssociatedAdvancedRTSGameLayer, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        (fun(Target_N70972) -> (erlang:get({Target_N70972, '$class'})):putF(Target_N70972, (fun(Target_N70992) -> (erlang:get({Target_N70992, '$class'})):toString(Target_N70992) end)((fun(Target_N70999) -> (erlang:get({Target_N70999, '$class'})):append(Target_N70999, Reason) end)((fun(Target_N71006) -> (erlang:get({Target_N71006, '$class'})):append(Target_N71006, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "turnTo") end)(erlang:get({This, logUtil}));
processWaypointTrackedWithoutProgress(This, Argument1, Argument2) ->
    'Waypoint2LogHelper':processWaypointTrackedWithoutProgress(This, Argument1, Argument2).

wander(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N71158) -> (erlang:get({Target_N71158, '$class'})):putF(Target_N71158, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer), This, "wander") end)(erlang:get({This, logUtil})).

targetDestroyed(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N71270) -> (erlang:get({Target_N71270, '$class'})):putF(Target_N71270, (fun(Target_N71290) -> (erlang:get({Target_N71290, '$class'})):toString(Target_N71290) end)((fun(Target_N71297) -> (erlang:get({Target_N71297, '$class'})):append(Target_N71297, " Target Destroyed") end)((fun(Target_N71304) -> (erlang:get({Target_N71304, '$class'})):append(Target_N71304, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "selected: processTargeting") end)(erlang:get({This, logUtil})).

processTargeting(This, AssociatedAdvancedRTSGameLayer, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DX_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dx),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DY_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dy),
        (fun(Target_N71743) -> (erlang:get({Target_N71743, '$class'})):putF(Target_N71743, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processTargeting") end)(erlang:get({This, logUtil}));
processTargeting(This, Argument1, Argument2, Argument3) ->
    'Waypoint2LogHelper':processTargeting(This, Argument1, Argument2, Argument3).

processTargetingNonWayPoint(This, AssociatedAdvancedRTSGameLayer, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Targeting Non Waypoint "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DX_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dx),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, positionStrings}), 'DY_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Dy),
        (fun(Target_N72195) -> (erlang:get({Target_N72195, '$class'})):putF(Target_N72195, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: processTargeting") end)(erlang:get({This, logUtil}));
processTargetingNonWayPoint(This, Argument1, Argument2, Argument3) ->
    'Waypoint2LogHelper':processTargetingNonWayPoint(This, Argument1, Argument2, Argument3).

removeWaypoint(This, AssociatedAdvancedRTSGameLayer, UnitWaypointBehavior2, WaypointLayer, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({UnitWaypointBehavior2, '$class'})):getName(UnitWaypointBehavior2)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " remove: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({WaypointLayer, '$class'})):getName(WaypointLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " because: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Reason),
        (fun(Target_N72637) -> (erlang:get({Target_N72637, '$class'})):putF(Target_N72637, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: removeWaypoint") end)(erlang:get({This, logUtil}));
removeWaypoint(This, Argument1, Argument2, Argument3, Argument4) ->
    'Waypoint2LogHelper':removeWaypoint(This, Argument1, Argument2, Argument3, Argument4).

removeWaypointList(This, AssociatedAdvancedRTSGameLayer, UnitWaypointBehavior2, List) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({UnitWaypointBehavior2, '$class'})):getName(UnitWaypointBehavior2)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Waypoints: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73031) -> (erlang:get({Target_N73031, '$class'})):toString(Target_N73031, List) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N73067) -> (erlang:get({Target_N73067, '$class'})):putF(Target_N73067, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: removeWaypoint") end)(erlang:get({This, logUtil})).

removeWaypointClear(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N73227) -> (erlang:get({Target_N73227, '$class'})):putF(Target_N73227, (fun(Target_N73247) -> (erlang:get({Target_N73247, '$class'})):toString(Target_N73247) end)((fun(Target_N73254) -> (erlang:get({Target_N73254, '$class'})):append(Target_N73254, " Clearing removed waypoint") end)((fun(Target_N73261) -> (erlang:get({Target_N73261, '$class'})):append(Target_N73261, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "selected: removeWaypoint") end)(erlang:get({This, logUtil})).

clearTarget(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N73385) -> (erlang:get({Target_N73385, '$class'})):putF(Target_N73385, (fun(Target_N73405) -> (erlang:get({Target_N73405, '$class'})):toString(Target_N73405) end)((fun(Target_N73412) -> (erlang:get({Target_N73412, '$class'})):append(Target_N73412, " Cleared Target") end)((fun(Target_N73419) -> (erlang:get({Target_N73419, '$class'})):append(Target_N73419, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "selected: clearTarget") end)(erlang:get({This, logUtil})).

addWaypointFromUser(This, AssociatedAdvancedRTSGameLayer, AdvancedRTSGameLayer) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Adding Waypoint to Selected: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AdvancedRTSGameLayer, '$class'})):getName(AdvancedRTSGameLayer)),
        case ((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " With Parent: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N73774) -> (erlang:get({Target_N73774, '$class'})):getName(Target_N73774) end)((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer)));
            false -> ok
        end,
        (fun(Target_N73807) -> (erlang:get({Target_N73807, '$class'})):putF(Target_N73807, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: onWaypointEvent") end)(erlang:get({This, logUtil})).

targetMovedSoRetarget(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N73943) -> (erlang:get({Target_N73943, '$class'})):putF(Target_N73943, (fun(Target_N73963) -> (erlang:get({Target_N73963, '$class'})):toString(Target_N73963) end)((fun(Target_N73970) -> (erlang:get({Target_N73970, '$class'})):append(Target_N73970, " - target moved so retargeting") end)((fun(Target_N73977) -> (erlang:get({Target_N73977, '$class'})):append(Target_N73977, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "turnTo") end)(erlang:get({This, logUtil})).

