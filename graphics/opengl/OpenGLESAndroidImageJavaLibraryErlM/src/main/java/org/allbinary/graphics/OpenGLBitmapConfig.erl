% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.graphics
% import android.graphics.Bitmap

-module('OpenGLBitmapConfig').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, bitmapConfig, undefined),
    ok.


new(BitmapConfig) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BitmapConfig),
    This.

'$init'(This, BitmapConfig) ->
    init_fields(This),
        erlang:put({This, bitmapConfig}, BitmapConfig).

