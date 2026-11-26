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
% import org.allbinary.graphics.opengles.OpenGLProcessor
% import org.allbinary.logic.string.StringUtil

-module('ShaderComposite').
-allbinary_package('org.allbinary.graphics.opengles.shader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, disableProgramShaderOpenGLProcessor, undefined),
    allbinary_java:init_field(This, requiresOpenGLVersion, undefined),
    allbinary_java:init_field(This, shaderArray, undefined),
    allbinary_java:init_field(This, shaderInitializer, undefined),
    allbinary_java:init_field(This, compositeShaderUpdater, undefined),
    allbinary_java:init_field(This, modelViewProjection, undefined),
    allbinary_java:init_field(This, colorOpenGLProcessor, undefined),
    allbinary_java:init_field(This, vertexOpenGLProcessor, undefined),
    erlang:put({This, useProgramShaderOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, shaderMatrixOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, colorEnableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, normalEnableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, vertexEnableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, textureEnableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, colorDisableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, normalDisableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, vertexDisableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, textureDisableVertexAttribArrayOpenGLProcessor}, 'NullOpenGLProcessorFactory':getInstance()),
    erlang:put({This, uniformLightPositionOpenGLProcessor}, 'NullOpenGLTextureProcessor':getInstance()),
    erlang:put({This, uniformLightColorOpenGLProcessor}, 'NullOpenGLTextureProcessor':getInstance()),
    erlang:put({This, uniformCameraPositionOpenGLProcessor}, 'NullOpenGLTextureProcessor':getInstance()),
    erlang:put({This, uniformTextureUnitOpenGLProcessor}, 'NullOpenGLTextureProcessor':getInstance()),
    allbinary_java:init_field(This, programHandle, 0),
    ok.


new(RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor) when (is_list(RequiresOpenGLVersion) orelse RequiresOpenGLVersion =:= undefined), (is_tuple(ShaderArray) orelse ShaderArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor),
    This.

'$init'(This, RequiresOpenGLVersion, ShaderArray, CompositeShaderUpdater, ShaderInitializer, ModelViewProjection, ColorOpenGLProcessor, VertexOpenGLProcessor, DisableProgramShaderOpenGLProcessor) when (is_list(RequiresOpenGLVersion) orelse RequiresOpenGLVersion =:= undefined), (is_tuple(ShaderArray) orelse ShaderArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, requiresOpenGLVersion}, RequiresOpenGLVersion),
        erlang:put({This, shaderArray}, ShaderArray),
        erlang:put({This, shaderInitializer}, ShaderInitializer),
        erlang:put({This, compositeShaderUpdater}, CompositeShaderUpdater),
        erlang:put({This, modelViewProjection}, ModelViewProjection),
        erlang:put({This, colorOpenGLProcessor}, ColorOpenGLProcessor),
        erlang:put({This, vertexOpenGLProcessor}, VertexOpenGLProcessor),
        erlang:put({This, disableProgramShaderOpenGLProcessor}, DisableProgramShaderOpenGLProcessor).

init(This, Gl) ->
        erlang:put({This, programHandle}, (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):init(Target_N67131, Gl, erlang:get({This, shaderArray}), (fun(Target_N67170) -> (erlang:get({Target_N67170, '$class'})):getArrayInstance(Target_N67170) end)('StringUtil':getInstance())) end)(erlang:get({This, shaderInitializer}))).

