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
% package org.allbinary.game.collision
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.layer.AllBinaryLayer

-module('CollisionHelper').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, sourceLayerInterface, undefined),
    ok.


new(SourceLayerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SourceLayerInterface),
    This.

'$init'(This, SourceLayerInterface) ->
    init_fields(This),
        erlang:put({This, sourceLayerInterface}, SourceLayerInterface).

isCollidable(This, LayerInterface) ->
        true.

getOwnerLayerInterface(This) ->
        erlang:get({This, sourceLayerInterface}).

setOwnerLayerInterface(This, SourceLayerInterface) ->
        erlang:put({This, sourceLayerInterface}, SourceLayerInterface).

