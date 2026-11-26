% Generated Code Do Not Modify
% package org.allbinary.image.opengles

-module('OpenGLStrings').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'GL_ERROR_LABEL'}, "GLError: "),
    erlang:put({This, 'SET'}, "set(GL10)"),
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
        erlang:get(allbinary_java:static_key('OpenGLStrings', instance)).

