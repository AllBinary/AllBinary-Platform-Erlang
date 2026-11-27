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
% import org.allbinary.game.layer.WaypointPathRunnableBase
% import org.allbinary.game.layer.MultipassWaypointPathRunnable.FirstRunnable
% import org.allbinary.game.layer.MultipassWaypointPathRunnable.SecondRunnable
% import org.allbinary.game.layer.MultipassWaypointPathRunnable.EndRunnable
% import org.allbinary.game.layer.MultipassWaypointPathRunnable.MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1
% import org.allbinary.game.layer.WaypointBehaviorBase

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
    erlang:put({This, list}, (fun(Target_N66195) -> (erlang:get({Target_N66195, '$class'})):getImmutableInstance(Target_N66195) end)(erlang:get({This, basicArrayListUtil}))),
    erlang:put({This, pathFindingInfo}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, 'FIRST_RUNNABLE'}, 'FirstRunnable':new(This, This)),
    erlang:put({This, 'SECOND_RUNNABLE'}, 'SecondRunnable':new(This, This)),
    erlang:put({This, 'END_RUNNABLE'}, 'EndRunnable':new(This, This)),
    erlang:put({This, 'ALREADY_ENDED_RUNNABLE'}, 'MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1':new()),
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
            (fun(Target_N66760) -> (erlang:get({Target_N66760, '$class'})):run(Target_N66760) end)(erlang:get({This, currentPassRunnable}))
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
            (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):start(Target_N67421, erlang:get({This, pathFindingLayer})) end)((fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):getWaypointRunnableLogHelper(Target_N67428) end)(erlang:get({This, pathFindingLayer}))),
            (erlang:get({This, '$class'})):reset2(This),
            GeographicMapCellPosition = (fun(Target_N67496) -> (erlang:get({Target_N67496, '$class'})):getCurrentGeographicMapCellPosition(Target_N67496) end)(erlang:get({This, pathFindingLayer})),
            case (GeographicMapCellPosition =:= undefined) of
                true ->
                erlang:error({'Exception', "Should never be running here"});
                false -> ok
            end,
            erlang:put({This, pathFindingInfo}, (fun(Target_N67599) -> (erlang:get({Target_N67599, '$class'})):getPathFindingInfo(Target_N67599, GeographicMapCellPosition) end)((fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):getWaypoint(Target_N67606) end)((fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):getWaypointBehavior(Target_N67613) end)(erlang:get({This, targetPathFindingLayer}))))),
            LocalPathFindingInfo = erlang:get({This, pathFindingInfo}),
            erlang:put({This, list}, (fun(Target_N67722) -> (erlang:get({Target_N67722, '$class'})):getPathsList(Target_N67722, GeographicMapCellPosition, LocalPathFindingInfo, erlang:get({This, multipassState})) end)((fun(Target_N67729) -> (erlang:get({Target_N67729, '$class'})):getWaypoint(Target_N67729) end)((fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):getWaypointBehavior(Target_N67736) end)(erlang:get({This, targetPathFindingLayer}))))),
            case (erlang:get({This, list}) =/= (fun(Target_N67811) -> (erlang:get({Target_N67811, '$class'})):getImmutableInstance(Target_N67811) end)(erlang:get({This, basicArrayListUtil}))) of
                true ->
                (fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):run(Target_N67877) end)(erlang:get({This, 'END_RUNNABLE'}));
                false ->
                erlang:put({This, currentPassRunnable}, erlang:get({This, 'SECOND_RUNNABLE'}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67965) -> (erlang:get({Target_N67965, '$class'})):put(Target_N67965, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (erlang:get({This, '$class'})):finish(This)
        end.

processSecondRunnable(This) ->
        try
            GeographicMapCellPosition = (fun(Target_N68145) -> (erlang:get({Target_N68145, '$class'})):getCurrentGeographicMapCellPosition(Target_N68145) end)(erlang:get({This, pathFindingLayer})),
            LocalPathFindingInfo = erlang:get({This, pathFindingInfo}),
            erlang:put({This, list}, (fun(Target_N68259) -> (erlang:get({Target_N68259, '$class'})):getPathsList(Target_N68259, GeographicMapCellPosition, LocalPathFindingInfo, erlang:get({This, multipassState})) end)((fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):getWaypoint(Target_N68266) end)((fun(Target_N68273) -> (erlang:get({Target_N68273, '$class'})):getWaypointBehavior(Target_N68273) end)(erlang:get({This, targetPathFindingLayer}))))),
            case (erlang:get({This, list}) =/= (fun(Target_N68344) -> (erlang:get({Target_N68344, '$class'})):getImmutableInstance(Target_N68344) end)(erlang:get({This, basicArrayListUtil}))) of
                true ->
                (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):run(Target_N68372) end)(erlang:get({This, 'END_RUNNABLE'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68460) -> (erlang:get({Target_N68460, '$class'})):put(Target_N68460, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (erlang:get({This, '$class'})):finish(This)
        end.

processEndRunnable(This) ->
        try
            WaypointBehavior = (fun(Target_N68640) -> (erlang:get({Target_N68640, '$class'})):getWaypointBehavior(Target_N68640) end)(erlang:get({This, pathFindingLayer})),
            (erlang:get({WaypointBehavior, '$class'})):setWaypointPathsList(WaypointBehavior, erlang:get({This, list})),
            (fun(Target_N68716) -> (erlang:get({Target_N68716, '$class'})):'end'(Target_N68716, erlang:get({This, pathFindingLayer})) end)((fun(Target_N68723) -> (erlang:get({Target_N68723, '$class'})):getWaypointRunnableLogHelper(Target_N68723) end)(erlang:get({This, pathFindingLayer})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68823) -> (erlang:get({Target_N68823, '$class'})):put(Target_N68823, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false)
        end,
        (erlang:get({This, '$class'})):finish(This).

