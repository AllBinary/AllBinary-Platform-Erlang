% Generated Code Do Not Modify
% package org.allbinary.game

-module('BasicGameInfoFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'SINGLETON'}, 'BasicGameInfoFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, currentReleaseIndex, 0),
    allbinary_java:init_field(This, currentDestroyIndex, 0),
    allbinary_java:init_field(This, total, 0),
    ok.


getInstance() ->
        get(allbinary_java:static_key('BasicGameInfoFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, Total) when is_integer(Total) ->
        put({This, currentReleaseIndex}, 0),
        put({This, currentDestroyIndex}, 0),
        put({This, total}, Total).

isPeaked(This) ->
        try
        case (get({This, currentDestroyIndex}) >= get({This, total})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

howManyLeft(This) ->
        (get({This, total}) - get({This, currentDestroyIndex})).

