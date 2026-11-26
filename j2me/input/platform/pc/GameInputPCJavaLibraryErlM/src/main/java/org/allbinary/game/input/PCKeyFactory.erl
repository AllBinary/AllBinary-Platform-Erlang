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
% package org.allbinary.game.input
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps

-module('PCKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'PCKeyFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, keyEventWrapper}, 'ABKeyEventWrapper':getInstance()),
    erlang:put({This, 'UNKNOWN'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_UNDEFINED'}), "UNKNOWN")),
    erlang:put({This, 'ENTER'}, 'PCGameKey':new(5, "Enter")),
    erlang:put({This, '_A'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_A'}), "A")),
    erlang:put({This, '_B'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_B'}), "B")),
    erlang:put({This, '_C'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_C'}), "C")),
    erlang:put({This, '_D'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_D'}), "D")),
    erlang:put({This, '_E'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_E'}), "E")),
    erlang:put({This, '_F'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_F'}), "F")),
    erlang:put({This, '_G'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_G'}), "G")),
    erlang:put({This, '_H'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_H'}), "H")),
    erlang:put({This, '_I'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_I'}), "I")),
    erlang:put({This, '_J'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_J'}), "J")),
    erlang:put({This, '_K'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_K'}), "K")),
    erlang:put({This, '_L'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_L'}), "L")),
    erlang:put({This, '_M'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_M'}), "M")),
    erlang:put({This, '_N'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_N'}), "N")),
    erlang:put({This, '_O'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_O'}), "O")),
    erlang:put({This, '_P'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_P'}), "P")),
    erlang:put({This, '_Q'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_Q'}), "Q")),
    erlang:put({This, '_R'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_R'}), "R")),
    erlang:put({This, '_S'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_S'}), "S")),
    erlang:put({This, '_T'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_T'}), "T")),
    erlang:put({This, '_U'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_U'}), "U")),
    erlang:put({This, '_V'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_V'}), "V")),
    erlang:put({This, '_W'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_W'}), "W")),
    erlang:put({This, '_X'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_X'}), "X")),
    erlang:put({This, '_Y'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_Y'}), "Y")),
    erlang:put({This, '_Z'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_Z'}), "Z")),
    erlang:put({This, a}, 'PCGameKey':new(97, "a")),
    erlang:put({This, b}, 'PCGameKey':new(98, "b")),
    erlang:put({This, c}, 'PCGameKey':new(99, "c")),
    erlang:put({This, d}, 'PCGameKey':new(100, "d")),
    erlang:put({This, e}, 'PCGameKey':new(101, "e")),
    erlang:put({This, f}, 'PCGameKey':new(102, "f")),
    erlang:put({This, g}, 'PCGameKey':new(103, "g")),
    erlang:put({This, h}, 'PCGameKey':new(104, "h")),
    erlang:put({This, i}, 'PCGameKey':new(105, "i")),
    erlang:put({This, j}, 'PCGameKey':new(106, "j")),
    erlang:put({This, k}, 'PCGameKey':new(107, "k")),
    erlang:put({This, l}, 'PCGameKey':new(108, "l")),
    erlang:put({This, m}, 'PCGameKey':new(109, "m")),
    erlang:put({This, n}, 'PCGameKey':new(110, "n")),
    erlang:put({This, o}, 'PCGameKey':new(111, "o")),
    erlang:put({This, p}, 'PCGameKey':new(112, "p")),
    erlang:put({This, q}, 'PCGameKey':new(113, "q")),
    erlang:put({This, r}, 'PCGameKey':new(114, "r")),
    erlang:put({This, s}, 'PCGameKey':new(115, "s")),
    erlang:put({This, t}, 'PCGameKey':new(116, "t")),
    erlang:put({This, u}, 'PCGameKey':new(117, "u")),
    erlang:put({This, v}, 'PCGameKey':new(118, "v")),
    erlang:put({This, w}, 'PCGameKey':new(119, "w")),
    erlang:put({This, x}, 'PCGameKey':new(120, erlang:get({'PositionStrings':getInstance(), 'X'}))),
    erlang:put({This, y}, 'PCGameKey':new(121, erlang:get({'PositionStrings':getInstance(), 'Y'}))),
    erlang:put({This, z}, 'PCGameKey':new(122, "z")),
    erlang:put({This, 'ZERO'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_0'}), erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'}))),
    erlang:put({This, 'ONE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_1'}), erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'}))),
    erlang:put({This, 'TWO'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_2'}), erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'}))),
    erlang:put({This, 'THREE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_3'}), erlang:get({'CommonPhoneStrings':getInstance(), 'THREE'}))),
    erlang:put({This, 'FOUR'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_4'}), erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}))),
    erlang:put({This, 'FIVE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_5'}), erlang:get({'CommonPhoneStrings':getInstance(), 'FIVE'}))),
    erlang:put({This, 'SIX'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_6'}), erlang:get({'CommonPhoneStrings':getInstance(), 'SIX'}))),
    erlang:put({This, 'SEVEN'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_7'}), erlang:get({'CommonPhoneStrings':getInstance(), 'SEVEN'}))),
    erlang:put({This, 'EIGHT'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_8'}), erlang:get({'CommonPhoneStrings':getInstance(), 'EIGHT'}))),
    erlang:put({This, 'NINE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_9'}), erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}))),
    erlang:put({This, 'DPAD_UP'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_UP'}), erlang:get({'CommonPhoneStrings':getInstance(), 'UP'}))),
    erlang:put({This, 'DPAD_DOWN'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_DOWN'}), erlang:get({'CommonPhoneStrings':getInstance(), 'DOWN'}))),
    erlang:put({This, 'DPAD_LEFT'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_LEFT'}), erlang:get({'CommonPhoneStrings':getInstance(), 'LEFT'}))),
    erlang:put({This, 'DPAD_RIGHT'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_RIGHT'}), erlang:get({'CommonPhoneStrings':getInstance(), 'RIGHT'}))),
    erlang:put({This, 'DPAD_UP2'}, erlang:get({This, 'DPAD_UP'})),
    erlang:put({This, 'DPAD_DOWN2'}, erlang:get({This, 'DPAD_DOWN'})),
    erlang:put({This, 'DPAD_LEFT2'}, erlang:get({This, 'DPAD_LEFT'})),
    erlang:put({This, 'DPAD_RIGHT2'}, erlang:get({This, 'DPAD_RIGHT'})),
    erlang:put({This, 'COMMA'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_COMMA'}), "COMMA")),
    erlang:put({This, 'SPACE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_SPACE'}), "SPACE")),
    erlang:put({This, 'DEL'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_DELETE'}), "DEL")),
    erlang:put({This, 'STAR'}, 'PCGameKey':new(42, erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'}))),
    erlang:put({This, 'QUESTION'}, 'PCGameKey':new(47, "?")),
    erlang:put({This, 'PERIOD'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_PERIOD'}), erlang:get({'CommonSeps':getInstance(), 'PERIOD'}))),
    erlang:put({This, 'ESCAPE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_ESCAPE'}), "Esc")),
    erlang:put({This, 'BACK_SPACE'}, 'PCGameKey':new(erlang:get({erlang:get({This, keyEventWrapper}), 'VK_BACK_SPACE'}), "Backspace")),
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
        erlang:get(allbinary_java:static_key('PCKeyFactory', 'SINGLETON')).

isSubmission(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'ENTER'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDelete(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'DEL'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isBackSpace(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'BACK_SPACE'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isUp(This, Input) ->
        try
        case ((Input =:= erlang:get({This, 'DPAD_UP'})) orelse (Input =:= erlang:get({This, 'DPAD_UP2'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDown(This, Input) ->
        try
        case ((Input =:= erlang:get({This, 'DPAD_DOWN'})) orelse (Input =:= erlang:get({This, 'DPAD_DOWN2'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isLeft(This, Input) ->
        try
        case ((Input =:= erlang:get({This, 'DPAD_LEFT'})) orelse (Input =:= erlang:get({This, 'DPAD_LEFT2'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRight(This, Input) ->
        try
        case ((Input =:= erlang:get({This, 'DPAD_RIGHT'})) orelse (Input =:= erlang:get({This, 'DPAD_RIGHT2'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isEnter(This, Input) ->
        try
        case (Input =:= erlang:get({This, 'ENTER'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

