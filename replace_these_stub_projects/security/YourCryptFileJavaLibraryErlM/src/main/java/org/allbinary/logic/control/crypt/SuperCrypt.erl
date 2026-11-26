% Generated Code Do Not Modify
% package org.allbinary.logic.control.crypt

-module('SuperCrypt').
-allbinary_package('org.allbinary.logic.control.crypt').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'KEYMAX'}, 0),
    ok.

init_fields(This) ->
    ok.


new(Key) when is_integer(Key) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Key),
    This.

'$init'(This, Key) when is_integer(Key) ->
    init_fields(This),
        ok.

encrypt(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        undefined.

decrypt(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        undefined.

