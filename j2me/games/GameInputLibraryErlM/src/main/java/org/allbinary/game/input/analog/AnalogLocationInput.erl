% Generated Code Do Not Modify
% package org.allbinary.game.input.analog
% import org.allbinary.graphics.CustomGPoint

-module('AnalogLocationInput').
-allbinary_package('org.allbinary.game.input.analog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_ANALOG_LOCATION_INPUT'}, 'AnalogLocationInput':new((-1))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, playerId, 0),
    allbinary_java:init_field(This, customGPoint, undefined),
    allbinary_java:init_field(This, rz, 0),
    allbinary_java:init_field(This, rightTrigger, 0),
    allbinary_java:init_field(This, leftTrigger, 0),
    ok.


new(PlayerId) when is_integer(PlayerId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PlayerId),
    This.

'$init'(This, PlayerId) when is_integer(PlayerId) ->
    init_fields(This),
        erlang:put({This, playerId}, PlayerId),
        erlang:put({This, customGPoint}, 'CustomGPoint':new(0, 0, 0)).

getPlayerId(This) ->
        erlang:get({This, playerId}).

getCustomGPoint(This) ->
        erlang:get({This, customGPoint}).

getRz(This) ->
        erlang:get({This, rz}).

setRz(This, Rz) when is_integer(Rz) ->
        erlang:put({This, rz}, Rz).

getRightTrigger(This) ->
        erlang:get({This, rightTrigger}).

setRightTrigger(This, RightTrigger) when is_integer(RightTrigger) ->
        erlang:put({This, rightTrigger}, RightTrigger).

getLeftTrigger(This) ->
        erlang:get({This, leftTrigger}).

setLeftTrigger(This, LeftTrigger) when is_integer(LeftTrigger) ->
        erlang:put({This, leftTrigger}, LeftTrigger).

