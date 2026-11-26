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
% package org.allbinary.game.ag.life

-module('Life').
-allbinary_package('org.allbinary.game.ag.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LifeInterface
-allbinary_implements(['LifeInterface']).

static_init() ->
    erlang:put({?MODULE, 'NO_LIFE'}, 'Life':createLife()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, lives, 0),
    allbinary_java:init_field(This, startLives, 0),
    allbinary_java:init_field(This, maxlives, 0),
    ok.


createLife() ->
        try
        try
            throw({'$return', 'Life':new(0, 0)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Lives, Maxlives) when is_integer(Lives), is_integer(Maxlives) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Lives, Maxlives),
    This.

'$init'(This, Lives, Maxlives) when is_integer(Lives), is_integer(Maxlives) ->
    init_fields(This),
        erlang:put({This, maxlives}, Maxlives),
        case (Lives > erlang:get({This, maxlives})) of
            true ->
            erlang:error({'Exception', "To Many Lives"});
            false -> ok
        end,
        erlang:put({This, lives}, Lives),
        erlang:put({This, startLives}, Lives).

get(This) ->
        erlang:get({This, lives}).

set(This, Lives) when is_integer(Lives) ->
        erlang:put({This, lives}, Lives).

reset(This) ->
        erlang:put({This, lives}, erlang:get({This, startLives})).

add(This, Lives) when is_integer(Lives) ->
        case (not (erlang:get({This, '$class'})):reachedLimit(This)) of
            true ->
            case ((erlang:get({This, lives}) + Lives) =< (erlang:get({This, '$class'})):getMaxlives(This)) of
                true ->
                erlang:put({This, lives}, ((erlang:get({This, lives}) + Lives)));
                false ->
                erlang:put({This, lives}, (erlang:get({This, '$class'})):getMaxlives(This))
            end;
            false -> ok
        end.

isAlive(This) ->
        try
        case (erlang:get({This, lives}) =< 0) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMaxlives(This) ->
        erlang:get({This, maxlives}).

reachedLimit(This) ->
        try
        case ((erlang:get({This, lives}) > erlang:get({This, maxlives})) orelse (erlang:get({This, lives}) < 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

deaths(This, Lives) when is_integer(Lives) ->
        case (not (erlang:get({This, '$class'})):reachedLimit(This)) of
            true ->
            case ((erlang:get({This, lives}) - Lives) >= 0) of
                true ->
                erlang:put({This, lives}, ((erlang:get({This, lives}) - Lives)));
                false ->
                erlang:put({This, lives}, 0)
            end;
            false -> ok
        end.

getStartLives(This) ->
        erlang:get({This, startLives}).

setStartLives(This, StartLives) when is_integer(StartLives) ->
        erlang:put({This, startLives}, StartLives).

