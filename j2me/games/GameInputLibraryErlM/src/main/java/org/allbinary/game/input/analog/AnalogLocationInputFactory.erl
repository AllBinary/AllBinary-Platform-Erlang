% Generated Code Do Not Modify
% package org.allbinary.game.input.analog
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AnalogLocationInputFactory').
-allbinary_package('org.allbinary.game.input.analog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnalogLocationInputFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AnalogLocationInputFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

addPlayer(This, PlayerInputId) when is_integer(PlayerInputId) ->
        erlang:put({local, ?MODULE, 'N65802', analogLocationInput}, erlang:get(allbinary_java:static_key('AnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT'))),
        case (PlayerInputId < (fun(Target_N65868) -> (erlang:get({Target_N65868, '$class'})):size(Target_N65868) end)(erlang:get({This, list}))) of
            true ->
            erlang:put({local, ?MODULE, 'N65802', analogLocationInput}, (fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):get(Target_N65911, PlayerInputId) end)(erlang:get({This, list})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N65802', analogLocationInput}) =:= erlang:get(allbinary_java:static_key('AnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT'))) of
            true ->
            erlang:put({local, ?MODULE, 'N65802', analogLocationInput}, 'AnalogLocationInput':new(PlayerInputId)),
            (fun(Target_N66035) -> (erlang:get({Target_N66035, '$class'})):add(Target_N66035, erlang:get({local, ?MODULE, 'N65802', analogLocationInput})) end)(erlang:get({This, list}));
            false -> ok
        end.

getInstanceForPlayer(This, PlayerInputId) when is_integer(PlayerInputId) ->
        (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):get(Target_N66116, PlayerInputId) end)(erlang:get({This, list})).

getList(This) ->
        erlang:get({This, list}).

