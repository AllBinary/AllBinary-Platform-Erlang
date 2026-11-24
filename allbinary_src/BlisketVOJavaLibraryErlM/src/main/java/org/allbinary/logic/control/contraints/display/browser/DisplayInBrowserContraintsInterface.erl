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
% package org.allbinary.logic.control.contraints.display.browser

-module('DisplayInBrowserContraintsInterface').
-allbinary_package('org.allbinary.logic.control.contraints.display.browser').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


isMountable(This) ->
    erlang:error({abstract_method, isMountable}).

isFrameable(This) ->
    erlang:error({abstract_method, isFrameable}).

isQuickFrameable(This) ->
    erlang:error({abstract_method, isQuickFrameable}).

setMountable(This, CanBeMounted) when is_boolean(CanBeMounted) ->
    erlang:error({abstract_method, setMountable}).

setFrameable(This, CanBeFramed) when is_boolean(CanBeFramed) ->
    erlang:error({abstract_method, setFrameable}).

setQuickFrameable(This, CanBeQuickFramed) when is_boolean(CanBeQuickFramed) ->
    erlang:error({abstract_method, setQuickFrameable}).

setMountedLink(This, MountedLink) when (is_list(MountedLink) orelse MountedLink =:= undefined) ->
    erlang:error({abstract_method, setMountedLink}).

getMountedLink(This) ->
    erlang:error({abstract_method, getMountedLink}).

