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
% package org.allbinary.game.resource
% import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.util.BasicArrayList

-module('ResourceRelativeRelationshipFactoryInterface').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameFeatureControlledInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameFeatureControlledInterface', Function, Arguments).


% throws Exception
getResourceRelativeRelationshipList(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    erlang:error({abstract_method, getResourceRelativeRelationshipList}).

% throws Exception
addResourceRelativeRelationship(This, Resource, RelativeRelationship) when (is_list(Resource) orelse Resource =:= undefined) ->
    erlang:error({abstract_method, addResourceRelativeRelationship}).

