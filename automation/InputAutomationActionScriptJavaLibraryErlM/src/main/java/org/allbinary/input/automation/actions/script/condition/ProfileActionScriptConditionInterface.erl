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
% package org.allbinary.input.automation.actions.script.condition
% import org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface
% import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface
% import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface

-module('ProfileActionScriptConditionInterface').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProfileActionScriptNodeInterface', 'CustomTreeNodeInterface', 'ProfileActionScriptItemInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProfileActionScriptNodeInterface', Function, Arguments).


addProcessor(This, ProfileActionProcessorInterface) ->
    erlang:error({abstract_method, addProcessor}).

removeProcessor(This, ProfileActionProcessorInterface) ->
    erlang:error({abstract_method, removeProcessor}).

% throws Exception
shouldProcess(This, Frame) ->
    erlang:error({abstract_method, shouldProcess}).

