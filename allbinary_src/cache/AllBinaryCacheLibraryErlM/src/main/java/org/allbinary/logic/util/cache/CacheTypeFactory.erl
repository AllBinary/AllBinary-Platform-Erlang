% Generated Code Do Not Modify
% package org.allbinary.logic.util.cache
% import org.allbinary.logic.string.StringUtil

-module('CacheTypeFactory').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'CacheTypeFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'NO_CACHE'}, 'CacheType':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    put({This, 'CACHE'}, 'CacheType':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
    put({This, 'SET'}, 'CacheType':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}), "Set")),
    put({This, 'CACHE_VECTOR'}, 'CacheType':new(get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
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
        get(allbinary_java:static_key('CacheTypeFactory', instance)).

