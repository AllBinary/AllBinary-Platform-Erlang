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
% import javax.microedition.khronos.egl.EGLConfig
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('CompositeShaderUpdater').
-allbinary_package('org.allbinary.graphics.opengles.shader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ShaderUpdater']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ShaderUpdater', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'CompositeShaderUpdater':new((fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):getArrayInstance(Target_N65879) end)('StringUtil':getInstance()), (fun(Target_N65903) -> (erlang:get({Target_N65903, '$class'})):getArrayInstance(Target_N65903) end)('StringUtil':getInstance()), (fun(Target_N65927) -> (erlang:get({Target_N65927, '$class'})):getArrayInstance(Target_N65927) end)('StringUtil':getInstance()), erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'}))),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, shaderStrings}, 'ShaderStrings':getInstance()),
    allbinary_java:init_field(This, uniformBlockHandleArray, undefined),
    allbinary_java:init_field(This, uniformBlockArray, undefined),
    allbinary_java:init_field(This, uniformHandleArray, undefined),
    allbinary_java:init_field(This, uniformArray, undefined),
    allbinary_java:init_field(This, attributeHandleArray, undefined),
    allbinary_java:init_field(This, attributeArray, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CompositeShaderUpdater', instanceC)).

new(UniformBlockArray, UniformArray, AttributeArray, AttributeHandleArray) when (is_tuple(UniformBlockArray) orelse UniformBlockArray =:= undefined), (is_tuple(UniformArray) orelse UniformArray =:= undefined), (is_tuple(AttributeArray) orelse AttributeArray =:= undefined), (is_tuple(AttributeHandleArray) orelse AttributeHandleArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UniformBlockArray, UniformArray, AttributeArray, AttributeHandleArray),
    This.

'$init'(This, UniformBlockArray, UniformArray, AttributeArray, AttributeHandleArray) when (is_tuple(UniformBlockArray) orelse UniformBlockArray =:= undefined), (is_tuple(UniformArray) orelse UniformArray =:= undefined), (is_tuple(AttributeArray) orelse AttributeArray =:= undefined), (is_tuple(AttributeHandleArray) orelse AttributeHandleArray =:= undefined) ->
    'ShaderUpdater':'$init'(This),
    init_fields(This),
        erlang:put({This, uniformBlockArray}, UniformBlockArray),
        erlang:put({This, uniformBlockHandleArray}, array:new(array:size(erlang:get({This, uniformBlockArray})), {default, 0})),
        erlang:put({This, uniformArray}, UniformArray),
        erlang:put({This, uniformHandleArray}, array:new(array:size(erlang:get({This, uniformArray})), {default, 0})),
        erlang:put({This, attributeArray}, AttributeArray),
        erlang:put({This, attributeHandleArray}, AttributeHandleArray).

onSurfaceCreated(This, Gl, EglConfig, ProgramHandle) when is_integer(ProgramHandle) ->
        ok;
onSurfaceCreated(This, Argument1, Argument2, Argument3) ->
    'ShaderUpdater':onSurfaceCreated(This, Argument1, Argument2, Argument3).

onSurfaceDestroyed(This, Gl) ->
        ok.

