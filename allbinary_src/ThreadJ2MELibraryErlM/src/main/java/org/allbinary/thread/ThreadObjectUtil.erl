% Generated Code Do Not Modify
% package org.allbinary.thread
% import org.allbinary.TsUtil

-module('ThreadObjectUtil').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ThreadObjectUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_PRIORITY_RUNNABLE'}, 'NullPriorityRunnable':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ThreadObjectUtil', instance)).

notifyObject(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):notify(AnyType).

% throws Exception
waitObject(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):wait(AnyType).

% throws Exception
waitObjectFor(This, AnyType, Delay) when is_integer(Delay) ->
        (fun(Target_N65896) -> (erlang:get({Target_N65896, '$class'})):waitFor(Target_N65896, AnyType, Delay) end)('TsUtil':getInstance()).

processThread(This, Runnable) ->
        Thread = 'Thread':new(Runnable),
        (erlang:get({Thread, '$class'})):start(Thread).

