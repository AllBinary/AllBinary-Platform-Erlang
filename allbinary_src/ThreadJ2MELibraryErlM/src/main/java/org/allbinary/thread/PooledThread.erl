% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('PooledThread').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Thread']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Thread', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, threadObjectUtil}, 'ThreadObjectUtil':getInstance()),
    allbinary_java:init_field(This, threadPool, undefined),
    erlang:put({This, 'INTERRUPT_EXCEPTION'}, "Exit InterruptedException"),
    ok.


new(ThreadPool) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ThreadPool),
    This.

'$init'(This, ThreadPool) ->
        'Thread':'$init'(This, (erlang:get({ThreadPool, '$class'})):createName(ThreadPool)),
        init_fields(This),
        (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):putF(Target_N65936, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, threadPool}, ThreadPool).

run(This) ->
        (fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):threadStarted(Target_N66118) end)(erlang:get({This, threadPool})),
        try (fun Loop() -> case true of true ->
            erlang:put({local, ?MODULE, 'N66107', task2}, erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})),
            try
                erlang:put({local, ?MODULE, 'N66107', task2}, (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):getTask(Target_N66215) end)(erlang:get({This, threadPool}))),
                erlang:put({erlang:get({This, threadPool}), runningTask}, true),
                (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):startTask(Target_N66275, erlang:get({local, ?MODULE, 'N66107', task2})) end)(erlang:get({This, threadPool}))
            catch _:Ex when Ex =/= '$break', Ex =/= '$continue', (not is_tuple(Ex) orelse element(1, Ex) =/= '$return') ->
                erlang:put({local, ?MODULE, 'N66107', logUtil}, 'LogUtil':getInstance()),
                (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):putF(Target_N66371, erlang:get({This, 'INTERRUPT_EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({local, ?MODULE, 'N66107', logUtil})),
                throw('$break')
            end,
            case (erlang:get({local, ?MODULE, 'N66107', task2}) =:= erlang:get({erlang:get({This, threadObjectUtil}), 'NULL_PRIORITY_RUNNABLE'})) of
                true ->
                throw('$break');
                false -> ok
            end,
            try
                (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):run(Target_N66506) end)(erlang:get({local, ?MODULE, 'N66107', task2})),
                (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):completedTask(Target_N66526, erlang:get({local, ?MODULE, 'N66107', task2})) end)(erlang:get({This, threadPool})),
                erlang:put({erlang:get({This, threadPool}), runningTask}, false)
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                erlang:put({local, ?MODULE, 'N66107', logUtil}, 'LogUtil':getInstance()),
                (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):put(Target_N66658, (fun(Target_N66675) -> (erlang:get({Target_N66675, '$class'})):toString(Target_N66675) end)((fun(Target_N66682) -> (erlang:get({Target_N66682, '$class'})):append(Target_N66682, (fun(Target_N66733) -> (erlang:get({Target_N66733, '$class'})):toString(Target_N66733, erlang:get({local, ?MODULE, 'N66107', task2})) end)('StringUtil':getInstance())) end)((fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):append(Target_N66689, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({local, ?MODULE, 'N66107', logUtil}))
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):threadStopped(Target_N66841) end)(erlang:get({This, threadPool})).

