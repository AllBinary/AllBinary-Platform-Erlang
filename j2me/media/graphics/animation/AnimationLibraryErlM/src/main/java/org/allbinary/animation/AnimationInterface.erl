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
% package org.allbinary.animation
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.paint.LocationPaintableInterface

-module('AnimationInterface').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LocationPaintableInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('LocationPaintableInterface', Function, Arguments).


% throws Exception
nextFrame(This) ->
    erlang:error({abstract_method, nextFrame}).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
    erlang:error({abstract_method, paintThreedXYZ}).

