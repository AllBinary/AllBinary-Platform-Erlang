% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

-module('WaypointPathRunnable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointPathRunnableBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointPathRunnableBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'WaypointPathRunnableBase':'$init'(This),
    init_fields(This),
        ok.

run(This) ->
        try
            (fun(Target_N65785) -> (erlang:get({Target_N65785, '$class'})):start(Target_N65785, erlang:get({This, pathFindingLayer})) end)((fun(Target_N65792) -> (erlang:get({Target_N65792, '$class'})):getWaypointRunnableLogHelper(Target_N65792) end)(erlang:get({This, pathFindingLayer}))),
            WaypointBehavior = (fun(Target_N65849) -> (erlang:get({Target_N65849, '$class'})):getWaypointBehavior(Target_N65849) end)(erlang:get({This, pathFindingLayer})),
            GeographicMapCellPosition = (fun(Target_N65902) -> (erlang:get({Target_N65902, '$class'})):getCurrentGeographicMapCellPosition(Target_N65902) end)(erlang:get({This, pathFindingLayer})),
            case (GeographicMapCellPosition =:= undefined) of
                true ->
                erlang:error({'Exception', "Should never be running here"});
                false -> ok
            end,
            (erlang:get({WaypointBehavior, '$class'})):setWaypointPathsList(WaypointBehavior, (fun(Target_N66007) -> (erlang:get({Target_N66007, '$class'})):getPathsListRunnable(Target_N66007, GeographicMapCellPosition) end)((fun(Target_N66014) -> (erlang:get({Target_N66014, '$class'})):getWaypoint(Target_N66014) end)((fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):getWaypointBehavior(Target_N66021) end)(erlang:get({This, targetPathFindingLayer}))))),
            (fun(Target_N66059) -> (erlang:get({Target_N66059, '$class'})):'end'(Target_N66059, erlang:get({This, pathFindingLayer})) end)((fun(Target_N66066) -> (erlang:get({Target_N66066, '$class'})):getWaypointRunnableLogHelper(Target_N66066) end)(erlang:get({This, pathFindingLayer}))),
            timer:sleep((15 + ((erlang:get({This, priorityP}) * 2))))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):put(Target_N66234, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false)
        end.

isDone(This) ->
        true.

