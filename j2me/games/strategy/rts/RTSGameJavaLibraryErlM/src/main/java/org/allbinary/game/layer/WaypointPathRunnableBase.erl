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
% package org.allbinary.game.layer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.thread.PriorityRunnable
% import org.allbinary.thread.RunnableInterface

-module('WaypointPathRunnableBase').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RunnableInterface
% implements PriorityRunnable
-allbinary_implements(['RunnableInterface', 'PriorityRunnable']).

init_fields(This) ->
    erlang:put({This, layerDistanceUtil}, 'LayerDistanceUtil':getInstance()),
    erlang:put({This, pathFindingLayer}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    erlang:put({This, targetPathFindingLayer}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    erlang:put({This, priorityP}, 'Integer':'MAX_VALUE'()),
    allbinary_java:init_field(This, runningP, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


isRunning(This) ->
        erlang:get({This, runningP}).

setRunning(This, IsRunning) when is_boolean(IsRunning) ->
        erlang:put({This, runningP}, IsRunning).

% throws Exception
setThread(This, Thread) ->
        ok.

setTargetLayer(This, WaypointLayer) ->
        erlang:put({This, targetPathFindingLayer}, WaypointLayer),
        (erlang:get({This, '$class'})):setPriority(This).

setPriority(This) ->
        PathFindingLayer = erlang:get({This, pathFindingLayer}),
        TargetLayer = erlang:get({This, targetPathFindingLayer}),
        case (TargetLayer =/= undefined) of
            true ->
            Distance = (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):getDistance(Target_N66392, TargetLayer, PathFindingLayer) end)(erlang:get({This, layerDistanceUtil})),
            DistanceCategory = (Distance div 70),
            erlang:put({This, priorityP}, DistanceCategory);
            false -> ok
        end.

getTargetLayer(This) ->
        erlang:get({This, targetPathFindingLayer}).

setUnitLayer(This, UnitLayer) ->
        erlang:put({This, pathFindingLayer}, UnitLayer).

getPriority(This) ->
        erlang:get({This, priorityP}).

isDone(This) ->
        true.

run(This) ->
        ok.

reset(This) ->
        ok.

