% Generated Code Do Not Modify
% package org.allbinary.thread

-module('ThreadObjectUtil').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'ThreadObjectUtil':new()),
    ok.

init_fields(This) ->
    put({This, 'NULL_PRIORITY_RUNNABLE'}, 'NullPriorityRunnable':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('ThreadObjectUtil', instance)).

notifyObject(This, AnyType) ->
        ok.

% throws Exception
waitObject(This, AnyType) ->
        ok.

% throws Exception
waitObjectFor(This, AnyType, Delay) when is_integer(Delay) ->
        ok.

processThread(This, Runnable) ->
        (get({Runnable, '$class'})):run(Runnable).

