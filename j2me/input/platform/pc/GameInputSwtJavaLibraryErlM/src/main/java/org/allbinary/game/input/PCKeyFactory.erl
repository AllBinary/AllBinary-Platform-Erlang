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
    erlang:put({This, 'UNKNOWN'}, 'PCGameKey':new(254, "UNKNOWN")),
    erlang:put({This, 'ENTER'}, 'PCGameKey':new(13, "Enter")),
    erlang:put({This, '_A'}, 'PCGameKey':new(65, "A")),
    erlang:put({This, '_B'}, 'PCGameKey':new(66, "B")),
    erlang:put({This, '_C'}, 'PCGameKey':new(67, "C")),
    erlang:put({This, '_D'}, 'PCGameKey':new(68, "D")),
    erlang:put({This, '_E'}, 'PCGameKey':new(69, "E")),
    erlang:put({This, '_F'}, 'PCGameKey':new(70, "F")),
    erlang:put({This, '_G'}, 'PCGameKey':new(71, "G")),
    erlang:put({This, '_H'}, 'PCGameKey':new(72, "H")),
    erlang:put({This, '_I'}, 'PCGameKey':new(73, "I")),
    erlang:put({This, '_J'}, 'PCGameKey':new(74, "J")),
    erlang:put({This, '_K'}, 'PCGameKey':new(75, "K")),
    erlang:put({This, '_L'}, 'PCGameKey':new(76, "L")),
    erlang:put({This, '_M'}, 'PCGameKey':new(77, "M")),
    erlang:put({This, '_N'}, 'PCGameKey':new(78, "N")),
    erlang:put({This, '_O'}, 'PCGameKey':new(79, "O")),
    erlang:put({This, '_P'}, 'PCGameKey':new(80, "P")),
    erlang:put({This, '_Q'}, 'PCGameKey':new(81, "Q")),
    erlang:put({This, '_R'}, 'PCGameKey':new(82, "R")),
    erlang:put({This, '_S'}, 'PCGameKey':new(83, "S")),
    erlang:put({This, '_T'}, 'PCGameKey':new(84, "T")),
    erlang:put({This, '_U'}, 'PCGameKey':new(85, "U")),
    erlang:put({This, '_V'}, 'PCGameKey':new(86, "V")),
    erlang:put({This, '_W'}, 'PCGameKey':new(87, "W")),
    erlang:put({This, '_X'}, 'PCGameKey':new(88, "X")),
    erlang:put({This, '_Y'}, 'PCGameKey':new(89, "Y")),
    erlang:put({This, '_Z'}, 'PCGameKey':new(90, "Z")),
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
    erlang:put({This, 'ZERO'}, 'PCGameKey':new(48, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'}))),
    erlang:put({This, 'ONE'}, 'PCGameKey':new(49, erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'}))),
    erlang:put({This, 'TWO'}, 'PCGameKey':new(50, erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'}))),
    erlang:put({This, 'THREE'}, 'PCGameKey':new(51, erlang:get({'CommonPhoneStrings':getInstance(), 'THREE'}))),
    erlang:put({This, 'FOUR'}, 'PCGameKey':new(52, erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}))),
    erlang:put({This, 'FIVE'}, 'PCGameKey':new(53, erlang:get({'CommonPhoneStrings':getInstance(), 'FIVE'}))),
    erlang:put({This, 'SIX'}, 'PCGameKey':new(54, erlang:get({'CommonPhoneStrings':getInstance(), 'SIX'}))),
    erlang:put({This, 'SEVEN'}, 'PCGameKey':new(55, erlang:get({'CommonPhoneStrings':getInstance(), 'SEVEN'}))),
    erlang:put({This, 'EIGHT'}, 'PCGameKey':new(56, erlang:get({'CommonPhoneStrings':getInstance(), 'EIGHT'}))),
    erlang:put({This, 'NINE'}, 'PCGameKey':new(57, erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}))),
    erlang:put({This, 'DPAD_UP'}, 'PCGameKey':new(38, erlang:get({'CommonPhoneStrings':getInstance(), 'UP'}))),
    erlang:put({This, 'DPAD_DOWN'}, 'PCGameKey':new(40, erlang:get({'CommonPhoneStrings':getInstance(), 'DOWN'}))),
    erlang:put({This, 'DPAD_LEFT'}, 'PCGameKey':new(37, erlang:get({'CommonPhoneStrings':getInstance(), 'LEFT'}))),
    erlang:put({This, 'DPAD_RIGHT'}, 'PCGameKey':new(39, erlang:get({'CommonPhoneStrings':getInstance(), 'RIGHT'}))),
    erlang:put({This, 'DPAD_UP2'}, erlang:get({This, 'DPAD_UP'})),
    erlang:put({This, 'DPAD_DOWN2'}, erlang:get({This, 'DPAD_DOWN'})),
    erlang:put({This, 'DPAD_LEFT2'}, erlang:get({This, 'DPAD_LEFT'})),
    erlang:put({This, 'DPAD_RIGHT2'}, erlang:get({This, 'DPAD_RIGHT'})),
    erlang:put({This, 'COMMA'}, 'PCGameKey':new(44, "COMMA")),
    erlang:put({This, 'SPACE'}, 'PCGameKey':new(32, "SPACE")),
    erlang:put({This, 'DEL'}, 'PCGameKey':new(46, "DEL")),
    erlang:put({This, 'STAR'}, 'PCGameKey':new(42, erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'}))),
    erlang:put({This, 'QUESTION'}, 'PCGameKey':new(47, "?")),
    erlang:put({This, 'PERIOD'}, 'PCGameKey':new(46, erlang:get({'CommonSeps':getInstance(), 'PERIOD'}))),
    erlang:put({This, 'ESCAPE'}, 'PCGameKey':new(27, "Esc")),
    erlang:put({This, 'BACK_SPACE'}, 'PCGameKey':new(8, "Backspace")),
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

