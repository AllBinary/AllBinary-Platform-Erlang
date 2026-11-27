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
% package org.allbinary.graphics.opengles.renderer
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AllBinaryRendererBase3').
-allbinary_package('org.allbinary.graphics.opengles.renderer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
update(This, Gl) ->
        (fun Loop() -> case ((fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):size(Target_N65926) end)(erlang:get({This, list})) > 0) of true ->
            OpenGLESImage = (fun(Target_N65811) -> (erlang:get({Target_N65811, '$class'})):removeAt(Target_N65811, 0) end)(erlang:get({This, list})),
            case (OpenGLESImage =/= undefined) of
                true ->
                (erlang:get({OpenGLESImage, '$class'})):set(OpenGLESImage, Gl);
                false -> ok
            end,
            Loop();
        false -> ok end end)().

add(This, Image) ->
        (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):add(Target_N66021, Image) end)(erlang:get({This, list})).

