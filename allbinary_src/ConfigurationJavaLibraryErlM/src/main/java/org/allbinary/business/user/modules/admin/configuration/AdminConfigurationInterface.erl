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
% package org.allbinary.business.user.modules.admin.configuration
% import org.allbinary.business.context.configuration.ContextConfigurationInterface

-module('AdminConfigurationInterface').
-allbinary_package('org.allbinary.business.user.modules.admin.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


% throws Exception
write(This) ->
    erlang:error({abstract_method, write}).

getContextConfigurationInterface(This) ->
    erlang:error({abstract_method, getContextConfigurationInterface}).

setContextConfigurationInterface(This, ContextConfigurationInterface) ->
    erlang:error({abstract_method, setContextConfigurationInterface}).

