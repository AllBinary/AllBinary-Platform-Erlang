%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.input
% import java.awt.event.KeyEvent

-module('KeyUtil').
-allbinary_package('org.allbinary.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isNormallyDisplayed(KeyCode) when is_integer(KeyCode) ->
        try
        begin
            Switch_N65637 = KeyCode,
            case lists:member(Switch_N65637, [get(allbinary_java:static_key('KeyEvent', 'VK_SPACE')), get(allbinary_java:static_key('KeyEvent', 'VK_COMMA')), get(allbinary_java:static_key('KeyEvent', 'VK_MINUS')), get(allbinary_java:static_key('KeyEvent', 'VK_PERIOD')), get(allbinary_java:static_key('KeyEvent', 'VK_SLASH')), get(allbinary_java:static_key('KeyEvent', 'VK_0')), get(allbinary_java:static_key('KeyEvent', 'VK_1')), get(allbinary_java:static_key('KeyEvent', 'VK_2')), get(allbinary_java:static_key('KeyEvent', 'VK_3')), get(allbinary_java:static_key('KeyEvent', 'VK_4')), get(allbinary_java:static_key('KeyEvent', 'VK_5')), get(allbinary_java:static_key('KeyEvent', 'VK_6')), get(allbinary_java:static_key('KeyEvent', 'VK_7')), get(allbinary_java:static_key('KeyEvent', 'VK_8')), get(allbinary_java:static_key('KeyEvent', 'VK_9')), get(allbinary_java:static_key('KeyEvent', 'VK_SEMICOLON')), get(allbinary_java:static_key('KeyEvent', 'VK_EQUALS')), get(allbinary_java:static_key('KeyEvent', 'VK_A')), get(allbinary_java:static_key('KeyEvent', 'VK_B')), get(allbinary_java:static_key('KeyEvent', 'VK_C')), get(allbinary_java:static_key('KeyEvent', 'VK_D')), get(allbinary_java:static_key('KeyEvent', 'VK_E')), get(allbinary_java:static_key('KeyEvent', 'VK_F')), get(allbinary_java:static_key('KeyEvent', 'VK_G')), get(allbinary_java:static_key('KeyEvent', 'VK_H')), get(allbinary_java:static_key('KeyEvent', 'VK_I')), get(allbinary_java:static_key('KeyEvent', 'VK_J')), get(allbinary_java:static_key('KeyEvent', 'VK_K')), get(allbinary_java:static_key('KeyEvent', 'VK_L')), get(allbinary_java:static_key('KeyEvent', 'VK_M')), get(allbinary_java:static_key('KeyEvent', 'VK_N')), get(allbinary_java:static_key('KeyEvent', 'VK_O')), get(allbinary_java:static_key('KeyEvent', 'VK_P')), get(allbinary_java:static_key('KeyEvent', 'VK_Q')), get(allbinary_java:static_key('KeyEvent', 'VK_R')), get(allbinary_java:static_key('KeyEvent', 'VK_S')), get(allbinary_java:static_key('KeyEvent', 'VK_T')), get(allbinary_java:static_key('KeyEvent', 'VK_U')), get(allbinary_java:static_key('KeyEvent', 'VK_V')), get(allbinary_java:static_key('KeyEvent', 'VK_W')), get(allbinary_java:static_key('KeyEvent', 'VK_X')), get(allbinary_java:static_key('KeyEvent', 'VK_Y')), get(allbinary_java:static_key('KeyEvent', 'VK_Z')), get(allbinary_java:static_key('KeyEvent', 'VK_OPEN_BRACKET')), get(allbinary_java:static_key('KeyEvent', 'VK_BACK_SLASH')), get(allbinary_java:static_key('KeyEvent', 'VK_CLOSE_BRACKET')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD0')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD1')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD2')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD3')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD4')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD5')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD6')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD7')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD8')), get(allbinary_java:static_key('KeyEvent', 'VK_NUMPAD9')), get(allbinary_java:static_key('KeyEvent', 'VK_MULTIPLY')), get(allbinary_java:static_key('KeyEvent', 'VK_ADD')), get(allbinary_java:static_key('KeyEvent', 'VK_SEPARATER')), get(allbinary_java:static_key('KeyEvent', 'VK_SUBTRACT')), get(allbinary_java:static_key('KeyEvent', 'VK_DECIMAL')), get(allbinary_java:static_key('KeyEvent', 'VK_DIVIDE'))]) of true ->
                throw({'$return', true}); false ->
            begin
                throw({'$return', false}) end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

