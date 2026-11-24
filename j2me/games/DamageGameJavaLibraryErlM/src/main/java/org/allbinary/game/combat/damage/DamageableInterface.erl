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
% package org.allbinary.game.combat.damage
% import org.allbinary.layer.NamedInterface

-module('DamageableInterface').
-allbinary_package('org.allbinary.game.combat.damage').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NamedInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('NamedInterface', Function, Arguments).


% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
    erlang:error({abstract_method, damage}).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
    erlang:error({abstract_method, getDamage}).

