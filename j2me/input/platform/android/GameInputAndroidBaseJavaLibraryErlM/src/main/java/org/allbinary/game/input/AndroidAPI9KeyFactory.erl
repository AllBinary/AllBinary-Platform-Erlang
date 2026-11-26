% Generated Code Do Not Modify
% package org.allbinary.game.input
% import android.view.KeyEvent
% import org.allbinary.logic.NullUtil

-module('AndroidAPI9KeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AndroidKeyFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AndroidKeyFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('AndroidAPI9KeyFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('AndroidAPI9KeyFactory', instance), 'AndroidAPI9KeyFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('AndroidAPI9KeyFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AndroidKeyFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, 'KEYCODE_BUTTON_L1'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_L1')), "BUTTON L1")),
        erlang:put({This, 'KEYCODE_BUTTON_R1'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_R1')), "BUTTON R1")),
        erlang:put({This, 'KEYCODE_BUTTON_THUMBR'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_THUMBR')), "BUTTON THUMBR")),
        erlang:put({This, 'KEYCODE_BUTTON_THUMBL'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_THUMBL')), "BUTTON THUMBL")),
        erlang:put({This, 'KEYCODE_BUTTON_START'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_START')), "BUTTON START")),
        erlang:put({This, 'KEYCODE_BUTTON_MODE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_MODE')), "BUTTON MODE")),
        erlang:put({This, 'KEYCODE_BUTTON_B'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_B')), "BUTTON B")),
        erlang:put({This, 'KEYCODE_BUTTON_A'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_A')), "BUTTON A")),
        erlang:put({This, 'KEYCODE_BUTTON_X'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_X')), "BUTTON X")),
        erlang:put({This, 'KEYCODE_BUTTON_Y'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_Y')), "BUTTON Y")),
        erlang:put({This, 'KEYCODE_BUTTON_L2'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_L2')), "BUTTON L2")),
        erlang:put({This, 'KEYCODE_BUTTON_R2'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_R2')), "BUTTON R2")),
        erlang:put({This, 'KEYCODE_BUTTON_SELECT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_SELECT')), "BUTTON SELECT")),
        erlang:put({This, 'KEYCODE_BUTTON_C'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_C')), "BUTTON C")),
        erlang:put({This, 'KEYCODE_BUTTON_Z'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_Z')), "BUTTON Z")).

