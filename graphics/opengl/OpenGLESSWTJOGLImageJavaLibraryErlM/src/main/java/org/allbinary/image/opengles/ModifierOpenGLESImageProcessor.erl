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

-module('ModifierOpenGLESImageProcessor').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImageProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImageProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'ModifierOpenGLESImageProcessor':new()),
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
    'OpenGLESImageProcessor':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ModifierOpenGLESImageProcessor', instanceC)).

colorMask(This, Gl, Red, Green, Blue, Alpha) when is_number(Red), is_number(Green), is_number(Blue), is_number(Alpha) ->
        (erlang:get({Gl, '$class'})):glColor4f(Gl, Red, Green, Blue, Alpha);
colorMask(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'OpenGLESImageProcessor':colorMask(This, Argument1, Argument2, Argument3, Argument4, Argument5).

