% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.image.opengles
% import javax.microedition.khronos.opengles.GL10

-module('OpenGLESImageProcessor').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLESImageProcessor':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLESImageProcessor', instance)).

translate(This, Gl, TranslateX, TranslateY) when is_number(TranslateX), is_number(TranslateY) ->
        (erlang:get({Gl, '$class'})):glTranslatef(Gl, TranslateX, TranslateY, 0).

rotate(This, Gl, Angle) when is_number(Angle) ->
        (erlang:get({Gl, '$class'})):glRotatef(Gl, (-Angle), 0, 0, 1).

scale(This, Gl, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        (erlang:get({Gl, '$class'})):glScalef(Gl, ScaleX, ScaleY, 1).

colorMask(This, Gl, Red, Green, Blue, Alpha) when is_number(Red), is_number(Green), is_number(Blue), is_number(Alpha) ->
        ok.

