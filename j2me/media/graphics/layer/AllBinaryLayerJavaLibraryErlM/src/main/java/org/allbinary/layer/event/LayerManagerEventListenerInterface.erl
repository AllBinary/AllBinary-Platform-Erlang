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
% package org.allbinary.layer.event
% import org.allbinary.logic.util.event.EventListenerInterface

-module('LayerManagerEventListenerInterface').
-allbinary_package('org.allbinary.layer.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['EventListenerInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('EventListenerInterface', Function, Arguments).


% throws Exception
onCreateLayerManagerEvent(This, LayerManagerEvent) ->
    erlang:error({abstract_method, onCreateLayerManagerEvent}).

% throws Exception
onDeleteLayerManagerEvent(This, LayerManagerEvent) ->
    erlang:error({abstract_method, onDeleteLayerManagerEvent}).

