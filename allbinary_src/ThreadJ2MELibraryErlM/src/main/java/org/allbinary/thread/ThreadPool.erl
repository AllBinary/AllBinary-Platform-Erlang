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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('ThreadPool').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'ROOT_NAME'}, "-PooledThread-"),
    erlang:put({?MODULE, 'NORMAL_PRIORITY'}, 'Thread':'NORM_PRIORITY'()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'NULL_RUNNABLE'}, 'NullRunnable':getInstance()),
    erlang:put({This, threadPoolStrings}, 'ThreadPoolStrings':getInstance()),
    erlang:put({This, threadObjectUtil}, 'ThreadObjectUtil':getInstance()),
    allbinary_java:init_field(This, poolName, undefined),
    allbinary_java:init_field(This, priority, 0),
    erlang:put({This, isAlive}, false),
    erlang:put({This, taskQueue}, (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):getImmutableInstance(Target_N66198) end)('BasicArrayListUtil':getInstance())),
    allbinary_java:init_field(This, threadID, 0),
    allbinary_java:init_field(This, numThreads, 0),
    allbinary_java:init_field(This, runningTask, false),
    ok.


new(PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PoolName, NumThreads, Priority),
    This.

'$init'(This, PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
    init_fields(This),
        erlang:put({This, poolName}, PoolName),
        erlang:put({This, priority}, Priority),
        erlang:put({This, numThreads}, NumThreads).

init(This) ->
        case (not erlang:get({This, isAlive})) of
            true ->
            erlang:put({This, isAlive}, true),
            erlang:put({This, taskQueue}, 'BasicArrayListD':new()),
            erlang:put({local, ?MODULE, 'N66488', pooledThread}, undefined),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N66488', pooledThread}, 'PooledThread':new(This)),
                (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):setPriority(Target_N66653, erlang:get({This, priority})) end)(erlang:get({local, ?MODULE, 'N66488', pooledThread})),
                (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):start(Target_N66687) end)(erlang:get({local, ?MODULE, 'N66488', pooledThread}))
            end, lists:seq(0, erlang:get({This, numThreads}) - 1));
            false -> ok
        end.

% throws Exception
runAPriorityTask(This) ->
        erlang:error({'RuntimeException'}).

runTaskWithPriority(This, Task) ->
        begin % synchronized
            case (not erlang:get({This, isAlive})) of
                true ->
                (erlang:get({This, '$class'})):init(This);
                false -> ok
            end,
            case (Task =/= undefined) of
                true ->
                Size = (fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):size(Target_N66945) end)(erlang:get({This, taskQueue})),
                erlang:put({local, ?MODULE, 'N66845', runnable}, undefined),
                erlang:put({local, ?MODULE, 'N66845', lowerPriorityRunnable}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})),
                try lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N66845', runnable}, (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):get(Target_N67079, Index) end)(erlang:get({This, taskQueue}))),
                    case ((fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):getPriority(Target_N67127) end)(erlang:get({local, ?MODULE, 'N66845', runnable})) > (erlang:get({Task, '$class'})):getPriority(Task)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66845', lowerPriorityRunnable}, erlang:get({local, ?MODULE, 'N66845', runnable})),
                        throw('$break');
                        false -> ok
                    end
                end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
                case (erlang:get({local, ?MODULE, 'N66845', lowerPriorityRunnable}) =:= erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})) of
                    true ->
                    (fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):add(Target_N67426, Task) end)(erlang:get({This, taskQueue}));
                    false ->
                    erlang:put({local, ?MODULE, 'N66845', index}, (fun(Target_N67324) -> (erlang:get({Target_N67324, '$class'})):indexOf(Target_N67324, erlang:get({local, ?MODULE, 'N66845', lowerPriorityRunnable})) end)(erlang:get({This, taskQueue}))),
                    (fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):addAt(Target_N67373, erlang:get({local, ?MODULE, 'N66845', index}), Task) end)(erlang:get({This, taskQueue}))
                end,
                (erlang:get({This, '$class'})):notify(This);
                false -> ok
            end
        end.

runTask(This, Task) ->
        begin % synchronized
            case (not erlang:get({This, isAlive})) of
                true ->
                (erlang:get({This, '$class'})):init(This);
                false -> ok
            end,
            case (Task =/= undefined) of
                true ->
                (fun(Target_N67617) -> (erlang:get({Target_N67617, '$class'})):add(Target_N67617, Task) end)(erlang:get({This, taskQueue})),
                (erlang:get({This, '$class'})):notify(This);
                false -> ok
            end
        end.

% throws InterruptedException
getTask(This) ->
        try
        begin % synchronized
            (fun Loop() -> case ((fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):size(Target_N67807) end)(erlang:get({This, taskQueue})) =:= 0) of true ->
                case (not erlang:get({This, isAlive})) of
                    true ->
                    throw({'$return', erlang:get({This, 'NULL_RUNNABLE'})});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):wait(This),
                Loop();
            false -> ok end end)(),
            Runnable = (fun(Target_N67853) -> (erlang:get({Target_N67853, '$class'})):removeAt(Target_N67853, 0) end)(erlang:get({This, taskQueue})),
            throw({'$return', Runnable})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        begin % synchronized
            case erlang:get({This, isAlive}) of
                true ->
                (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):clear(Target_N67993) end)(erlang:get({This, taskQueue}));
                false -> ok
            end
        end.

close(This) ->
        begin % synchronized
            case erlang:get({This, isAlive}) of
                true ->
                erlang:put({This, isAlive}, false),
                (fun(Target_N68105) -> (erlang:get({Target_N68105, '$class'})):clear(Target_N68105) end)(erlang:get({This, taskQueue}));
                false -> ok
            end
        end.

join(This) ->
        begin % synchronized
            erlang:put({This, isAlive}, false),
            (fun(Target_N68198) -> (erlang:get({Target_N68198, '$class'})):clear(Target_N68198) end)(erlang:get({This, taskQueue})),
            (erlang:get({This, '$class'})):notifyAll(This)
        end.

isBusy(This) ->
        try
        case (not erlang:get({This, isAlive})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case ((fun(Target_N68310) -> (erlang:get({Target_N68310, '$class'})):size(Target_N68310) end)(erlang:get({This, taskQueue})) > 0) of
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
            (fun(Target_N68490) -> (erlang:get({Target_N68490, '$class'})):clear(Target_N68490) end)(erlang:get({This, taskQueue}));
            false -> ok
        end.

startTask(This, Task) ->
        ok.

completedTask(This, Task) ->
        ok.

createName(This) ->
        (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):toString(Target_N68637) end)((fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):appendint(Target_N68644, allbinary_java:first(erlang:get({This, threadID}), erlang:put({This, threadID}, erlang:get({This, threadID}) + 1))) end)((fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):append(Target_N68651, erlang:get(allbinary_java:static_key('ThreadPool', 'ROOT_NAME'))) end)((fun(Target_N68658) -> (erlang:get({Target_N68658, '$class'})):append(Target_N68658, erlang:get({This, poolName})) end)('StringMaker':new())))).

