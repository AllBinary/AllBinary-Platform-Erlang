% Generated Code Do Not Modify
% package org.bouncycastle.jce.provider
% import java.security.Provider

-module('BouncyCastleProvider').
-allbinary_package('org.bouncycastle.jce.provider').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Provider']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Provider', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, info}, "BouncyCastle Security Provider v1.41"),
    erlang:put({?MODULE, 'PROVIDER_NAME'}, "BC"),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Provider':'$init'(This, erlang:get(allbinary_java:static_key('BouncyCastleProvider', 'PROVIDER_NAME')), 1.41, erlang:get(allbinary_java:static_key('BouncyCastleProvider', info))),
        init_fields(This).

setParameter(This, ParameterName, Parameter) when (is_list(ParameterName) orelse ParameterName =:= undefined) ->
        ok;
setParameter(This, Argument1, Argument2) ->
    'Provider':setParameter(This, Argument1, Argument2).

