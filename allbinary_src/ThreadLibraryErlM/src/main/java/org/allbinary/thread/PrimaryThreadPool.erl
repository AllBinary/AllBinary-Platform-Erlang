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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('PrimaryThreadPool').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ThreadPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThreadPool', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'THREAD_POOL'}, 'ThreadPool':new("Primary", 1, erlang:get(allbinary_java:static_key('ThreadPool', 'NORMAL_PRIORITY')))),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PrimaryThreadPool', 'THREAD_POOL')).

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
        (fun(Target_N65920) -> (erlang:get({Target_N65920, '$class'})):putF(Target_N65920, (fun(Target_N65940) -> (erlang:get({Target_N65940, '$class'})):toString(Target_N65940) end)((fun(Target_N65947) -> (erlang:get({Target_N65947, '$class'})):appendlong(Target_N65947, trunc(erlang:system_time(millisecond))) end)((fun(Target_N65954) -> (erlang:get({Target_N65954, '$class'})):append(Target_N65954, (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):toString(Target_N65975, Task) end)('StringUtil':getInstance())) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, threadPoolStrings}), 'ADD_TASK'})) end)(erlang:get({This, logUtil})),
        'ThreadPool':runTask(This, Task).

startTask(This, Task) ->
        (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):putF(Target_N66143, (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):toString(Target_N66163) end)((fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):append(Target_N66170, (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):toString(Target_N66221, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):append(Target_N66177, erlang:get({erlang:get({This, threadPoolStrings}), 'START_TASK'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

completedTask(This, Task) ->
        (fun(Target_N66343) -> (erlang:get({Target_N66343, '$class'})):putF(Target_N66343, (fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):toString(Target_N66363) end)((fun(Target_N66370) -> (erlang:get({Target_N66370, '$class'})):append(Target_N66370, (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):toString(Target_N66421, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):append(Target_N66377, erlang:get({erlang:get({This, threadPoolStrings}), 'COMPLETE_TASK'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

