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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition
% import org.allbinary.game.layer.geological.resources.GeologicalResource
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.game.layer.unit.UnitWaypointBehavior
% import org.allbinary.media.audio.WorkSound
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('WorkWaypoint').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Waypoint']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Waypoint', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'ID'}, (fun(Target_N65925) -> (erlang:get({Target_N65925, '$class'})):getAt(Target_N65925, 25) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    ok.


new(OwnerLayer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayer),
    This.

'$init'(This, OwnerLayer) ->
        'Waypoint':'$init'(This, OwnerLayer, 'WorkSound':getInstance()),
        init_fields(This).

% throws Exception
visit(This, UnitLayer) ->
        try
        case (array:get(0, (erlang:get({UnitLayer, '$class'})):getGroupInterface(UnitLayer)) =/= array:get(0, (fun(Target_N66109) -> (erlang:get({Target_N66109, '$class'})):getGroupInterface(Target_N66109) end)(erlang:get({This, ownerLayer})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):size(Target_N66163) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
        case (Size > 0) of
            true ->
            OccupyList = (fun(Target_N66237) -> (erlang:get({Target_N66237, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N66237) end)((fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):getGeographicMapCellPositionArea(Target_N66244) end)(erlang:get({This, ownerLayer}))),
            erlang:put({local, ?MODULE, 'N66063', outOfResources}, true),
            erlang:put({local, ?MODULE, 'N66063', geologicalGeographicMapCellPosition}, undefined),
            erlang:put({local, ?MODULE, 'N66063', geologicalResource}, undefined),
            erlang:put({local, ?MODULE, 'N66063', index}, (erlang:get({OccupyList, '$class'})):size(OccupyList)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66063', index}, erlang:get({local, ?MODULE, 'N66063', index}) - 1), erlang:get({local, ?MODULE, 'N66063', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N66063', geologicalGeographicMapCellPosition}, (erlang:get({OccupyList, '$class'})):get(OccupyList, erlang:get({local, ?MODULE, 'N66063', index}))),
                erlang:put({local, ?MODULE, 'N66063', geologicalResource}, (fun(Target_N66444) -> (erlang:get({Target_N66444, '$class'})):getGeologicalResource(Target_N66444) end)(erlang:get({local, ?MODULE, 'N66063', geologicalGeographicMapCellPosition}))),
                case ((fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):getTotal(Target_N66469) end)(erlang:get({local, ?MODULE, 'N66063', geologicalResource})) >= 1) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66063', outOfResources}, false),
                    MaxResourceLoad = trunc((erlang:get({UnitLayer, '$class'})):getMaxResourceLoad(UnitLayer)),
                    (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):remove(Target_N66577, MaxResourceLoad) end)(erlang:get({local, ?MODULE, 'N66063', geologicalResource})),
                    (erlang:get({UnitLayer, '$class'})):setLoad(UnitLayer, MaxResourceLoad);
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            WaypointInfoHudPaintable = (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):getHudPaintable(Target_N66723) end)(erlang:get({This, ownerLayer})),
            case (erlang:get({This, ownerLayer}) =:= (erlang:get({WaypointInfoHudPaintable, '$class'})):getRtsLayer(WaypointInfoHudPaintable)) of
                true ->
                (erlang:get({WaypointInfoHudPaintable, '$class'})):updateSelectionInfo(WaypointInfoHudPaintable);
                false -> ok
            end,
            case (not erlang:get({local, ?MODULE, 'N66063', outOfResources})) of
                true ->
                UnitWaypointBehavior = (erlang:get({UnitLayer, '$class'})):getWaypointBehavior(UnitLayer),
                erlang:put({local, ?MODULE, 'N66063', rtsLayer}, undefined),
                try (fun Loop() -> case ((fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):size(Target_N67127) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)) > 0) of true ->
                    erlang:put({local, ?MODULE, 'N66063', rtsLayer}, (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):get(Target_N66978, 0) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This))),
                    case (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):isDestroyed(Target_N67018) end)(erlang:get({local, ?MODULE, 'N66063', rtsLayer})) of
                        true ->
                        (fun(Target_N67087) -> (erlang:get({Target_N67087, '$class'})):remove(Target_N67087, erlang:get({local, ?MODULE, 'N66063', rtsLayer})) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This));
                        false ->
                        (erlang:get({UnitWaypointBehavior, '$class'})):insertWaypoint(UnitWaypointBehavior, 0, erlang:get({local, ?MODULE, 'N66063', rtsLayer})),
                        throw('$break')
                    end,
                    Loop();
                false -> ok end end)() catch throw:'$break' -> ok end;
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getType(This) ->
        2.

