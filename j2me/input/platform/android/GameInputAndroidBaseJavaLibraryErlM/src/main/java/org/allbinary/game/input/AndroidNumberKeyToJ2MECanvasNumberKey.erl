% Generated Code Do Not Modify
% package org.allbinary.game.input
% import javax.microedition.lcdui.Canvas
% import android.view.KeyEvent

-module('AndroidNumberKeyToJ2MECanvasNumberKey').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, androidtoJavaMicroEditionKeyMap}, array:new(17, {default, 0})),
    ok.

init_fields(This) ->
    ok.


init() ->
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_0')), get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_1')), get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_2')), get(allbinary_java:static_key('Canvas', 'KEY_NUM2')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_3')), get(allbinary_java:static_key('Canvas', 'KEY_NUM3')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_4')), get(allbinary_java:static_key('Canvas', 'KEY_NUM4')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_5')), get(allbinary_java:static_key('Canvas', 'KEY_NUM5')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_6')), get(allbinary_java:static_key('Canvas', 'KEY_NUM6')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_7')), get(allbinary_java:static_key('Canvas', 'KEY_NUM7')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_8')), get(allbinary_java:static_key('Canvas', 'KEY_NUM8')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))),
        put(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap), array:set(get(allbinary_java:static_key('KeyEvent', 'KEYCODE_9')), get(allbinary_java:static_key('Canvas', 'KEY_NUM9')), get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getKey(Key) when is_integer(Key) ->
        try
        case (Key < array:size(get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap)))) of
            true ->
            Value = array:get(Key, get(allbinary_java:static_key('AndroidNumberKeyToJ2MECanvasNumberKey', androidtoJavaMicroEditionKeyMap))),
            case (Value =/= 0) of
                true ->
                throw({'$return', Value});
                false -> ok
            end;
            false -> ok
        end,
        Key
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

