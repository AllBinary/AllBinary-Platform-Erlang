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
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory
% import org.allbinary.graphics.opengles.OpenGLCapabilities
% import org.allbinary.graphics.opengles.OpenGLProcessor
% import org.allbinary.graphics.opengles.shader.ShaderComposite
% import org.allbinary.graphics.opengles.shader.NullShaderComposite.NullShaderComposite_Anon_instance_1
% import org.allbinary.graphics.opengles.shader.Shader
% import org.allbinary.graphics.opengles.shader.CompositeShaderUpdater
% import org.allbinary.graphics.opengles.shader.ShaderInitializer
% import org.allbinary.graphics.opengles.shader.ModelViewProjection

-module('NullShaderComposite').
-allbinary_package('org.allbinary.graphics.opengles.shader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ShaderComposite']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShaderComposite', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'NullShaderComposite_Anon_instance_1':new(erlang:get({'OpenGLCapabilities':getInstance(), 'VERSION_2_0'}), array:from_list(['Shader':new(), 'Shader':new()]), 'CompositeShaderUpdater':getInstance(), 'ShaderInitializer':getInstance(), 'ModelViewProjection':getInstance(), 'NullOpenGLProcessorFactory':getInstance(), 'NullOpenGLProcessorFactory':getInstance(), 'NullOpenGLProcessorFactory':getInstance())),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NullShaderComposite', instance)).

new(RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor) when (is_list(RequiresOpenGLVersion) orelse RequiresOpenGLVersion =:= undefined), (is_tuple(ShaderArray) orelse ShaderArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor),
    This.

'$init'(This, RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor) when (is_list(RequiresOpenGLVersion) orelse RequiresOpenGLVersion =:= undefined), (is_tuple(ShaderArray) orelse ShaderArray =:= undefined) ->
        'ShaderComposite':'$init'(This, RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor),
        init_fields(This),
        erlang:put({This, useProgramShaderOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()).

