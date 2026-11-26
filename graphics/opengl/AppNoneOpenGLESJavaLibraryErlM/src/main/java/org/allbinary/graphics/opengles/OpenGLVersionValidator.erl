% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import org.allbinary.graphics.opengles.shader.ShaderComposite

-module('OpenGLVersionValidator').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLVersionValidator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EGL_CONTEXT_CLIENT_VERSION_VALUE'}, (-1)),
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
        erlang:get(allbinary_java:static_key('OpenGLVersionValidator', instance)).

isGL31OrHigher(This) ->
        false.

isAvailable(This, GlVersionRequired) when (is_list(GlVersionRequired) orelse GlVersionRequired =:= undefined) ->
        false.

setShaderComposite(This, ShaderComposite, AnyType) ->
        ok.

