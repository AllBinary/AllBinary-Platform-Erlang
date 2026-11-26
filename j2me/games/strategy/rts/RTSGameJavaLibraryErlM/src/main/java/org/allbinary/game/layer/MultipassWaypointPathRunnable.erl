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
% import org.allbinary.logic.NullUtil
% import org.allbinary.thread.ARunnable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.pathfinding.MultipassState
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('MultipassWaypointPathRunnable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointPathRunnableBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointPathRunnableBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, multipassState}, 'MultipassState':new()),
    erlang:put({This, done}, false),
    erlang:put({This, list}, (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):getImmutableInstance(Target_N66069) end)(erlang:get({This, basicArrayListUtil}))),
    erlang:put({This, pathFindingInfo}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, 'FIRST_RUNNABLE'}, 'FirstRunnable':new(This)),
    erlang:put({This, 'SECOND_RUNNABLE'}, 'SecondRunnable':new(This)),
    erlang:put({This, 'END_RUNNABLE'}, 'EndRunnable':new(This)),
    erlang:put({This, 'ALREADY_ENDED_RUNNABLE'}, 'ARunnable':new() % Java anonymous class body: implement it as a module
%         ok % run
),
    erlang:put({This, currentPassRunnable}, erlang:get({This, 'FIRST_RUNNABLE'})),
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

setRunning(This, IsRunning) when is_boolean(IsRunning) ->
        erlang:put({This, runningP}, IsRunning),
        case erlang:get({This, runningP}) of
            true ->
            (erlang:get({This, '$class'})):reset(This),
            erlang:put({This, done}, false);
            false -> ok
        end;
setRunning(This, Argument1) ->
    'WaypointPathRunnableBase':setRunning(This, Argument1).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            (fun(Target_N67266) -> (erlang:get({Target_N67266, '$class'})):run(Target_N67266) end)(erlang:get({This, currentPassRunnable}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E),
            (erlang:get({This, '$class'})):setRunning(This, false)
        end.

reset2(This) ->
        erlang:put({erlang:get({This, multipassState}), step}, 0),
        erlang:put({erlang:get({This, multipassState}), iteration}, 0),
        erlang:put({erlang:get({This, multipassState}), iteration2}, 0),
        erlang:put({This, pathFindingInfo}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})).

finish(This) ->
        (erlang:get({This, '$class'})):reset2(This),
        erlang:put({This, currentPassRunnable}, erlang:get({This, 'ALREADY_ENDED_RUNNABLE'})),
        erlang:put({This, done}, true).

isDone(This) ->
        erlang:get({This, done}).

reset(This) ->
        (erlang:get({This, '$class'})):reset2(This),
        erlang:put({This, currentPassRunnable}, erlang:get({This, 'FIRST_RUNNABLE'})),
        erlang:put({This, done}, false).

processFirstRunnable(This) ->
        try
            (fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):start(Target_N67927, erlang:get({This, pathFindingLayer})) end)((fun(Target_N67934) -> (erlang:get({Target_N67934, '$class'})):getWaypointRunnableLogHelper(Target_N67934) end)(erlang:get({This, pathFindingLayer}))),
            (erlang:get({This, '$class'})):reset2(This),
            GeographicMapCellPosition = (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):getCurrentGeographicMapCellPosition(Target_N68002) end)(erlang:get({This, pathFindingLayer})),
            case (GeographicMapCellPosition =:= undefined) of
                true ->
                erlang:error({'Exception', "Should never be running here"});
                false -> ok
            end,
            erlang:put({This, pathFindingInfo}, (fun(Target_N68105) -> (erlang:get({Target_N68105, '$class'})):getPathFindingInfo(Target_N68105, GeographicMapCellPosition) end)((fun(Target_N68112) -> (erlang:get({Target_N68112, '$class'})):getWaypoint(Target_N68112) end)((fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):getWaypointBehavior(Target_N68119) end)(erlang:get({This, targetPathFindingLayer}))))),
            LocalPathFindingInfo = erlang:get({This, pathFindingInfo}),
            erlang:put({This, list}, (fun(Target_N68228) -> (erlang:get({Target_N68228, '$class'})):getPathsList(Target_N68228, GeographicMapCellPosition, LocalPathFindingInfo, erlang:get({This, multipassState})) end)((fun(Target_N68235) -> (erlang:get({Target_N68235, '$class'})):getWaypoint(Target_N68235) end)((fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):getWaypointBehavior(Target_N68242) end)(erlang:get({This, targetPathFindingLayer}))))),
            case (erlang:get({This, list}) =/= (fun(Target_N68317) -> (erlang:get({Target_N68317, '$class'})):getImmutableInstance(Target_N68317) end)(erlang:get({This, basicArrayListUtil}))) of
                true ->
                (fun(Target_N68383) -> (erlang:get({Target_N68383, '$class'})):run(Target_N68383) end)(erlang:get({This, 'END_RUNNABLE'}));
                false ->
                erlang:put({This, currentPassRunnable}, erlang:get({This, 'SECOND_RUNNABLE'}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):put(Target_N68471, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (erlang:get({This, '$class'})):finish(This)
        end.

processSecondRunnable(This) ->
        try
            GeographicMapCellPosition = (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):getCurrentGeographicMapCellPosition(Target_N68651) end)(erlang:get({This, pathFindingLayer})),
            LocalPathFindingInfo = erlang:get({This, pathFindingInfo}),
            erlang:put({This, list}, (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):getPathsList(Target_N68765, GeographicMapCellPosition, LocalPathFindingInfo, erlang:get({This, multipassState})) end)((fun(Target_N68772) -> (erlang:get({Target_N68772, '$class'})):getWaypoint(Target_N68772) end)((fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):getWaypointBehavior(Target_N68779) end)(erlang:get({This, targetPathFindingLayer}))))),
            case (erlang:get({This, list}) =/= (fun(Target_N68850) -> (erlang:get({Target_N68850, '$class'})):getImmutableInstance(Target_N68850) end)(erlang:get({This, basicArrayListUtil}))) of
                true ->
                (fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):run(Target_N68878) end)(erlang:get({This, 'END_RUNNABLE'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68966) -> (erlang:get({Target_N68966, '$class'})):put(Target_N68966, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (erlang:get({This, '$class'})):finish(This)
        end.

processEndRunnable(This) ->
        try
            WaypointBehavior = (fun(Target_N69146) -> (erlang:get({Target_N69146, '$class'})):getWaypointBehavior(Target_N69146) end)(erlang:get({This, pathFindingLayer})),
            (erlang:get({WaypointBehavior, '$class'})):setWaypointPathsList(WaypointBehavior, erlang:get({This, list})),
            (fun(Target_N69222) -> (erlang:get({Target_N69222, '$class'})):'end'(Target_N69222, erlang:get({This, pathFindingLayer})) end)((fun(Target_N69229) -> (erlang:get({Target_N69229, '$class'})):getWaypointRunnableLogHelper(Target_N69229) end)(erlang:get({This, pathFindingLayer})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N69329) -> (erlang:get({Target_N69329, '$class'})):put(Target_N69329, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false)
        end,
        (erlang:get({This, '$class'})):finish(This).
% Java nested class FirstRunnable: move it to its own module 'FirstRunnable'
% Java nested class SecondRunnable: move it to its own module 'SecondRunnable'
% Java nested class EndRunnable: move it to its own module 'EndRunnable'

