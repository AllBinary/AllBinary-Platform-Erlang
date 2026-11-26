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
% package org.allbinary.graphics.opengles.shader

-module('AppRendererShaderUpdaterFactory').
-allbinary_package('org.allbinary.graphics.opengles.shader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ShaderUpdater']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShaderUpdater', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'AppRendererShaderUpdaterFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_SHADER_COMPOSITE_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({This, shaderCompositeArray}, erlang:get({This, 'NULL_SHADER_COMPOSITE_ARRAY'})),
    erlang:put({This, shaderOpenGLProcessorArray}, array:new(0, {default, undefined})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ShaderUpdater':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AppRendererShaderUpdaterFactory', instanceC)).

getTestShaders(This) ->
        erlang:get({This, shaderOpenGLProcessorArray}).

setShaderComposite(This, Object3d) ->
        ok.

