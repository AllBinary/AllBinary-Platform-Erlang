% Generated Code Do Not Modify
% package org.allbinary
% import org.allbinary.game.testgamedemo.R

-module('AndroidResources').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AndroidResources':new()),
    ok.

init_fields(This) ->
    erlang:put({This, drawable}, 'drawable':new()),
    erlang:put({This, id}, 'id':new()),
    erlang:put({This, layout}, 'layout':new()),
    erlang:put({This, raw}, 'raw':new()),
    erlang:put({This, string}, 'string':new()),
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
        erlang:get(allbinary_java:static_key('AndroidResources', instance)).

