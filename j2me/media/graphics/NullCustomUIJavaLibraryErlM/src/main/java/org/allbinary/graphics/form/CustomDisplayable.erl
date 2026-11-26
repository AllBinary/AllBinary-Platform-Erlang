% Generated Code Do Not Modify
% package org.allbinary.graphics.form

-module('CustomDisplayable').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


setTitle(This, Title) when (is_list(Title) orelse Title =:= undefined) ->
        ok.

