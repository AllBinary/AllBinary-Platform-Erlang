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
% import com.jogamp.opengl.glu.GLU
% import com.jogamp.opengl.GL
% import com.jogamp.opengl.GL2
% import java.nio.Buffer
% import java.nio.FloatBuffer
% import java.nio.IntBuffer
% import javax.microedition.khronos.opengles.GL10

-module('JOGL10').
-allbinary_package('org.allbinary.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GL10
-allbinary_implements(['GL10']).

init_fields(This) ->
    erlang:put({This, 'RED'}, "red: "),
    erlang:put({This, 'GREEN'}, " green: "),
    erlang:put({This, 'BLUE'}, " blue: "),
    erlang:put({This, 'ALPHA'}, " alpha: "),
    erlang:put({This, 'PNAME'}, "pname: "),
    erlang:put({This, '_PNAME'}, " pname: "),
    erlang:put({This, 'PARAM'}, " param: "),
    erlang:put({This, 'PARAMS'}, " params: "),
    erlang:put({This, 'LIGHT'}, "light: "),
    erlang:put({This, 'FACE'}, "face: "),
    erlang:put({This, 'TARGET'}, "target: "),
    allbinary_java:init_field(This, gl10, undefined),
    allbinary_java:init_field(This, glu, undefined),
    allbinary_java:init_field(This, 'GL_LINE', 0),
    allbinary_java:init_field(This, 'GL_QUAD_STRIP', 0),
    ok.


new(Gl, Gl2) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Gl, Gl2),
    This.

'$init'(This, Gl, Gl2) ->
    init_fields(This),
        erlang:put({This, gl10}, Gl2),
        erlang:put({This, glu}, 'GLU':createGLU(erlang:get({This, gl10}))),
        erlang:put({This, 'GL_LINE'}, erlang:get(allbinary_java:static_key('GL2', 'GL_LINE'))),
        erlang:put({This, 'GL_QUAD_STRIP'}, erlang:get(allbinary_java:static_key('GL2', 'GL_QUAD_STRIP'))).

getJOGLGL(This) ->
        erlang:get({This, gl10}).

glActiveTexture(This, Texture) when is_integer(Texture) ->
        (fun(Target_N66608) -> (erlang:get({Target_N66608, '$class'})):glActiveTexture(Target_N66608, Texture) end)(erlang:get({This, gl10})).

glAlphaFunc(This, Func, Ref) when is_integer(Func), is_number(Ref) ->
        (fun(Target_N66691) -> (erlang:get({Target_N66691, '$class'})):glAlphaFunc(Target_N66691, Func, Ref) end)(erlang:get({This, gl10})).

glBindTexture(This, Target, Texture) when is_integer(Target), is_integer(Texture) ->
        (fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):glBindTexture(Target_N66791, Target, Texture) end)(erlang:get({This, gl10})).

glBlendFunc(This, Sfactor, Dfactor) when is_integer(Sfactor), is_integer(Dfactor) ->
        (fun(Target_N66895) -> (erlang:get({Target_N66895, '$class'})):glBlendFunc(Target_N66895, Sfactor, Dfactor) end)(erlang:get({This, gl10})).

glClear(This, Mask) when is_integer(Mask) ->
        (fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):glClear(Target_N66995, Mask) end)(erlang:get({This, gl10})).

glClearColor(This, Red, Green, Blue, Alpha) when is_number(Red), is_number(Green), is_number(Blue), is_number(Alpha) ->
        (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):glClearColor(Target_N67074, Red, Green, Blue, Alpha) end)(erlang:get({This, gl10})).

glClearDepthf(This, Depth) when is_number(Depth) ->
        (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):glClearDepthf(Target_N67216, Depth) end)(erlang:get({This, gl10})).

glClearStencil(This, S) when is_integer(S) ->
        (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):glClearStencil(Target_N67299, S) end)(erlang:get({This, gl10})).

