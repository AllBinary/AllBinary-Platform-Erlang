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
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.util.BasicArrayList

-module('WaypointSelectedLogHelper').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointLogHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointLogHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'WaypointSelectedLogHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'WaypointLogHelper':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('WaypointSelectedLogHelper', instanceC)).

onWaypointEvent(This, AssociatedAdvancedRTSGameLayer, AdvancedRTSGameLayer) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " onWaypointEvent: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AdvancedRTSGameLayer, '$class'})):getName(AdvancedRTSGameLayer)),
        case ((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " With Parent: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66408) -> (erlang:get({Target_N66408, '$class'})):getName(Target_N66408) end)((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer)));
            false -> ok
        end,
        (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):putF(Target_N66441, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "onWaypointEvent") end)(erlang:get({This, logUtil})).

addWaypointFromBuilding(This, AssociatedAdvancedRTSGameLayer, AdvancedRTSGameLayer) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Adding Waypoint: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AdvancedRTSGameLayer, '$class'})):getName(AdvancedRTSGameLayer)),
        case ((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " With Parent: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):getName(Target_N66808) end)((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer)));
            false -> ok
        end,
        (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):putF(Target_N66841, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: onWaypointEvent") end)(erlang:get({This, logUtil})).

addWaypointFromBuildingList(This, AssociatedAdvancedRTSGameLayer, AdvancedRTSGameLayer, List) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Waypoints: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):toString(Target_N67106, List) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):putF(Target_N67142, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: onWaypointEvent") end)(erlang:get({This, logUtil})).

insertWaypoint(This, AssociatedAdvancedRTSGameLayer, Index, RtsLayer, WaypointName) when is_integer(Index), (is_list(WaypointName) orelse WaypointName =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, WaypointName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Insert: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({RtsLayer, '$class'})):getName(RtsLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " for Waypoint: "),
        (fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):putF(Target_N67553, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: insertWaypoint") end)(erlang:get({This, logUtil}));
insertWaypoint(This, Argument1, Argument2, Argument3, Argument4) ->
    'WaypointLogHelper':insertWaypoint(This, Argument1, Argument2, Argument3, Argument4).

insertWaypointList(This, AssociatedAdvancedRTSGameLayer, Index, RtsLayer, WaypointName, List) when is_integer(Index), (is_list(WaypointName) orelse WaypointName =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, WaypointName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Insert: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({RtsLayer, '$class'})):getName(RtsLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Waypoints: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67994) -> (erlang:get({Target_N67994, '$class'})):toString(Target_N67994, List) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N68030) -> (erlang:get({Target_N68030, '$class'})):putF(Target_N68030, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: insertWaypoint") end)(erlang:get({This, logUtil}));
insertWaypointList(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'WaypointLogHelper':insertWaypointList(This, Argument1, Argument2, Argument3, Argument4, Argument5).

setRandomGeographicMapCellHistoryList(This, AssociatedAdvancedRTSGameLayer, PathsList) ->
        Size = (erlang:get({PathsList, '$class'})):size(PathsList),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'START'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " -> "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68529) -> (erlang:get({Target_N68529, '$class'})):toString(Target_N68529, PathsList) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N68565) -> (erlang:get({Target_N68565, '$class'})):putF(Target_N68565, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selected: setRandomGeographicMapCellHistory") end)(erlang:get({This, logUtil})).

moveAwayFromBuilding(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N68701) -> (erlang:get({Target_N68701, '$class'})):putF(Target_N68701, (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):toString(Target_N68721) end)((fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):append(Target_N68728, " Trying to move away from building") end)((fun(Target_N68735) -> (erlang:get({Target_N68735, '$class'})):append(Target_N68735, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "selected: moveAwayFromBuilding") end)(erlang:get({This, logUtil})).

needToMove(This, AssociatedAdvancedRTSGameLayer, UnitWaypointBehavior) ->
        (fun(Target_N68859) -> (erlang:get({Target_N68859, '$class'})):putF(Target_N68859, (fun(Target_N68879) -> (erlang:get({Target_N68879, '$class'})):toString(Target_N68879) end)((fun(Target_N68886) -> (erlang:get({Target_N68886, '$class'})):append(Target_N68886, (erlang:get({UnitWaypointBehavior, '$class'})):getMovementLogicAsString(UnitWaypointBehavior)) end)((fun(Target_N68893) -> (erlang:get({Target_N68893, '$class'})):append(Target_N68893, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "needToMove") end)(erlang:get({This, logUtil})).

setRandomGeographicMapCellHistory(This, AssociatedAdvancedRTSGameLayer) ->
        (fun(Target_N69053) -> (erlang:get({Target_N69053, '$class'})):putF(Target_N69053, (fun(Target_N69073) -> (erlang:get({Target_N69073, '$class'})):toString(Target_N69073) end)((fun(Target_N69080) -> (erlang:get({Target_N69080, '$class'})):append(Target_N69080, " pathsList is null") end)((fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):append(Target_N69087, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new()))), This, "setRandomGeographicMapCellHistory") end)(erlang:get({This, logUtil})).

setCurrentPathGeographicMapCellPosition(This, AssociatedAdvancedRTSGameLayer, ExistingCurrentPathGeographicMapCellPosition, CurrentPathGeographicMapCellPosition) ->
        case (ExistingCurrentPathGeographicMapCellPosition =:= undefined) of
            true ->
            (fun(Target_N69230) -> (erlang:get({Target_N69230, '$class'})):putF(Target_N69230, (fun(Target_N69250) -> (erlang:get({Target_N69250, '$class'})):toString(Target_N69250) end)((fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):append(Target_N69257, (fun(Target_N69320) -> (erlang:get({Target_N69320, '$class'})):toString(Target_N69320, CurrentPathGeographicMapCellPosition) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69264) -> (erlang:get({Target_N69264, '$class'})):append(Target_N69264, " currentPathGeographicMapCellPosition: ") end)((fun(Target_N69271) -> (erlang:get({Target_N69271, '$class'})):append(Target_N69271, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new())))), This, "setCurrentPathGeographicMapCellPosition") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

setNextUnvisitedPathGeographicMapCellPosition(This, AssociatedAdvancedRTSGameLayer, ExistingNextUnvisitedPathGeographicMapCellPosition, NextUnvisitedPathGeographicMapCellPosition) ->
        case (ExistingNextUnvisitedPathGeographicMapCellPosition =/= NextUnvisitedPathGeographicMapCellPosition) of
            true ->
            (fun(Target_N69502) -> (erlang:get({Target_N69502, '$class'})):putF(Target_N69502, (fun(Target_N69522) -> (erlang:get({Target_N69522, '$class'})):toString(Target_N69522) end)((fun(Target_N69529) -> (erlang:get({Target_N69529, '$class'})):append(Target_N69529, (fun(Target_N69592) -> (erlang:get({Target_N69592, '$class'})):toString(Target_N69592, NextUnvisitedPathGeographicMapCellPosition) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69536) -> (erlang:get({Target_N69536, '$class'})):append(Target_N69536, " nextUnvisitedPathGeographicMapCellPosition: ") end)((fun(Target_N69543) -> (erlang:get({Target_N69543, '$class'})):append(Target_N69543, (erlang:get({AssociatedAdvancedRTSGameLayer, '$class'})):getName(AssociatedAdvancedRTSGameLayer)) end)('StringMaker':new())))), This, "setNextUnvisitedPathGeographicMapCellPosition") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

