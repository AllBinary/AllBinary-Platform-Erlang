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
% package org.allbinary.image.opengles
% import javax.microedition.khronos.opengles.GL10

-module('OpenGLESDeviceImageTranslate').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImageTranslate']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImageTranslate', Function, Arguments).

init_fields(This) ->
    erlang:put({This, translateX}, 0.0),
    erlang:put({This, translateY}, 0.0),
    erlang:put({This, translateX2}, 0.0),
    erlang:put({This, translateY2}, 0.0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'OpenGLESImageTranslate':'$init'(This),
    init_fields(This).


translate(This, Gl, OpenGLESImage, X, Y) when is_number(X), is_number(Y) ->
        (fun(Target_N65759) -> (erlang:get({Target_N65759, '$class'})):translate(Target_N65759, Gl, (erlang:get({This, translateX}) + ((erlang:get({erlang:get({OpenGLESImage, openGLESImageProperties}), scaleX}) * X))), (erlang:get({This, translateY}) + ((erlang:get({erlang:get({OpenGLESImage, openGLESImageProperties}), scaleY}) * Y)))) end)(erlang:get({OpenGLESImage, imageProcessor}));
translate(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImageTranslate':translate(This, Argument1, Argument2, Argument3, Argument4).

translate2(This, Gl, OpenGLESImage) ->
        (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):translate(Target_N66039, Gl, erlang:get({This, translateX2}), erlang:get({This, translateY2})) end)(erlang:get({OpenGLESImage, imageProcessor})).