glClientActiveTexture(This, Texture) when is_integer(Texture) ->
        (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):glClientActiveTexture(Target_N67382, Texture) end)(erlang:get({This, gl10})).

glColor4f(This, Red, Green, Blue, Alpha) when is_number(Red), is_number(Green), is_number(Blue), is_number(Alpha) ->
        (fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):glColor4f(Target_N67461, Red, Green, Blue, Alpha) end)(erlang:get({This, gl10})).

glColorMask(This, Red, Green, Blue, Alpha) when is_boolean(Red), is_boolean(Green), is_boolean(Blue), is_boolean(Alpha) ->
        (fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):glColorMask(Target_N67603, Red, Green, Blue, Alpha) end)(erlang:get({This, gl10})).

glColorPointer(This, Size, Type, Stride, Pointer) when is_integer(Size), is_integer(Type), is_integer(Stride) ->
        (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):glColorPointer(Target_N67749, Size, Type, Stride, Pointer) end)(erlang:get({This, gl10})).

glCompressedTexImage2D(This, Target, Level, Internalformat, Width, Height, Border, ImageSize, Data) when is_integer(Target), is_integer(Level), is_integer(Internalformat), is_integer(Width), is_integer(Height), is_integer(Border), is_integer(ImageSize) ->
        (fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):glCompressedTexImage2D(Target_N67895, Target, Level, Internalformat, Width, Height, Border, ImageSize, Data) end)(erlang:get({This, gl10})).

glCompressedTexSubImage2D(This, Target, Level, Xoffset, Yoffset, Width, Height, Format, ImageSize, Data) when is_integer(Target), is_integer(Level), is_integer(Xoffset), is_integer(Yoffset), is_integer(Width), is_integer(Height), is_integer(Format), is_integer(ImageSize) ->
        (fun(Target_N68125) -> (erlang:get({Target_N68125, '$class'})):glCompressedTexSubImage2D(Target_N68125, Target, Level, Xoffset, Yoffset, Width, Height, Format, ImageSize, Data) end)(erlang:get({This, gl10})).

glCopyTexImage2D(This, Target, Level, Internalformat, X, Y, Width, Height, Border) when is_integer(Target), is_integer(Level), is_integer(Internalformat), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height), is_integer(Border) ->
        (fun(Target_N68376) -> (erlang:get({Target_N68376, '$class'})):glCopyTexImage2D(Target_N68376, Target, Level, Internalformat, X, Y, Width, Height, Border) end)(erlang:get({This, gl10})).

glCopyTexSubImage2D(This, Target, Level, Xoffset, Yoffset, X, Y, Width, Height) when is_integer(Target), is_integer(Level), is_integer(Xoffset), is_integer(Yoffset), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (fun(Target_N68602) -> (erlang:get({Target_N68602, '$class'})):glCopyTexSubImage2D(Target_N68602, Target, Level, Xoffset, Yoffset, X, Y, Width, Height) end)(erlang:get({This, gl10})).

glCullFace(This, Mode) when is_integer(Mode) ->
        (fun(Target_N68828) -> (erlang:get({Target_N68828, '$class'})):glCullFace(Target_N68828, Mode) end)(erlang:get({This, gl10})).

glDeleteTextures(This, N, Textures, Offset) when is_integer(N), (is_tuple(Textures) orelse Textures =:= undefined), is_integer(Offset) ->
        (fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):glDeleteTextures(Target_N68907, N, Textures, Offset) end)(erlang:get({This, gl10})).

glDeleteTextures(This, N, Textures) when is_integer(N) ->
        (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):glDeleteTextures(Target_N69033, N, Textures) end)(erlang:get({This, gl10})).

glDepthFunc(This, Func) when is_integer(Func) ->
        (fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):glDepthFunc(Target_N69137, Func) end)(erlang:get({This, gl10})).

glDepthMask(This, Flag) when is_boolean(Flag) ->
        (fun(Target_N69216) -> (erlang:get({Target_N69216, '$class'})):glDepthMask(Target_N69216, Flag) end)(erlang:get({This, gl10})).

