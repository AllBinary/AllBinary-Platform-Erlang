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
% package org.allbinary.game.layer
% import org.allbinary.util.ABHashtable

-module('LayerPlacementInterface').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


getWidth(This) ->
    erlang:error({abstract_method, getWidth}).

getHeight(This) ->
    erlang:error({abstract_method, getHeight}).

getLayerType(This) ->
    erlang:error({abstract_method, getLayerType}).

% throws Exception
getInstance(This) ->
    erlang:error({abstract_method, getInstance}).

