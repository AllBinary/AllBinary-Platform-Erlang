% Generated Code Do Not Modify
% package org.allbinary.game.input
% import android.view.KeyEvent
% import org.allbinary.android.ActivityFractureUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil

-module('AndroidKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ActivityFractureUtil']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ActivityFractureUtil', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'UNKNOWN'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_UNKNOWN')), "UNKNOWN")),
    erlang:put({This, 'KEYCODE_BUTTON_L1'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_R1'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_THUMBR'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_THUMBL'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_START'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_MODE'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_B'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_A'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_X'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_Y'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_L2'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_R2'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_SELECT'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_C'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_Z'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_1'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_10'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_11'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_12'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_13'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_14'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_15'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_16'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_2'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_3'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_4'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_5'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_6'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_7'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_8'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'KEYCODE_BUTTON_9'}, erlang:get({This, 'UNKNOWN'})),
    erlang:put({This, 'SOFT_LEFT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SOFT_LEFT')), "SOFT_LEFT")),
    erlang:put({This, 'SOFT_RIGHT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SOFT_RIGHT')), "SOFT_RIGHT")),
    erlang:put({This, 'HOME'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_HOME')), "HOME")),
    erlang:put({This, 'BACK'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BACK')), "BACK")),
    erlang:put({This, 'CALL'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_CALL')), "CALL")),
    erlang:put({This, 'ENDCALL'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_ENDCALL')), "ENDCALL")),
    erlang:put({This, 'ZERO'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_0')), erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'}))),
    erlang:put({This, 'ONE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_1')), erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'}))),
    erlang:put({This, 'TWO'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_2')), erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'}))),
    erlang:put({This, 'THREE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_3')), erlang:get({'CommonPhoneStrings':getInstance(), 'THREE'}))),
    erlang:put({This, 'FOUR'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_4')), erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}))),
    erlang:put({This, 'FIVE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_5')), erlang:get({'CommonPhoneStrings':getInstance(), 'FIVE'}))),
    erlang:put({This, 'SIX'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_6')), erlang:get({'CommonPhoneStrings':getInstance(), 'SIX'}))),
    erlang:put({This, 'SEVEN'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_7')), erlang:get({'CommonPhoneStrings':getInstance(), 'SEVEN'}))),
    erlang:put({This, 'EIGHT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_8')), erlang:get({'CommonPhoneStrings':getInstance(), 'EIGHT'}))),
    erlang:put({This, 'NINE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_9')), erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}))),
    erlang:put({This, 'STAR'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_STAR')), erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'}))),
    erlang:put({This, 'POUND'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_POUND')), erlang:get({'CommonPhoneStrings':getInstance(), 'POUND'}))),
    erlang:put({This, 'DPAD_UP'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DPAD_UP')), "UP")),
    erlang:put({This, 'DPAD_DOWN'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DPAD_DOWN')), "DOWN")),
    erlang:put({This, 'DPAD_LEFT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DPAD_LEFT')), "LEFT")),
    erlang:put({This, 'DPAD_RIGHT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DPAD_RIGHT')), "RIGHT")),
    erlang:put({This, 'DPAD_CENTER'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DPAD_CENTER')), "CENTER")),
    erlang:put({This, 'VOLUME_UP'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_VOLUME_UP')), "VOLUME_UP")),
    erlang:put({This, 'VOLUME_DOWN'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_VOLUME_DOWN')), "VOLUME_DOWN")),
    erlang:put({This, 'POWER'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_POWER')), "POWER")),
    erlang:put({This, 'CAMERA'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_CAMERA')), "CAMERA")),
    erlang:put({This, 'CLEAR'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_CLEAR')), "CLEAR")),
    erlang:put({This, 'A'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_A')), "A")),
    erlang:put({This, 'B'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_B')), "B")),
    erlang:put({This, 'C'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_C')), "C")),
    erlang:put({This, 'D'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_D')), "D")),
    erlang:put({This, 'E'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_E')), "E")),
    erlang:put({This, 'F'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_F')), "F")),
    erlang:put({This, 'G'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_G')), "G")),
    erlang:put({This, 'H'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_H')), "H")),
    erlang:put({This, 'I'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_I')), "I")),
    erlang:put({This, 'J'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_J')), "J")),
    erlang:put({This, 'K'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_K')), "K")),
    erlang:put({This, 'L'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_L')), "L")),
    erlang:put({This, 'M'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_M')), "M")),
    erlang:put({This, 'N'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_N')), "N")),
    erlang:put({This, 'O'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_O')), "O")),
    erlang:put({This, 'P'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_P')), "P")),
    erlang:put({This, 'Q'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_Q')), "Q")),
    erlang:put({This, 'R'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_R')), "R")),
    erlang:put({This, 'S'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_S')), "S")),
    erlang:put({This, 'T'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_T')), "T")),
    erlang:put({This, 'U'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_U')), "U")),
    erlang:put({This, 'V'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_V')), "V")),
    erlang:put({This, 'W'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_W')), "W")),
    erlang:put({This, 'X'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_X')), "X")),
    erlang:put({This, 'Y'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_Y')), "Y")),
    erlang:put({This, 'Z'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_Z')), "Z")),
    erlang:put({This, 'COMMA'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_COMMA')), "COMMA")),
    erlang:put({This, 'PERIOD'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_PERIOD')), erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'}))),
    erlang:put({This, 'ALT_LEFT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_ALT_LEFT')), "ALT_LEFT")),
    erlang:put({This, 'ALT_RIGHT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_ALT_RIGHT')), "ALT_RIGHT")),
    erlang:put({This, 'SHIFT_LEFT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SHIFT_LEFT')), "SHIFT_LEFT")),
    erlang:put({This, 'SHIFT_RIGHT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SHIFT_RIGHT')), "SHIFT_RIGHT")),
    erlang:put({This, 'TAB'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_TAB')), "TAB")),
    erlang:put({This, 'SPACE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SPACE')), "SPACE")),
    erlang:put({This, 'SYM'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SYM')), "SYM")),
    erlang:put({This, 'EXPLORER'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_EXPLORER')), "EXPLORER")),
    erlang:put({This, 'ENVELOPE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_ENVELOPE')), "ENVELOPE")),
    erlang:put({This, 'ENTER'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_ENTER')), "ENTER")),
    erlang:put({This, 'DEL'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_DEL')), "DEL")),
    erlang:put({This, 'GRAVE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_GRAVE')), "GRAVE")),
    erlang:put({This, 'MINUS'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_MINUS')), "MINUS")),
    erlang:put({This, 'EQUALS'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_EQUALS')), "EQUALS")),
    erlang:put({This, 'LEFT_BRACKET'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_LEFT_BRACKET')), "LEFT_BRACKET")),
    erlang:put({This, 'RIGHT_BRACKET'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_RIGHT_BRACKET')), "RIGHT_BRACKET")),
    erlang:put({This, 'BACKSLASH'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_BACKSLASH')), "BACKSLASH")),
    erlang:put({This, 'SEMICOLON'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SEMICOLON')), "SEMICOLON")),
    erlang:put({This, 'APOSTROPHE'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_APOSTROPHE')), "APOSTROPHE")),
    erlang:put({This, 'SLASH'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SLASH')), "SLASH")),
    erlang:put({This, 'AT'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_AT')), "AT")),
    erlang:put({This, 'NUM'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_NUM')), "NUM")),
    erlang:put({This, 'HEADSETHOOK'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_HEADSETHOOK')), "HEADSETHOOK")),
    erlang:put({This, 'FOCUS'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_FOCUS')), "FOCUS")),
    erlang:put({This, 'PLUS'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_PLUS')), "PLUS")),
    erlang:put({This, 'MENU'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_MENU')), "MENU")),
    erlang:put({This, 'NOTIFICATION'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_NOTIFICATION')), "NOTIFICATION")),
    erlang:put({This, 'SEARCH'}, 'AndroidGameKey':new(erlang:get(allbinary_java:static_key('KeyEvent', 'KEYCODE_SEARCH')), "SEARCH")),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ActivityFractureUtil':'$init'(This),
    init_fields(This).


init(This) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N73270) -> (erlang:get({Target_N73270, '$class'})):putF(Target_N73270, "Start/End", This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})).

isSubmission(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'ENTER'})) of
            true ->
            throw({'$return', true});
            false ->
            case (Input =:= erlang:get({This, 'DPAD_CENTER'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDelete(This, Input) ->
        false.

isBackSpace(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DEL'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isLeft(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DPAD_LEFT'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRight(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DPAD_RIGHT'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isUp(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DPAD_UP'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDown(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DPAD_DOWN'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isEnter(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DPAD_CENTER'})) of
            true ->
            throw({'$return', true});
            false ->
            case (Input =:= erlang:get({This, 'ENTER'})) of
            true ->
            throw({'$return', true});
            false ->
            case (Input =:= erlang:get({This, 'CALL'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

