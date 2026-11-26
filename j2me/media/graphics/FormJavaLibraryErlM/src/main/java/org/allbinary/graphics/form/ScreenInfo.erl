% Generated Code Do Not Modify
% package org.allbinary.graphics.form

-module('ScreenInfo').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ScreenInfo':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SMALL_WIDTH'}, 320),
    erlang:put({This, 'SMALL_HEIGHT'}, 240),
    erlang:put({This, 'MEDIUM_WIDTH'}, 800),
    erlang:put({This, 'MEDIUM_HEIGHT'}, 600),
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
        erlang:get(allbinary_java:static_key('ScreenInfo', instance)).

