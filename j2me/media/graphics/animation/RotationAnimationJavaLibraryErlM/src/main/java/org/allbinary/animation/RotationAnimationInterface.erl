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
% import org.allbinary.direction.DirectionalInterface
% import org.allbinary.math.AngleInfo

-module('RotationAnimationInterface').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimationInterface', 'DirectionalInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimationInterface', Function, Arguments).


getAngleInfoP(This) ->
    erlang:error({abstract_method, getAngleInfoP}).

nextRotation(This) ->
    erlang:error({abstract_method, nextRotation}).

previousRotation(This) ->
    erlang:error({abstract_method, previousRotation}).