glDepthRangef(This, ZNear, ZFar) when is_number(ZNear), is_number(ZFar) ->
        (fun(Target_N69295) -> (erlang:get({Target_N69295, '$class'})):glDepthRangef(Target_N69295, ZNear, ZFar) end)(erlang:get({This, gl10})).

glDisable(This, Cap) when is_integer(Cap) ->
        (fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):glDisable(Target_N69395, Cap) end)(erlang:get({This, gl10})).

glDisableClientState(This, Array) when is_integer(Array) ->
        (fun(Target_N69478) -> (erlang:get({Target_N69478, '$class'})):glDisableClientState(Target_N69478, Array) end)(erlang:get({This, gl10})).

glDrawArrays(This, Mode, First, Count) when is_integer(Mode), is_integer(First), is_integer(Count) ->
        (fun(Target_N69557) -> (erlang:get({Target_N69557, '$class'})):glDrawArrays(Target_N69557, Mode, First, Count) end)(erlang:get({This, gl10})).

glDrawElements(This, Mode, Count, Type, Indices) when is_integer(Mode), is_integer(Count), is_integer(Type) ->
        (fun(Target_N69678) -> (erlang:get({Target_N69678, '$class'})):glDrawElements(Target_N69678, Mode, Count, Type, Indices) end)(erlang:get({This, gl10})).

glEnable(This, Cap) when is_integer(Cap) ->
        (fun(Target_N69824) -> (erlang:get({Target_N69824, '$class'})):glEnable(Target_N69824, Cap) end)(erlang:get({This, gl10})).

glEnableClientState(This, Array) when is_integer(Array) ->
        (fun(Target_N69903) -> (erlang:get({Target_N69903, '$class'})):glEnableClientState(Target_N69903, Array) end)(erlang:get({This, gl10})).

glFinish(This) ->
        (fun(Target_N69982) -> (erlang:get({Target_N69982, '$class'})):glFinish(Target_N69982) end)(erlang:get({This, gl10})).

glFlush(This) ->
        (fun(Target_N70034) -> (erlang:get({Target_N70034, '$class'})):glFlush(Target_N70034) end)(erlang:get({This, gl10})).

glFogf(This, Pname, Param) when is_integer(Pname), is_number(Param) ->
        (fun(Target_N70086) -> (erlang:get({Target_N70086, '$class'})):glFogf(Target_N70086, Pname, Param) end)(erlang:get({This, gl10})).

glFogfv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N70186) -> (erlang:get({Target_N70186, '$class'})):glFogfv(Target_N70186, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glFogfv(This, Pname, Params) when is_integer(Pname) ->
        (fun(Target_N70312) -> (erlang:get({Target_N70312, '$class'})):glFogfv(Target_N70312, Pname, Params) end)(erlang:get({This, gl10})).

glFrontFace(This, Mode) when is_integer(Mode) ->
        (fun(Target_N70416) -> (erlang:get({Target_N70416, '$class'})):glFrontFace(Target_N70416, Mode) end)(erlang:get({This, gl10})).

glFrustumf(This, Left, Right, Bottom, Top, ZNear, ZFar) when is_number(Left), is_number(Right), is_number(Bottom), is_number(Top), is_number(ZNear), is_number(ZFar) ->
        (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):glFrustumf(Target_N70499, Left, Right, Bottom, Top, ZNear, ZFar) end)(erlang:get({This, gl10})).

glGenTextures(This, N, Textures, Offset) when is_integer(N), (is_tuple(Textures) orelse Textures =:= undefined), is_integer(Offset) ->
        (fun(Target_N70683) -> (erlang:get({Target_N70683, '$class'})):glGenTextures(Target_N70683, N, Textures, Offset) end)(erlang:get({This, gl10})).

