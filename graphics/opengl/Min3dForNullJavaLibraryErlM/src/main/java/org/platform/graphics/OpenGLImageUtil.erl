% Generated Code Do Not Modify
% package org.platform.graphics
% import org.allbinary.image.opengles.OpenGLImageUtilBase

-module('OpenGLImageUtil').
-allbinary_package('org.platform.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLImageUtilBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLImageUtilBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLImageUtil':new()),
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
    'OpenGLImageUtilBase':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLImageUtil', instance)).

