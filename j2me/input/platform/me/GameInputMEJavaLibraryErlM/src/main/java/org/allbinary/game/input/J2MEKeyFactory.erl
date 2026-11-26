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

-module('J2MEKeyFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'J2MEKeyFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('J2MEKeyFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        GameKeyArray = array:from_list([erlang:get({erlang:get({This, gameKeyFactory}), 'DOWN'}), erlang:get({erlang:get({This, gameKeyFactory}), 'FIRE'}), erlang:get({erlang:get({This, gameKeyFactory}), 'GAME_A'}), erlang:get({erlang:get({This, gameKeyFactory}), 'GAME_B'}), erlang:get({erlang:get({This, gameKeyFactory}), 'GAME_C'}), erlang:get({erlang:get({This, gameKeyFactory}), 'GAME_D'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM0'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM1'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM2'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM3'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM4'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM5'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM6'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM7'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM8'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM9'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_POUND'}), erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_STAR'}), erlang:get({erlang:get({This, gameKeyFactory}), 'LEFT'}), erlang:get({erlang:get({This, gameKeyFactory}), 'LEVEL_DOWN'}), erlang:get({erlang:get({This, gameKeyFactory}), 'LEVEL_UP'}), erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'}), erlang:get({erlang:get({This, gameKeyFactory}), 'RIGHT'}), erlang:get({erlang:get({This, gameKeyFactory}), 'UP'})]),
        InputFactory = 'InputFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N65760', index}, array:size(GameKeyArray)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65760', index}, erlang:get({local, ?MODULE, 'N65760', index}) - 1), erlang:get({local, ?MODULE, 'N65760', index}) end >= 0) of true ->
            (erlang:get({InputFactory, '$class'})):add(InputFactory, (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):getId(Target_N66334) end)(array:get(erlang:get({local, ?MODULE, 'N65760', index}), GameKeyArray)), array:get(erlang:get({local, ?MODULE, 'N65760', index}), GameKeyArray)),
            Loop();
        false -> ok end end)().

isSubmission(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'FIRE'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDelete(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'GAME_D'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isBackSpace(This, Input) ->
        false.

isUp(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'UP'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDown(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'DOWN'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isLeft(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'LEFT'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isRight(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'RIGHT'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isEnter(This, Input) ->
        try
        case (Input =:= erlang:get({erlang:get({This, gameKeyFactory}), 'FIRE'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