glGenTextures(This, N, Textures) when is_integer(N) ->
        (fun(Target_N70813) -> (erlang:get({Target_N70813, '$class'})):glGenTextures(Target_N70813, N, Textures) end)(erlang:get({This, gl10})).

glGetError(This) ->
        (fun(Target_N70917) -> (erlang:get({Target_N70917, '$class'})):glGetError(Target_N70917) end)(erlang:get({This, gl10})).

glGetIntegerv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N70966) -> (erlang:get({Target_N70966, '$class'})):glGetIntegerv(Target_N70966, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glGetIntegerv(This, Pname, Params) when is_integer(Pname) ->
        (fun(Target_N71092) -> (erlang:get({Target_N71092, '$class'})):glGetIntegerv(Target_N71092, Pname, Params) end)(erlang:get({This, gl10})).

glGetString(This, Name) when is_integer(Name) ->
        (fun(Target_N71196) -> (erlang:get({Target_N71196, '$class'})):glGetString(Target_N71196, Name) end)(erlang:get({This, gl10})).

glHint(This, Target, Mode) when is_integer(Target), is_integer(Mode) ->
        (fun(Target_N71276) -> (erlang:get({Target_N71276, '$class'})):glHint(Target_N71276, Target, Mode) end)(erlang:get({This, gl10})).

glLightModelf(This, Pname, Param) when is_integer(Pname), is_number(Param) ->
        (fun(Target_N71376) -> (erlang:get({Target_N71376, '$class'})):glLightModelf(Target_N71376, Pname, Param) end)(erlang:get({This, gl10})).

glLightModelfv(This, Pname, Params, Offset) when is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N71476) -> (erlang:get({Target_N71476, '$class'})):glLightModelfv(Target_N71476, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glLightModelfv(This, Pname, Params) when is_integer(Pname) ->
        (fun(Target_N71602) -> (erlang:get({Target_N71602, '$class'})):glLightModelfv(Target_N71602, Pname, Params) end)(erlang:get({This, gl10})).

glLightf(This, Light, Pname, Param) when is_integer(Light), is_integer(Pname), is_number(Param) ->
        (fun(Target_N71706) -> (erlang:get({Target_N71706, '$class'})):glLightf(Target_N71706, Light, Pname, Param) end)(erlang:get({This, gl10})).

glLightfv(This, Light, Pname, Params, Offset) when is_integer(Light), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N71831) -> (erlang:get({Target_N71831, '$class'})):glLightfv(Target_N71831, Light, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glLightfv(This, Light, Pname, Params) when is_integer(Light), is_integer(Pname) ->
        (fun(Target_N71978) -> (erlang:get({Target_N71978, '$class'})):glLightfv(Target_N71978, Light, Pname, Params) end)(erlang:get({This, gl10})).

glLineWidth(This, Width) when is_number(Width) ->
        (fun(Target_N72103) -> (erlang:get({Target_N72103, '$class'})):glLineWidth(Target_N72103, Width) end)(erlang:get({This, gl10})).

glLoadIdentity(This) ->
        (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):glLoadIdentity(Target_N72186) end)(erlang:get({This, gl10})).

glLoadMatrixf(This, M, Offset) when (is_tuple(M) orelse M =:= undefined), is_integer(Offset) ->
        (fun(Target_N72242) -> (erlang:get({Target_N72242, '$class'})):glLoadMatrixf(Target_N72242, M, Offset) end)(erlang:get({This, gl10})).

glLoadMatrixf(This, M) ->
        (fun(Target_N72347) -> (erlang:get({Target_N72347, '$class'})):glLoadMatrixf(Target_N72347, M) end)(erlang:get({This, gl10})).

glLogicOp(This, Opcode) when is_integer(Opcode) ->
        (fun(Target_N72430) -> (erlang:get({Target_N72430, '$class'})):glLogicOp(Target_N72430, Opcode) end)(erlang:get({This, gl10})).

