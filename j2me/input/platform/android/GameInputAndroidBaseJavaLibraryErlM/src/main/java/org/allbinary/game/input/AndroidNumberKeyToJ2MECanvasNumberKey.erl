% Generated Code Do Not Modify
% package org.allbinary.game.input
% import javax.microedition.lcdui.MidpCanvas
% import android.view.KeyEvent

-module('AndroidNumberKeyToJ2MECanvasNumberKey').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, androidtoJavaMicroEditionKeyMap}, array:new(17, {default, 0})),
    ok.

init_fields(This) ->
    ok.


init() ->
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_0')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_1')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_2')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM2')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_3')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM3')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_4')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM4')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_5')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM5')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_6')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM6')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_7')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_8')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM8')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        erlang:put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_9')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9')), erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getKey(Key) when is_integer(Key) ->
        try
        case (Key < array:size(erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))) of
            true ->
            Value = array:get(Key, erlang:get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap))),
            case (Value =/= 0) of
                true ->
                throw({'$return', Value});
                false -> ok
            end;
            false -> ok
        end,
        Key
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

