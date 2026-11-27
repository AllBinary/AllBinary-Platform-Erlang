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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isNormallyDisplayed(KeyCode) when is_integer(KeyCode) ->
        try
        begin
            Switch_N65637 = KeyCode,
            case lists:member(Switch_N65637, [erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_SPACE')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_COMMA')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_MINUS')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_PERIOD')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_SLASH')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_0')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_1')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_2')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_3')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_4')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_5')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_6')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_7')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_8')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_9')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_SEMICOLON')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_EQUALS')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_A')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_B')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_C')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_D')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_E')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_F')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_G')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_H')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_I')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_J')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_K')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_L')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_M')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_N')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_O')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_P')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_Q')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_R')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_S')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_T')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_U')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_V')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_W')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_X')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_Y')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_Z')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_OPEN_BRACKET')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_BACK_SLASH')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_CLOSE_BRACKET')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD0')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD1')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD2')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD3')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD4')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD5')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD6')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD7')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD8')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_NUMPAD9')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_MULTIPLY')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_ADD')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_SEPARATER')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_SUBTRACT')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_DECIMAL')), erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_DIVIDE'))]) of true ->
                throw({'$return', true}); false ->
            begin
                throw({'$return', false}) end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

