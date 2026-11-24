%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.opengles
% import com.jogamp.opengl.GL
% import com.jogamp.opengl.GL2
% import java.nio.Buffer
% import java.nio.FloatBuffer
% import java.nio.IntBuffer
% import javax.microedition.khronos.opengles.GL11

-module('JOGL11').
-allbinary_package('org.allbinary.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GL11
-allbinary_super(['JOGL10']).
-allbinary_implements(['GL11']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JOGL10', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, gl11, undefined),
    ok.


new(Gl) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Gl),
    This.

'$init'(This, Gl) ->
        '$init'(This, Gl, Gl).

new(Gl, Gl2) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Gl, Gl2),
    This.

'$init'(This, Gl, Gl2) ->
        'JOGL10':'$init'(This, Gl, Gl2),
        init_fields(This),
        put({This, gl11}, (get({This, '$class'})):getJOGLGL(This)).

glBindBuffer(This, Target, Buffer) when is_integer(Target), is_integer(Buffer) ->
        (get({get({This, gl11}), '$class'})):glBindBuffer(get({This, gl11}), Target, Buffer);
glBindBuffer(This, Argument1, Argument2) ->
    'JOGL10':glBindBuffer(This, Argument1, Argument2).

glBufferData(This, Target, Size, Data, Usage) when is_integer(Target), is_integer(Size), is_integer(Usage) ->
        (get({get({This, gl11}), '$class'})):glBufferData(get({This, gl11}), Target, Size, Data, Usage);
