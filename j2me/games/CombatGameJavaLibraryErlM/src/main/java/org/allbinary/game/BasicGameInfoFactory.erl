% Generated Code Do Not Modify
% package org.allbinary.game

-module('BasicGameInfoFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'BasicGameInfoFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, currentReleaseIndex, 0),
    allbinary_java:init_field(This, currentDestroyIndex, 0),
    allbinary_java:init_field(This, total, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicGameInfoFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, Total) when is_integer(Total) ->
        erlang:put({This, currentReleaseIndex}, 0),
        erlang:put({This, currentDestroyIndex}, 0),
        erlang:put({This, total}, Total).

isPeaked(This) ->
        try
        case (erlang:get({This, currentDestroyIndex}) >= erlang:get({This, total})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

howManyLeft(This) ->
        (erlang:get({This, total}) - erlang:get({This, currentDestroyIndex})).

