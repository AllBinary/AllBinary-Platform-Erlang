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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Gl),
    This.

'$init'(This, Gl) ->
        '$init'(This, Gl, Gl).

new(Gl, Gl2) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Gl, Gl2),
    This.

'$init'(This, Gl, Gl2) ->
        'JOGL10':'$init'(This, Gl, Gl2),
        init_fields(This),
        erlang:put({This, gl11}, (erlang:get({This, '$class'})):getJOGLGL(This)).

glBindBuffer(This, Target, Buffer) when is_integer(Target), is_integer(Buffer) ->
        (fun(Target_N66007) -> (erlang:get({Target_N66007, '$class'})):glBindBuffer(Target_N66007, Target, Buffer) end)(erlang:get({This, gl11}));
glBindBuffer(This, Argument1, Argument2) ->
    'JOGL10':glBindBuffer(This, Argument1, Argument2).

glBufferData(This, Target, Size, Data, Usage) when is_integer(Target), is_integer(Size), is_integer(Usage) ->
        (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):glBufferData(Target_N66111, Target, Size, Data, Usage) end)(erlang:get({This, gl11}));
glBufferData(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glBufferData(This, Argument1, Argument2, Argument3, Argument4).

glBufferSubData(This, Target, Offset, Size, Data) when is_integer(Target), is_integer(Offset), is_integer(Size) ->
        (fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):glBufferSubData(Target_N66257, Target, Offset, Size, Data) end)(erlang:get({This, gl11}));
glBufferSubData(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glBufferSubData(This, Argument1, Argument2, Argument3, Argument4).

glClipPlanef(This, Plane, Equation, Offset) when is_integer(Plane), (is_tuple(Equation) orelse Equation =:= undefined), is_integer(Offset) ->
        (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):glClipPlanef(Target_N66403, Plane, Equation, Offset) end)(erlang:get({This, gl11}));
glClipPlanef(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glClipPlanef(This, Argument1, Argument2, Argument3).

glClipPlanef(This, Plane, Equation) when is_integer(Plane) ->
        (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):glClipPlanef(Target_N66529, Plane, Equation) end)(erlang:get({This, gl11}));
glClipPlanef(This, Argument1, Argument2) ->
    'JOGL10':glClipPlanef(This, Argument1, Argument2).

glColor4ub(This, Red, Green, Blue, Alpha) when is_integer(Red), is_integer(Green), is_integer(Blue), is_integer(Alpha) ->
        (fun(Target_N66633) -> (erlang:get({Target_N66633, '$class'})):glColor4ub(Target_N66633, Red, Green, Blue, Alpha) end)(erlang:get({This, gl11}));
glColor4ub(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glColor4ub(This, Argument1, Argument2, Argument3, Argument4).

glColorPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):glColorPointer(Target_N66779, Size, Type, Stride, Offset) end)(erlang:get({This, gl11}));
glColorPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glColorPointer(This, Argument1, Argument2, Argument3, Argument4).

glDeleteBuffers(This, N, Buffers, Offset) when is_integer(N), (is_tuple(Buffers) orelse Buffers =:= undefined), is_integer(Offset) ->
        (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):glDeleteBuffers(Target_N66921, N, Buffers, Offset) end)(erlang:get({This, gl11}));
glDeleteBuffers(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glDeleteBuffers(This, Argument1, Argument2, Argument3).

glDeleteBuffers(This, N, Buffers) when is_integer(N) ->
        (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):glDeleteBuffers(Target_N67047, N, Buffers) end)(erlang:get({This, gl11}));
glDeleteBuffers(This, Argument1, Argument2) ->
    'JOGL10':glDeleteBuffers(This, Argument1, Argument2).

glDrawElements(This, Mode, Count, Type, Offset) when is_integer(Mode), is_integer(Count), is_integer(Type), is_integer(Offset) ->
        (fun(Target_N67151) -> (erlang:get({Target_N67151, '$class'})):glDrawElements(Target_N67151, Mode, Count, Type, Offset) end)(erlang:get({This, gl11}));
glDrawElements(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glDrawElements(This, Argument1, Argument2, Argument3, Argument4).

glGenBuffers(This, N, Buffers, Offset) when is_integer(N), (is_tuple(Buffers) orelse Buffers =:= undefined), is_integer(Offset) ->
        (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):glGenBuffers(Target_N67293, N, Buffers, Offset) end)(erlang:get({This, gl11}));
glGenBuffers(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGenBuffers(This, Argument1, Argument2, Argument3).

glGenBuffers(This, N, Buffers) when is_integer(N) ->
        (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):glGenBuffers(Target_N67419, N, Buffers) end)(erlang:get({This, gl11}));
glGenBuffers(This, Argument1, Argument2) ->
    'JOGL10':glGenBuffers(This, Argument1, Argument2).

glGetBufferParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):glGetBufferParameteriv(Target_N67523, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetBufferParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetBufferParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glGetBufferParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):glGetBufferParameteriv(Target_N67674, Target, Pname, Params) end)(erlang:get({This, gl11}));
glGetBufferParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetBufferParameteriv(This, Argument1, Argument2, Argument3).

glGetClipPlanef(This, Pname, Eqn, Offset) when is_integer(Pname), (is_tuple(Eqn) orelse Eqn =:= undefined), is_integer(Offset) ->
        (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):glGetClipPlanef(Target_N67799, Pname, Eqn, Offset) end)(erlang:get({This, gl11}));
glGetClipPlanef(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetClipPlanef(This, Argument1, Argument2, Argument3).

glGetClipPlanef(This, Pname, Eqn) when is_integer(Pname) ->
        (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):glGetClipPlanef(Target_N67925, Pname, Eqn) end)(erlang:get({This, gl11}));
glGetClipPlanef(This, Argument1, Argument2) ->
    'JOGL10':glGetClipPlanef(This, Argument1, Argument2).

glGetFloatv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N68029) -> (erlang:get({Target_N68029, '$class'})):glGetFloatv(Target_N68029, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetFloatv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetFloatv(This, Argument1, Argument2, Argument3).

glGetFloatv(This, Pname, Params) when is_integer(Pname) ->
        (fun(Target_N68159) -> (erlang:get({Target_N68159, '$class'})):glGetFloatv(Target_N68159, Pname, Params) end)(erlang:get({This, gl11}));
glGetFloatv(This, Argument1, Argument2) ->
    'JOGL10':glGetFloatv(This, Argument1, Argument2).

glGetLightfv(This, Light, Pname, Params, Offset) when is_integer(Light), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N68263) -> (erlang:get({Target_N68263, '$class'})):glGetLightfv(Target_N68263, Light, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetLightfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetLightfv(This, Argument1, Argument2, Argument3, Argument4).

glGetLightfv(This, Light, Pname, Params) when is_integer(Light), is_integer(Pname) ->
        (fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):glGetLightfv(Target_N68410, Light, Pname, Params) end)(erlang:get({This, gl11}));
glGetLightfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetLightfv(This, Argument1, Argument2, Argument3).

glGetMaterialfv(This, Face, Pname, Params, Offset) when is_integer(Face), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N68535) -> (erlang:get({Target_N68535, '$class'})):glGetMaterialfv(Target_N68535, Face, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetMaterialfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetMaterialfv(This, Argument1, Argument2, Argument3, Argument4).

glGetMaterialfv(This, Face, Pname, Params) when is_integer(Face), is_integer(Pname) ->
        (fun(Target_N68686) -> (erlang:get({Target_N68686, '$class'})):glGetMaterialfv(Target_N68686, Face, Pname, Params) end)(erlang:get({This, gl11}));
glGetMaterialfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetMaterialfv(This, Argument1, Argument2, Argument3).

glGetTexEnviv(This, Env, Pname, Params, Offset) when is_integer(Env), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N68811) -> (erlang:get({Target_N68811, '$class'})):glGetTexEnviv(Target_N68811, Env, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetTexEnviv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexEnviv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexEnviv(This, Env, Pname, Params) when is_integer(Env), is_integer(Pname) ->
        (fun(Target_N68962) -> (erlang:get({Target_N68962, '$class'})):glGetTexEnviv(Target_N68962, Env, Pname, Params) end)(erlang:get({This, gl11}));
glGetTexEnviv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexEnviv(This, Argument1, Argument2, Argument3).

glGetTexParameterfv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):glGetTexParameterfv(Target_N69087, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetTexParameterfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexParameterfv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexParameterfv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N69238) -> (erlang:get({Target_N69238, '$class'})):glGetTexParameterfv(Target_N69238, Target, Pname, Params) end)(erlang:get({This, gl11}));
glGetTexParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexParameterfv(This, Argument1, Argument2, Argument3).

glGetTexParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N69363) -> (erlang:get({Target_N69363, '$class'})):glGetTexParameteriv(Target_N69363, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glGetTexParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glGetTexParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glGetTexParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N69510) -> (erlang:get({Target_N69510, '$class'})):glGetTexParameteriv(Target_N69510, Target, Pname, Params) end)(erlang:get({This, gl11}));
glGetTexParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glGetTexParameteriv(This, Argument1, Argument2, Argument3).

glIsBuffer(This, Buffer) when is_integer(Buffer) ->
        (fun(Target_N69635) -> (erlang:get({Target_N69635, '$class'})):glIsBuffer(Target_N69635, Buffer) end)(erlang:get({This, gl11}));
glIsBuffer(This, Argument1) ->
    'JOGL10':glIsBuffer(This, Argument1).

glIsEnabled(This, Cap) when is_integer(Cap) ->
        (fun(Target_N69719) -> (erlang:get({Target_N69719, '$class'})):glIsEnabled(Target_N69719, Cap) end)(erlang:get({This, gl11}));
glIsEnabled(This, Argument1) ->
    'JOGL10':glIsEnabled(This, Argument1).

