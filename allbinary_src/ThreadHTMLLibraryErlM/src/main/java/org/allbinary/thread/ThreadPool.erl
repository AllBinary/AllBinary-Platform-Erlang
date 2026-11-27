%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.thread
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('ThreadPool').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NORMAL_PRIORITY'}, 5),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'NULL_RUNNABLE'}, 'NullRunnable':getInstance()),
    erlang:put({This, threadPoolStrings}, 'ThreadPoolStrings':getInstance()),
    erlang:put({This, threadObjectUtil}, 'ThreadObjectUtil':getInstance()),
    allbinary_java:init_field(This, isAlive, false),
    erlang:put({This, taskQueue}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, numThreads, 0),
    allbinary_java:init_field(This, runningTask, false),
    erlang:put({This, currentPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})),
    ok.


new(PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PoolName, NumThreads, Priority),
    This.

'$init'(This, PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
    init_fields(This),
        ok.

% throws Exception
runAPriorityTask(This) ->
        try
        case (not (fun(Target_N66265) -> (erlang:get({Target_N66265, '$class'})):isDone(Target_N66265) end)(erlang:get({This, currentPriorityRunnable}))) of
            true ->
            (fun(Target_N66528) -> (erlang:get({Target_N66528, '$class'})):run(Target_N66528) end)(erlang:get({This, currentPriorityRunnable}));
            false ->
            Runnable = (erlang:get({This, '$class'})):getTask(This),
            case (Runnable =:= erlang:get({This, 'NULL_RUNNABLE'})) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({This, currentPriorityRunnable}, Runnable),
            case (not (erlang:get({This, currentPriorityRunnable}) =:= erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'}))) of
                true ->
                (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):reset(Target_N66468) end)(erlang:get({This, currentPriorityRunnable})),
                (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):run(Target_N66495) end)(erlang:get({This, currentPriorityRunnable}));
                false -> ok
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
runATask(This) ->
        Runnable = (erlang:get({This, '$class'})):getTask(This),
        case (Runnable =/= undefined) of
            true ->
            (erlang:get({Runnable, '$class'})):run(Runnable);
            false -> ok
        end.

init(This) ->
    allbinary_cooperative_pool:init(This, 'BasicArrayListD').

runTaskWithPriority(This, Task) ->
        case (not erlang:get({This, isAlive})) of
            true ->
            (erlang:get({This, '$class'})):init(This);
            false -> ok
        end,
        case (Task =/= undefined) of
            true ->
            Size = (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):size(Target_N66904) end)(erlang:get({This, taskQueue})),
            erlang:put({local, ?MODULE, 'N66812', runnable}, undefined),
            erlang:put({local, ?MODULE, 'N66812', lowerPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})),
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66812', runnable}, (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):get(Target_N67038, Index) end)(erlang:get({This, taskQueue}))),
                case ((fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):getPriority(Target_N67086) end)(erlang:get({local, ?MODULE, 'N66812', runnable})) > (erlang:get({Task, '$class'})):getPriority(Task)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66812', lowerPriorityRunnable}, erlang:get({local, ?MODULE, 'N66812', runnable})),
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
            case (erlang:get({local, ?MODULE, 'N66812', lowerPriorityRunnable}) =:= erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})) of
                true ->
                (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):add(Target_N67385, Task) end)(erlang:get({This, taskQueue}));
                false ->
                erlang:put({local, ?MODULE, 'N66812', index}, (fun(Target_N67283) -> (erlang:get({Target_N67283, '$class'})):indexOf(Target_N67283, erlang:get({local, ?MODULE, 'N66812', lowerPriorityRunnable})) end)(erlang:get({This, taskQueue}))),
                (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):addAt(Target_N67332, erlang:get({local, ?MODULE, 'N66812', index}), Task) end)(erlang:get({This, taskQueue}))
            end;
            false -> ok
        end.

runTask(This, Task) ->
        case (not erlang:get({This, isAlive})) of
            true ->
            (erlang:get({This, '$class'})):init(This);
            false -> ok
        end,
        case (Task =/= undefined) of
            true ->
            (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):add(Target_N67547, Task) end)(erlang:get({This, taskQueue}));
            false -> ok
        end.

% throws InterruptedException
getTask(This) ->
        try
        case (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):isEmpty(Target_N67644) end)(erlang:get({This, taskQueue})) of
            true ->
            throw({'$return', erlang:get({This, 'NULL_RUNNABLE'})});
            false -> ok
        end,
        (fun(Target_N67692) -> (erlang:get({Target_N67692, '$class'})):removeAt(Target_N67692, 0) end)(erlang:get({This, taskQueue}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        (fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):clear(Target_N67780) end)(erlang:get({This, taskQueue})).

close(This) ->
        case erlang:get({This, isAlive}) of
            true ->
            erlang:put({This, isAlive}, false),
            (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):clear(Target_N67875) end)(erlang:get({This, taskQueue})),
            erlang:put({This, currentPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'}));
            false -> ok
        end.

join(This) ->
        erlang:put({This, isAlive}, false),
        (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):clear(Target_N67993) end)(erlang:get({This, taskQueue})),
        erlang:put({This, currentPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})).

isBusy(This) ->
        try
        case (not erlang:get({This, isAlive})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case ((fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):size(Target_N68119) end)(erlang:get({This, taskQueue})) > 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case erlang:get({This, runningTask}) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

threadStarted(This) ->
        ok.

threadStopped(This) ->
        case (erlang:get({This, numThreads}) =:= 1) of
            true ->
            erlang:put({This, isAlive}, false),
            (fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):clear(Target_N68299) end)(erlang:get({This, taskQueue})),
            erlang:put({This, currentPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'}));
            false -> ok
        end.

startTask(This, Task) ->
        ok.

completedTask(This, Task) ->
        ok.
notify(This) -> allbinary_cooperative_pool:notify(This).

notifyAll(This) -> allbinary_cooperative_pool:notify(This).

runNext(This) -> allbinary_cooperative_pool:run_next(This, 'BasicArrayListD').

runPending() -> allbinary_cooperative_pool:run_pending().


