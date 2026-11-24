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
% package org.allbinary.business.user.modules.configuration
% import org.allbinary.business.time.created.TimeCreated
% import org.allbinary.business.time.modified.TimeLastModified
% import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface

-module('UserConfigurationInterface').
-allbinary_package('org.allbinary.business.user.modules.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


getUserEmailConfigurationInterface(This) ->
    erlang:error({abstract_method, getUserEmailConfigurationInterface}).

setUserEmailConfigurationInterface(This, UserEmailConfigurationInterface) ->
    erlang:error({abstract_method, setUserEmailConfigurationInterface}).

getTimeCreated(This) ->
    erlang:error({abstract_method, getTimeCreated}).

getTimeLastModified(This) ->
    erlang:error({abstract_method, getTimeLastModified}).

setTimeCreated(This, TimeCreated) ->
    erlang:error({abstract_method, setTimeCreated}).

setTimeLastModified(This, TimeLastModified) ->
    erlang:error({abstract_method, setTimeLastModified}).

