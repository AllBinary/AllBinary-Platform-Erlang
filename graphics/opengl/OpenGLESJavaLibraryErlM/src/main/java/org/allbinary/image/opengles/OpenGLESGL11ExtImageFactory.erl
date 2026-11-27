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
% package org.allbinary.image.opengles
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory

-module('OpenGLESGL11ExtImageFactory').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLImageFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLImageFactory', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'OpenGLImageFactory':'$init'(This),
    init_fields(This).


getInstance(This, Image, BitmapFactory, TextureFactory) ->
        'OpenGLESGL11ExtImage':new(Image, BitmapFactory, TextureFactory).