glMaterialf(This, Face, Pname, Param) when is_integer(Face), is_integer(Pname), is_number(Param) ->
        (fun(Target_N72513) -> (erlang:get({Target_N72513, '$class'})):glMaterialf(Target_N72513, Face, Pname, Param) end)(erlang:get({This, gl10})).

glMaterialfv(This, Face, Pname, Params, Offset) when is_integer(Face), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N72634) -> (erlang:get({Target_N72634, '$class'})):glMaterialfv(Target_N72634, Face, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glMaterialfv(This, Face, Pname, Params) when is_integer(Face), is_integer(Pname) ->
        (fun(Target_N72781) -> (erlang:get({Target_N72781, '$class'})):glMaterialfv(Target_N72781, Face, Pname, Params) end)(erlang:get({This, gl10})).

glMatrixMode(This, Mode) when is_integer(Mode) ->
        (fun(Target_N72906) -> (erlang:get({Target_N72906, '$class'})):glMatrixMode(Target_N72906, Mode) end)(erlang:get({This, gl10})).

glMultMatrixf(This, M, Offset) when (is_tuple(M) orelse M =:= undefined), is_integer(Offset) ->
        (fun(Target_N72989) -> (erlang:get({Target_N72989, '$class'})):glMultMatrixf(Target_N72989, M, Offset) end)(erlang:get({This, gl10})).

glMultMatrixf(This, M) ->
        (fun(Target_N73094) -> (erlang:get({Target_N73094, '$class'})):glMultMatrixf(Target_N73094, M) end)(erlang:get({This, gl10})).

glMultiTexCoord4f(This, Target, S, T, R, Q) when is_integer(Target), is_number(S), is_number(T), is_number(R), is_number(Q) ->
        (fun(Target_N73177) -> (erlang:get({Target_N73177, '$class'})):glMultiTexCoord4f(Target_N73177, Target, S, T, R, Q) end)(erlang:get({This, gl10})).

glNormal3f(This, Nx, Ny, Nz) when is_number(Nx), is_number(Ny), is_number(Nz) ->
        (fun(Target_N73344) -> (erlang:get({Target_N73344, '$class'})):glNormal3f(Target_N73344, Nx, Ny, Nz) end)(erlang:get({This, gl10})).

glNormalPointer(This, Type, Stride, Pointer) when is_integer(Type), is_integer(Stride) ->
        (fun(Target_N73469) -> (erlang:get({Target_N73469, '$class'})):glNormalPointer(Target_N73469, Type, Stride, Pointer) end)(erlang:get({This, gl10})).

glOrthof(This, Left, Right, Bottom, Top, ZNear, ZFar) when is_number(Left), is_number(Right), is_number(Bottom), is_number(Top), is_number(ZNear), is_number(ZFar) ->
        (fun(Target_N73598) -> (erlang:get({Target_N73598, '$class'})):glOrthof(Target_N73598, Left, Right, Bottom, Top, ZNear, ZFar) end)(erlang:get({This, gl10})).

glPixelStorei(This, Pname, Param) when is_integer(Pname), is_integer(Param) ->
        (fun(Target_N73782) -> (erlang:get({Target_N73782, '$class'})):glPixelStorei(Target_N73782, Pname, Param) end)(erlang:get({This, gl10})).

glPointSize(This, Size) when is_number(Size) ->
        (fun(Target_N73886) -> (erlang:get({Target_N73886, '$class'})):glPointSize(Target_N73886, Size) end)(erlang:get({This, gl10})).

glPolygonOffset(This, Factor, Units) when is_number(Factor), is_number(Units) ->
        (fun(Target_N73965) -> (erlang:get({Target_N73965, '$class'})):glPolygonOffset(Target_N73965, Factor, Units) end)(erlang:get({This, gl10})).

glPopMatrix(This) ->
        (fun(Target_N74069) -> (erlang:get({Target_N74069, '$class'})):glPopMatrix(Target_N74069) end)(erlang:get({This, gl10})).

glPushMatrix(This) ->
        (fun(Target_N74125) -> (erlang:get({Target_N74125, '$class'})):glPushMatrix(Target_N74125) end)(erlang:get({This, gl10})).

glReadPixels(This, X, Y, Width, Height, Format, Type, Pixels) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height), is_integer(Format), is_integer(Type) ->
        (fun(Target_N74177) -> (erlang:get({Target_N74177, '$class'})):glReadPixels(Target_N74177, X, Y, Width, Height, Format, Type, Pixels) end)(erlang:get({This, gl10})).

