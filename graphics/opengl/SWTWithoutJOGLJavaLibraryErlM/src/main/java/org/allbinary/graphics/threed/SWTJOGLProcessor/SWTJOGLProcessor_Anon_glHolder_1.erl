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
% package org.allbinary.graphics.threed.SWTJOGLProcessor
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.midlet.MIDlet
% import org.allbinary.graphics.threed.SWTJOGLProcessor
% import org.allbinary.graphics.threed.GLHolder

-module('SWTJOGLProcessor_Anon_glHolder_1').
-allbinary_package('org.allbinary.graphics.threed.SWTJOGLProcessor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GLHolder']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GLHolder', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GLHolder':'$init'(This),
        init_fields(This).

run(This, Renderer) ->
        ok.

