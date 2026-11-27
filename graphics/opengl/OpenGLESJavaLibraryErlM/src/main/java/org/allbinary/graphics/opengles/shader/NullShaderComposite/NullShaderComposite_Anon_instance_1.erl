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
% package org.allbinary.graphics.opengles.shader.NullShaderComposite
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory
% import org.allbinary.graphics.opengles.OpenGLCapabilities
% import org.allbinary.graphics.opengles.OpenGLProcessor
% import org.allbinary.graphics.opengles.shader.NullShaderComposite
% import org.allbinary.graphics.opengles.shader.Shader
% import org.allbinary.graphics.opengles.shader.CompositeShaderUpdater
% import org.allbinary.graphics.opengles.shader.ShaderInitializer
% import org.allbinary.graphics.opengles.shader.ModelViewProjection

-module('NullShaderComposite_Anon_instance_1').
-allbinary_package('org.allbinary.graphics.opengles.shader.NullShaderComposite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NullShaderComposite']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('NullShaderComposite', Function, Arguments).

init_fields(This) ->
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7) when (is_list(Jarg0) orelse Jarg0 =:= undefined), (is_tuple(Jarg1) orelse Jarg1 =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7) when (is_list(Jarg0) orelse Jarg0 =:= undefined), (is_tuple(Jarg1) orelse Jarg1 =:= undefined) ->
        'NullShaderComposite':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7),
        init_fields(This).

init(This, Gl) ->
        ok.