glRotatef(This, Angle, X, Y, Z) when is_number(Angle), is_number(X), is_number(Y), is_number(Z) ->
        (fun(Target_N74386) -> (erlang:get({Target_N74386, '$class'})):glRotatef(Target_N74386, Angle, X, Y, Z) end)(erlang:get({This, gl10})).

glRotatex(This, Angle, X, Y, Z) when is_integer(Angle), is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N74528) -> (erlang:get({Target_N74528, '$class'})):glRotatef(Target_N74528, Angle, X, Y, Z) end)(erlang:get({This, gl10})).

glSampleCoverage(This, Value, Invert) when is_number(Value), is_boolean(Invert) ->
        (fun(Target_N74670) -> (erlang:get({Target_N74670, '$class'})):glSampleCoverage(Target_N74670, Value, Invert) end)(erlang:get({This, gl10})).

glScalef(This, X, Y, Z) when is_number(X), is_number(Y), is_number(Z) ->
        (fun(Target_N74770) -> (erlang:get({Target_N74770, '$class'})):glScalef(Target_N74770, X, Y, Z) end)(erlang:get({This, gl10})).

glScalex(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N74895) -> (erlang:get({Target_N74895, '$class'})):glScalef(Target_N74895, X, Y, Z) end)(erlang:get({This, gl10})).