glIsTexture(This, Texture) when is_integer(Texture) ->
        (fun(Target_N69799) -> (erlang:get({Target_N69799, '$class'})):glIsTexture(Target_N69799, Texture) end)(erlang:get({This, gl11}));
glIsTexture(This, Argument1) ->
    'JOGL10':glIsTexture(This, Argument1).

glNormalPointer(This, Type, Stride, Offset) when is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (fun(Target_N69879) -> (erlang:get({Target_N69879, '$class'})):glNormalPointer(Target_N69879, Type, Stride, Offset) end)(erlang:get({This, gl11}));
glNormalPointer(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glNormalPointer(This, Argument1, Argument2, Argument3).

glPointParameterf(This, Pname, Param) when is_integer(Pname), is_number(Param) ->
        (fun(Target_N70000) -> (erlang:get({Target_N70000, '$class'})):glPointParameterf(Target_N70000, Pname, Param) end)(erlang:get({This, gl11}));
glPointParameterf(This, Argument1, Argument2) ->
    'JOGL10':glPointParameterf(This, Argument1, Argument2).

glPointParameterfv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N70100) -> (erlang:get({Target_N70100, '$class'})):glPointParameterfv(Target_N70100, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glPointParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glPointParameterfv(This, Argument1, Argument2, Argument3).

glPointParameterfv(This, Pname, Params) when is_integer(Pname) ->
        (fun(Target_N70226) -> (erlang:get({Target_N70226, '$class'})):glPointParameterfv(Target_N70226, Pname, Params) end)(erlang:get({This, gl11}));
glPointParameterfv(This, Argument1, Argument2) ->
    'JOGL10':glPointParameterfv(This, Argument1, Argument2).

glTexCoordPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):glTexCoordPointer(Target_N70330, Size, Type, Stride, Offset) end)(erlang:get({This, gl11}));
glTexCoordPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexCoordPointer(This, Argument1, Argument2, Argument3, Argument4).

glTexEnvi(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_integer(Param) ->
        (fun(Target_N70476) -> (erlang:get({Target_N70476, '$class'})):glTexEnvi(Target_N70476, Target, Pname, Param) end)(erlang:get({This, gl11}));
glTexEnvi(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexEnvi(This, Argument1, Argument2, Argument3).

glTexEnviv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):glTexEnviv(Target_N70597, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glTexEnviv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexEnviv(This, Argument1, Argument2, Argument3, Argument4).

glTexEnviv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N70744) -> (erlang:get({Target_N70744, '$class'})):glTexEnviv(Target_N70744, Target, Pname, Params) end)(erlang:get({This, gl11}));
glTexEnviv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexEnviv(This, Argument1, Argument2, Argument3).

glTexParameterfv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N70869) -> (erlang:get({Target_N70869, '$class'})):glTexParameterfv(Target_N70869, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glTexParameterfv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameterfv(This, Argument1, Argument2, Argument3, Argument4).

glTexParameterfv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N71016) -> (erlang:get({Target_N71016, '$class'})):glTexParameterfv(Target_N71016, Target, Pname, Params) end)(erlang:get({This, gl11}));
glTexParameterfv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameterfv(This, Argument1, Argument2, Argument3).

glTexParameteri(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_integer(Param) ->
        (fun(Target_N71141) -> (erlang:get({Target_N71141, '$class'})):glTexParameteri(Target_N71141, Target, Pname, Param) end)(erlang:get({This, gl11}));
glTexParameteri(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameteri(This, Argument1, Argument2, Argument3).

glTexParameteriv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N71262) -> (erlang:get({Target_N71262, '$class'})):glTexParameteriv(Target_N71262, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glTexParameteriv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameteriv(This, Argument1, Argument2, Argument3, Argument4).

glTexParameteriv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N71409) -> (erlang:get({Target_N71409, '$class'})):glTexParameteriv(Target_N71409, Target, Pname, Params) end)(erlang:get({This, gl11}));
glTexParameteriv(This, Argument1, Argument2, Argument3) ->
    'JOGL10':glTexParameteriv(This, Argument1, Argument2, Argument3).

glTexParameterxv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N71534) -> (erlang:get({Target_N71534, '$class'})):glTexParameteriv(Target_N71534, Target, Pname, Params, Offset) end)(erlang:get({This, gl11}));
glTexParameterxv(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glTexParameterxv(This, Argument1, Argument2, Argument3, Argument4).

glVertexPointer(This, Size, Type, Stride, Offset) when is_integer(Size), is_integer(Type), is_integer(Stride), is_integer(Offset) ->
        (fun(Target_N71681) -> (erlang:get({Target_N71681, '$class'})):glVertexPointer(Target_N71681, Size, Type, Stride, Offset) end)(erlang:get({This, gl11}));
glVertexPointer(This, Argument1, Argument2, Argument3, Argument4) ->
    'JOGL10':glVertexPointer(This, Argument1, Argument2, Argument3, Argument4).

