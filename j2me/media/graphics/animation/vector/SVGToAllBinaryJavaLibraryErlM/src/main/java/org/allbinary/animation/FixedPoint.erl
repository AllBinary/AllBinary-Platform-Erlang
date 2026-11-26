% Generated Code Do Not Modify
% package org.allbinary.animation

-module('FixedPoint').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FixedPoint':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ONE'}, (1 bsl 16)),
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
        erlang:get(allbinary_java:static_key('FixedPoint', instance)).

toFixed(This, Val) when is_number(Val) ->
        trunc(((Val * 65536.0)))
% unreachable Java overload toFixed(FLOAT val) has the same guards as an earlier clause
.

toFixed__D(This, Val) when is_number(Val) ->
        trunc(((Val * 65536.0))).

toFixed__F(This, Val) when is_number(Val) ->
        trunc(((Val * 65536.0))).


mul(This, A, B) when is_integer(A), is_integer(B) ->
        ((((A * B)) bsr 16)).

'div'(This, A, B) when is_integer(A), is_integer(B) ->
        (((((A) bsl 16)) div B)).

toInt(This, Fixed) when is_integer(Fixed) ->
        (Fixed bsr 16).