glScissor(This, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (fun(Target_N75016) -> (erlang:get({Target_N75016, '$class'})):glScissor(Target_N75016, X, Y, Width, Height) end)(erlang:get({This, gl10})).

glShadeModel(This, Mode) when is_integer(Mode) ->
        (fun(Target_N75158) -> (erlang:get({Target_N75158, '$class'})):glShadeModel(Target_N75158, Mode) end)(erlang:get({This, gl10})).

glStencilFunc(This, Func, Ref, Mask) when is_integer(Func), is_integer(Ref), is_integer(Mask) ->
        (fun(Target_N75237) -> (erlang:get({Target_N75237, '$class'})):glStencilFunc(Target_N75237, Func, Ref, Mask) end)(erlang:get({This, gl10})).

glStencilMask(This, Mask) when is_integer(Mask) ->
        (fun(Target_N75358) -> (erlang:get({Target_N75358, '$class'})):glStencilMask(Target_N75358, Mask) end)(erlang:get({This, gl10})).

glStencilOp(This, Fail, Zfail, Zpass) when is_integer(Fail), is_integer(Zfail), is_integer(Zpass) ->
        (fun(Target_N75437) -> (erlang:get({Target_N75437, '$class'})):glStencilOp(Target_N75437, Fail, Zfail, Zpass) end)(erlang:get({This, gl10})).

glTexCoordPointer(This, Size, Type, Stride, Pointer) when is_integer(Size), is_integer(Type), is_integer(Stride) ->
        (fun(Target_N75558) -> (erlang:get({Target_N75558, '$class'})):glTexCoordPointer(Target_N75558, Size, Type, Stride, Pointer) end)(erlang:get({This, gl10})).

glTexEnvf(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_number(Param) ->
        (fun(Target_N75704) -> (erlang:get({Target_N75704, '$class'})):glTexEnvf(Target_N75704, Target, Pname, Param) end)(erlang:get({This, gl10})).

glTexEnvfv(This, Target, Pname, Params, Offset) when is_integer(Target), is_integer(Pname), (is_tuple(Params) orelse Params =:= undefined), is_integer(Offset) ->
        (fun(Target_N75825) -> (erlang:get({Target_N75825, '$class'})):glTexEnvfv(Target_N75825, Target, Pname, Params, Offset) end)(erlang:get({This, gl10})).

glTexEnvfv(This, Target, Pname, Params) when is_integer(Target), is_integer(Pname) ->
        (fun(Target_N75972) -> (erlang:get({Target_N75972, '$class'})):glTexEnvfv(Target_N75972, Target, Pname, Params) end)(erlang:get({This, gl10})).

glTexImage2D(This, Target, Level, Internalformat, Width, Height, Border, Format, Type, Pixels) when is_integer(Target), is_integer(Level), is_integer(Internalformat), is_integer(Width), is_integer(Height), is_integer(Border), is_integer(Format), is_integer(Type) ->
        (fun(Target_N76097) -> (erlang:get({Target_N76097, '$class'})):glTexImage2D(Target_N76097, Target, Level, Internalformat, Width, Height, Border, Format, Type, Pixels) end)(erlang:get({This, gl10})).

glTexParameterf(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_number(Param) ->
        (fun(Target_N76352) -> (erlang:get({Target_N76352, '$class'})):glTexParameterf(Target_N76352, Target, Pname, Param) end)(erlang:get({This, gl10})).

glTexParameteri(This, Target, Pname, Param) when is_integer(Target), is_integer(Pname), is_integer(Param) ->
        (fun(Target_N76473) -> (erlang:get({Target_N76473, '$class'})):glTexParameteri(Target_N76473, Target, Pname, Param) end)(erlang:get({This, gl10})).

glTexSubImage2D(This, Target, Level, Xoffset, Yoffset, Width, Height, Format, Type, Pixels) when is_integer(Target), is_integer(Level), is_integer(Xoffset), is_integer(Yoffset), is_integer(Width), is_integer(Height), is_integer(Format), is_integer(Type) ->
        (fun(Target_N76594) -> (erlang:get({Target_N76594, '$class'})):glTexSubImage2D(Target_N76594, Target, Level, Xoffset, Yoffset, Width, Height, Format, Type, Pixels) end)(erlang:get({This, gl10})).

glTranslatef(This, X, Y, Z) when is_number(X), is_number(Y), is_number(Z) ->
        (fun(Target_N76849) -> (erlang:get({Target_N76849, '$class'})):glTranslatef(Target_N76849, X, Y, Z) end)(erlang:get({This, gl10})).

glVertexPointer(This, Size, Type, Stride, Pointer) when is_integer(Size), is_integer(Type), is_integer(Stride) ->
        (fun(Target_N76970) -> (erlang:get({Target_N76970, '$class'})):glVertexPointer(Target_N76970, Size, Type, Stride, Pointer) end)(erlang:get({This, gl10})).

glViewport(This, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        (fun(Target_N77120) -> (erlang:get({Target_N77120, '$class'})):glViewport(Target_N77120, X, Y, Width, Height) end)(erlang:get({This, gl10})).

glBegin(This, I) when is_integer(I) ->
        (fun(Target_N77262) -> (erlang:get({Target_N77262, '$class'})):glBegin(Target_N77262, I) end)(erlang:get({This, gl10})).

glEnd(This) ->
        (fun(Target_N77345) -> (erlang:get({Target_N77345, '$class'})):glEnd(Target_N77345) end)(erlang:get({This, gl10})).

glVertex3f(This, F, F2, F3) when is_number(F), is_number(F2), is_number(F3) ->
        (fun(Target_N77397) -> (erlang:get({Target_N77397, '$class'})):glVertex3f(Target_N77397, F, F2, F3) end)(erlang:get({This, gl10})).

glPolygonMode(This, I, I1) when is_integer(I), is_integer(I1) ->
        (fun(Target_N77514) -> (erlang:get({Target_N77514, '$class'})):glPolygonMode(Target_N77514, I, I1) end)(erlang:get({This, gl10})).

