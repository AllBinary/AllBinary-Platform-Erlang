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
% package org.allbinary.input.automation.module.game
% import java.awt.Rectangle
% import org.allbinary.input.automation.module.InputAutomationActionInterface

-module('BasicGameInputAutomationActionInterface').
-allbinary_package('org.allbinary.input.automation.module.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputAutomationActionInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputAutomationActionInterface', Function, Arguments).


% throws Exception
attack(This, Rectangle) ->
    erlang:error({abstract_method, attack}).

% throws Exception
target(This, Rectangle) ->
    erlang:error({abstract_method, target}).

