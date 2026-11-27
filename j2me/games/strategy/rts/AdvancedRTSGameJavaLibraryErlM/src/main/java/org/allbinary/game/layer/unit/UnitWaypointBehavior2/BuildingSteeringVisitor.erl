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
% package org.allbinary.game.layer.unit.UnitWaypointBehavior2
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
% import org.allbinary.game.layer.unit.UnitWaypointBehavior2

-module('BuildingSteeringVisitor').
-allbinary_package('org.allbinary.game.layer.unit.UnitWaypointBehavior2').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SteeringVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SteeringVisitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, positionList}, 'BasicArrayListD':new()),
    ok.


visit(This, AnyType) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            case ((fun(Target_N66597) -> (erlang:get({Target_N66597, '$class'})):size(Target_N66597) end)((erlang:get({This, '$class'})):getList(This)) > 0) of
                true ->
                AllbinaryLayer = (fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):get(Target_N66647, 0) end)((erlang:get({This, '$class'})):getList(This)),
                CellPosition = (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):get(Target_N66723, 0) end)((erlang:get({This, '$class'})):getPositionList(This)),
                Clear = (fun(Target_N66792) -> (erlang:get({Target_N66792, '$class'})):buildingChase(Target_N66792, AllbinaryLayer, CellPosition) end)(erlang:get({This, jouter})),
                case Clear of
                    true ->
                    (fun(Target_N66858) -> (erlang:get({Target_N66858, '$class'})):clear(Target_N66858) end)((erlang:get({This, '$class'})):getList(This)),
                    (fun(Target_N66881) -> (erlang:get({Target_N66881, '$class'})):clear(Target_N66881) end)(erlang:get({This, positionList})),
                    throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})});
                    false -> ok
                end,
                throw({'$return', erlang:get({'BooleanFactory':getInstance(), 'FALSE'})});
                false -> ok
            end,
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, "visit", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPositionList(This) ->
        erlang:get({This, positionList}).

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    'SteeringVisitor':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

