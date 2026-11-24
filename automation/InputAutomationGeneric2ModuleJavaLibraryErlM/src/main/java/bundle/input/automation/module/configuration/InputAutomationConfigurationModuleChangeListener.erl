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
% package bundle.input.automation.module.configuration
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent

-module('InputAutomationConfigurationModuleChangeListener').
-allbinary_package('bundle.input.automation.module.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


onAdd(This, InputAutomationConfigurationChangeEvent) ->
    erlang:error({abstract_method, onAdd}).

onRemove(This, InputAutomationConfigurationChangeEvent) ->
    erlang:error({abstract_method, onRemove}).

