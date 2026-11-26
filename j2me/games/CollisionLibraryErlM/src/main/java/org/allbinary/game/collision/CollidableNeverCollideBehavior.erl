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

-module('CollidableNeverCollideBehavior').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableBaseBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableBaseBehavior', Function, Arguments).

init_fields(This) ->
    ok.


new(IsCollidable) when is_boolean(IsCollidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, IsCollidable),
    This.

'$init'(This, IsCollidable) when is_boolean(IsCollidable) ->
        'CollidableBaseBehavior':'$init'(This, IsCollidable),
        init_fields(This).

isCollision(This, OwnerLayer, AllbinaryCollidableLayer) ->
        false.

% throws Exception
collide(This, OwnerLayer, AllbinaryCollidableLayer) ->
        ok.

collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        ok.

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        false.

