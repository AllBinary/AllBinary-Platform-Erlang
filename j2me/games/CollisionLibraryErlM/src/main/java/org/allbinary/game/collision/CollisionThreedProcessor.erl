% Generated Code Do Not Modify
% package org.allbinary.game.collision
% import org.allbinary.layer.AllBinaryLayer

-module('CollisionThreedProcessor').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollisionProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollisionProcessor', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CollisionProcessor':'$init'(This),
    init_fields(This).


isCollision(This, MyLayer, MyLayer2) ->
        try
        case (((((((erlang:get({MyLayer2, '$class'})):getXP(MyLayer2) >= (erlang:get({MyLayer, '$class'})):getX2(MyLayer)) orelse ((erlang:get({MyLayer2, '$class'})):getYP(MyLayer2) >= (erlang:get({MyLayer, '$class'})):getY2(MyLayer))) orelse ((erlang:get({MyLayer2, '$class'})):getX2(MyLayer2) =< (erlang:get({MyLayer, '$class'})):getXP(MyLayer))) orelse ((erlang:get({MyLayer2, '$class'})):getY2(MyLayer2) =< (erlang:get({MyLayer, '$class'})):getYP(MyLayer))) orelse ((erlang:get({MyLayer2, '$class'})):getZP(MyLayer2) < (erlang:get({MyLayer, '$class'})):getZ2(MyLayer))) orelse ((erlang:get({MyLayer2, '$class'})):getZ2(MyLayer2) > (erlang:get({MyLayer, '$class'})):getZP(MyLayer))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

