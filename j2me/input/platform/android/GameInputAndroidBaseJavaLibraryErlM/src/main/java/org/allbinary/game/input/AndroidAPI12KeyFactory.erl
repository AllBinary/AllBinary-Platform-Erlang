% Generated Code Do Not Modify
% package org.allbinary.game.input
% import android.view.KeyEvent
% import org.allbinary.logic.NullUtil

-module('AndroidAPI12KeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AndroidAPI9KeyFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AndroidAPI9KeyFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance12}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    ok.


getAPI12Instance() ->
        case (erlang:get(allbinary_java:static_key('AndroidAPI12KeyFactory', instance12)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('AndroidAPI12KeyFactory', instance12), 'AndroidAPI12KeyFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('AndroidAPI12KeyFactory', instance12)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AndroidAPI9KeyFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, 'KEYCODE_BUTTON_1'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_1')), "BUTTON 1")),
        erlang:put({This, 'KEYCODE_BUTTON_10'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_10')), "BUTTON 10")),
        erlang:put({This, 'KEYCODE_BUTTON_11'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_11')), "BUTTON 11")),
        erlang:put({This, 'KEYCODE_BUTTON_12'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_12')), "BUTTON 12")),
        erlang:put({This, 'KEYCODE_BUTTON_13'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_13')), "BUTTON 13")),
        erlang:put({This, 'KEYCODE_BUTTON_14'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_14')), "BUTTON 14")),
        erlang:put({This, 'KEYCODE_BUTTON_15'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_15')), "BUTTON 15")),
        erlang:put({This, 'KEYCODE_BUTTON_16'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_16')), "BUTTON 16")),
        erlang:put({This, 'KEYCODE_BUTTON_2'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_2')), "BUTTON 2")),
        erlang:put({This, 'KEYCODE_BUTTON_3'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_3')), "BUTTON 3")),
        erlang:put({This, 'KEYCODE_BUTTON_4'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_4')), "BUTTON 4")),
        erlang:put({This, 'KEYCODE_BUTTON_5'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_5')), "BUTTON 5")),
        erlang:put({This, 'KEYCODE_BUTTON_6'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_6')), "BUTTON 6")),
        erlang:put({This, 'KEYCODE_BUTTON_7'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_7')), "BUTTON 7")),
        erlang:put({This, 'KEYCODE_BUTTON_8'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_8')), "BUTTON 8")),
        erlang:put({This, 'KEYCODE_BUTTON_9'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BUTTON_9')), "BUTTON 9")).

