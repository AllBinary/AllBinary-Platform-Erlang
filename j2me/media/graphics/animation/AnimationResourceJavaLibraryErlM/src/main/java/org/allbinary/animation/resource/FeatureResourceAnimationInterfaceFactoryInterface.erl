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
% package org.allbinary.animation.resource
% import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
% import org.allbinary.game.resource.RectangleResourceFactoryInterface
% import org.allbinary.util.ABHashtable

-module('FeatureResourceAnimationInterfaceFactoryInterface').
-allbinary_package('org.allbinary.animation.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ResourceAnimationInterfaceFactoryInterface', 'RectangleResourceFactoryInterface', 'GameFeatureControlledInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('ResourceAnimationInterfaceFactoryInterface', Function, Arguments).


getHashtable(This) ->
    erlang:error({abstract_method, getHashtable}).