glBufferData(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glBufferData(This, Argument1, Argument2, Argument3, Argument4).

glBufferSubData(This, Target, Offset, Size, Data) when is_integer(Target), is_integer(Offset), is_integer(Size) ->
        (get({get({This, gl11}), '$class'})):glBufferSubData(get({This, gl11}), Target, Offset, Size, Data);
glBufferSubData(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glBufferSubData(This, Argument1, Argument2, Argument3, Argument4).

glClipPlanef(This, Plane, Equation, Offset) when is_integer(Plane), (is_tuple(Equation) orelse Equation =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glClipPlanef(get({This, gl11}), Plane, Equation, Offset);
glClipPlanef(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glClipPlanef(This, Argument1, Argument2, Argument3).

glClipPlanef(This, Plane, Equation) when is_integer(Plane) ->
        (get({get({This, gl11}), '$class'})):glClipPlanef(get({This, gl11}), Plane, Equation);
glClipPlanef(This, Argument1, Argument2) ->
    'JOGL10':glClipPlanef(This, Argument1, Argument2).

glColor4ub(This, Red, Green, Blue, Alpha) when is_integer(Red), is_integer(Green), is_integer(Blue), is_integer(Alpha) ->
        (get({get({This, gl11}), '$class'})):glColor4ub(get({This, gl11}), Red, Green, Blue, Alpha);
glColor4ub(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glColor4ub(This, Argument1, Argument2, Argument3, Argument4).

glColorPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glColorPointer(get({This, gl11}), Size, Type, Stride, Offset);
glColorPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glColorPointer(This, Argument1, Argument2, Argument3, Argument4).

glDeleteBuffers(This, N, Buffers, Offset) when is_integer(N), (is_tuple(Buffers) orelse Buffers =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glDeleteBuffers(get({This, gl11}), N, Buffers, Offset);
glDeleteBuffers(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glDeleteBuffers(This, Argument1, Argument2, Argument3).

glDeleteBuffers(This, N, Buffers) when is_integer(N) ->
        (get({get({This, gl11}), '$class'})):glDeleteBuffers(get({This, gl11}), N, Buffers);
glDeleteBuffers(This, Argument1, Argument2) ->
    'JOGL10':glDeleteBuffers(This, Argument1, Argument2).

glDrawElements(This, Mode, Count, Type, Offset) when is_integer(Mode), is_integer(Count), is_integer(Type), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glDrawElements(get({This, gl11}), Mode, Count, Type, Offset);
glDrawElements(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glDrawElements(This, Argument1, Argument2, Argument3, Argument4).

glGenBuffers(This, N, Buffers, Offset) when is_integer(N), (is_tuple(Buffers) orelse Buffers =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGenBuffers(get({This, gl11}), N, Buffers, Offset);
glGenBuffers(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGenBuffers(This, Argument1, Argument2, Argument3).

glGenBuffers(This, N, Buffers) when is_integer(N) ->
        (get({get({This, gl11}), '$class'})):glGenBuffers(get({This, gl11}), N, Buffers);
glGenBuffers(This, Argument1, Argument2) ->
    'JOGL10':glGenBuffers(This, Argument1, Argument2).

glGetBufferParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetBufferParameteriv(get({This, gl11}), Target, Pname, Params, Offset);
glGetBufferParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetBufferParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glGetBufferParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetBufferParameteriv(get({This, gl11}), Target, Pname, Params);
glGetBufferParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetBufferParameteriv(This, Argument1, Argument2, Argument3).

glGetClipPlanef(This, Pname, Eqn, Offset) when is_integer(Pname), (is_tuple(Eqn) orelse Eqn =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetClipPlanef(get({This, gl11}), Pname, Eqn, Offset);
glGetClipPlanef(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetClipPlanef(This, Argument1, Argument2, Argument3).

glGetClipPlanef(This, Pname, Eqn) when is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetClipPlanef(get({This, gl11}), Pname, Eqn);
glGetClipPlanef(This, Argument1, Argument2) ->
    'JOGL10':glGetClipPlanef(This, Argument1, Argument2).

glGetFloatv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetFloatv(get({This, gl11}), Pname, Params, Offset);
glGetFloatv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetFloatv(This, Argument1, Argument2, Argument3).

glGetFloatv(This, Pname, Params) when is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetFloatv(get({This, gl11}), Pname, Params);
glGetFloatv(This, Argument1, Argument2) ->
    'JOGL10':glGetFloatv(This, Argument1, Argument2).

glGetLightfv(This, Light, Pname, Params, Offset) when is_integer(Light), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetLightfv(get({This, gl11}), Light, Pname, Params, Offset);
glGetLightfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetLightfv(This, Argument1, Argument2, Argument3, Argument4).

glGetLightfv(This, Light, Pname, Params) when is_integer(Light), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetLightfv(get({This, gl11}), Light, Pname, Params);
glGetLightfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetLightfv(This, Argument1, Argument2, Argument3).

glGetMaterialfv(This, Face, Pname, Params, Offset) when is_integer(Face), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetMaterialfv(get({This, gl11}), Face, Pname, Params, Offset);
glGetMaterialfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetMaterialfv(This, Argument1, Argument2, Argument3, Argument4).

glGetMaterialfv(This, Face, Pname, Params) when is_integer(Face), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetMaterialfv(get({This, gl11}), Face, Pname, Params);
glGetMaterialfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetMaterialfv(This, Argument1, Argument2, Argument3).

glGetTexEnviv(This, Env, Pname, Params, Offset) when is_integer(Env), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetTexEnviv(get({This, gl11}), Env, Pname, Params, Offset);
glGetTexEnviv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexEnviv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexEnviv(This, Env, Pname, Params) when is_integer(Env), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetTexEnviv(get({This, gl11}), Env, Pname, Params);
glGetTexEnviv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexEnviv(This, Argument1, Argument2, Argument3).

glGetTexParameterfv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetTexParameterfv(get({This, gl11}), Target, Pname, Params, Offset);
glGetTexParameterfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexParameterfv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexParameterfv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetTexParameterfv(get({This, gl11}), Target, Pname, Params);
glGetTexParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexParameterfv(This, Argument1, Argument2, Argument3).

glGetTexParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glGetTexParameteriv(get({This, gl11}), Target, Pname, Params, Offset);
glGetTexParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glGetTexParameteriv(get({This, gl11}), Target, Pname, Params);
glGetTexParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexParameteriv(This, Argument1, Argument2, Argument3).

glIsBuffer(This, Buffer) when is_integer(Buffer) ->
        (get({get({This, gl11}), '$class'})):glIsBuffer(get({This, gl11}), Buffer);
glIsBuffer(This, Argument1) ->
    'JOGL10':glIsBuffer(This, Argument1).

glIsEnabled(This, Cap) when is_integer(Cap) ->
        (get({get({This, gl11}), '$class'})):glIsEnabled(get({This, gl11}), Cap);
glIsEnabled(This, Argument1) ->
    'JOGL10':glIsEnabled(This, Argument1).

glIsTexture(This, Texture) when is_integer(Texture) ->
        (get({get({This, gl11}), '$class'})):glIsTexture(get({This, gl11}), Texture);
glIsTexture(This, Argument1) ->
    'JOGL10':glIsTexture(This, Argument1).

glNormalPointer(This, Type, Stride, Offset) when is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glNormalPointer(get({This, gl11}), Type, Stride, Offset);
glNormalPointer(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glNormalPointer(This, Argument1, Argument2, Argument3).

glPointParameterf(This, Pname, Param) when is_integer(Pname), is_number(Param) ->
        (get({get({This, gl11}), '$class'})):glPointParameterf(get({This, gl11}), Pname, Param);
glPointParameterf(This, Argument1, Argument2) ->
    'JOGL10':glPointParameterf(This, Argument1, Argument2).

glPointParameterfv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glPointParameterfv(get({This, gl11}), Pname, Params, Offset);
glPointParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glPointParameterfv(This, Argument1, Argument2, Argument3).

glPointParameterfv(This, Pname, Params) when is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glPointParameterfv(get({This, gl11}), Pname, Params);
glPointParameterfv(This, Argument1, Argument2) ->
    'JOGL10':glPointParameterfv(This, Argument1, Argument2).

glTexCoordPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glTexCoordPointer(get({This, gl11}), Size, Type, Stride, Offset);
glTexCoordPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexCoordPointer(This, Argument1, Argument2, Argument3, Argument4).

glTexEnvi(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_integer(Param) ->
        (get({get({This, gl11}), '$class'})):glTexEnvi(get({This, gl11}), Target, Pname, Param);
glTexEnvi(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexEnvi(This, Argument1, Argument2, Argument3).

glTexEnviv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glTexEnviv(get({This, gl11}), Target, Pname, Params, Offset);
glTexEnviv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexEnviv(This, Argument1, Argument2, Argument3, Argument4).

glTexEnviv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glTexEnviv(get({This, gl11}), Target, Pname, Params);
glTexEnviv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexEnviv(This, Argument1, Argument2, Argument3).

glTexParameterfv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glTexParameterfv(get({This, gl11}), Target, Pname, Params, Offset);
glTexParameterfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameterfv(This, Argument1, Argument2, Argument3, Argument4).

glTexParameterfv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glTexParameterfv(get({This, gl11}), Target, Pname, Params);
glTexParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameterfv(This, Argument1, Argument2, Argument3).

glTexParameteri(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_integer(Param) ->
        (get({get({This, gl11}), '$class'})):glTexParameteri(get({This, gl11}), Target, Pname, Param);
glTexParameteri(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameteri(This, Argument1, Argument2, Argument3).

glTexParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glTexParameteriv(get({This, gl11}), Target, Pname, Params, Offset);
glTexParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glTexParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (get({get({This, gl11}), '$class'})):glTexParameteriv(get({This, gl11}), Target, Pname, Params);
glTexParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameteriv(This, Argument1, Argument2, Argument3).

glTexParameterxv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glTexParameteriv(get({This, gl11}), Target, Pname, Params, Offset);
glTexParameterxv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameterxv(This, Argument1, Argument2, Argument3, Argument4).

glVertexPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (get({get({This, gl11}), '$class'})):glVertexPointer(get({This, gl11}), Size, Type, Stride, Offset);
glVertexPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glVertexPointer(This, Argument1, Argument2, Argument3, Argument4).

