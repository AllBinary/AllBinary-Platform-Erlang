% Generated Code Do Not Modify
% package org.allbinary.logic.util.cache

-module('PoolTypeFactory').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PoolTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'VECTOR_POOL'}, 'PoolType':new(erlang:get({'CacheTypeFactory':getInstance(), 'NO_CACHE'}))),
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
        erlang:get(allbinary_java:static_key('PoolTypeFactory', instance)).

