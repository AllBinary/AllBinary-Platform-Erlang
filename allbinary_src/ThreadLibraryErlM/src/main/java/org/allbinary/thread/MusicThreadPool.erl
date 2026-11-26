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
% package org.allbinary.thread
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('MusicThreadPool').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ThreadPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThreadPool', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'THREAD_POOL'}, 'ThreadPool':new("Music", 2, erlang:get(allbinary_java:static_key('ThreadPool', 'NORMAL_PRIORITY')))),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MusicThreadPool', 'THREAD_POOL')).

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
        (fun(Target_N65955) -> (erlang:get({Target_N65955, '$class'})):putF(Target_N65955, (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):toString(Target_N65975) end)((fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):appendlong(Target_N65982, trunc(erlang:system_time(millisecond))) end)((fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):append(Target_N65989, (fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):toString(Target_N66010, Task) end)('StringUtil':getInstance())) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, threadPoolStrings}), 'ADD_TASK'})) end)(erlang:get({This, logUtil})),
        'ThreadPool':runTask(This, Task).

startTask(This, Task) ->
        (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):putF(Target_N66178, (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):toString(Target_N66198) end)((fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):appendlong(Target_N66205, trunc(erlang:system_time(millisecond))) end)((fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):append(Target_N66212, (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):toString(Target_N66263, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):append(Target_N66219, erlang:get({erlang:get({This, threadPoolStrings}), 'START_TASK'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

completedTask(This, Task) ->
        (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):putF(Target_N66405, (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):toString(Target_N66425) end)((fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):appendlong(Target_N66432, trunc(erlang:system_time(millisecond))) end)((fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):append(Target_N66439, (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):toString(Target_N66490, Task) end)('StringUtil':getInstance())) end)((fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):append(Target_N66446, erlang:get({erlang:get({This, threadPoolStrings}), 'COMPLETE_TASK'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

