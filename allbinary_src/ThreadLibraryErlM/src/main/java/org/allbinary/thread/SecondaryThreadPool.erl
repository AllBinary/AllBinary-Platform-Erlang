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
% import org.allbinary.logic.string.StringUtil

-module('SecondaryThreadPool').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ThreadPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThreadPool', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'SecondaryThreadPool':new("Secondary", 1, erlang:get(allbinary_java:static_key('ThreadPool', 'NORMAL_PRIORITY')))),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SecondaryThreadPool', instance)).

new(PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PoolName, NumThreads, Priority),
    This.

'$init'(This, PoolName, NumThreads, Priority) when (is_list(PoolName) orelse PoolName =:= undefined), is_integer(NumThreads), is_integer(Priority) ->
        'ThreadPool':'$init'(This, PoolName, NumThreads, Priority),
        init_fields(This).

runTask(This, Task) ->
        (fun(Target_N65951) -> (erlang:get({Target_N65951, '$class'})):putF(Target_N65951, (fun(Target_N65971) -> (erlang:get({Target_N65971, '$class'})):toString(Target_N65971) end)((fun(Target_N65978) -> (erlang:get({Target_N65978, '$class'})):appendlong(Target_N65978, trunc(erlang:system_time(millisecond))) end)((fun(Target_N65985) -> (erlang:get({Target_N65985, '$class'})):append(Target_N65985, (fun(Target_N66006) -> (erlang:get({Target_N66006, '$class'})):toString(Target_N66006, Task) end)('StringUtil':getInstance())) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, threadPoolStrings}), 'ADD_TASK'})) end)(erlang:get({This, logUtil})),
        'ThreadPool':runTask(This, Task).

startTask(This, Task) ->
        (fun(Target_N66174) -> (erlang:get({Target_N66174, '$class'})):putF(Target_N66174, (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):toString(Target_N66194) end)((fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):appendlong(Target_N66201, trunc(erlang:system_time(millisecond))) end)((fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):append(Target_N66208, (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):toString(Target_N66259, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):append(Target_N66215, erlang:get({erlang:get({This, threadPoolStrings}), 'START_TASK'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

completedTask(This, Task) ->
        (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):putF(Target_N66401, (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):toString(Target_N66421) end)((fun(Target_N66428) -> (erlang:get({Target_N66428, '$class'})):appendlong(Target_N66428, trunc(erlang:system_time(millisecond))) end)((fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):append(Target_N66435, (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):toString(Target_N66486, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):append(Target_N66442, erlang:get({erlang:get({This, threadPoolStrings}), 'COMPLETE_TASK'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

