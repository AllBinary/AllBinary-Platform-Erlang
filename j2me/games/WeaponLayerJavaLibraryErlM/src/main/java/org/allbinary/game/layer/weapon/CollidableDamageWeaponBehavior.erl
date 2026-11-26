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
% package org.allbinary.game.layer.weapon
% import org.allbinary.game.collision.CollidableHelperFactory
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.collision.CollisionHelper
% import org.allbinary.game.collision.CollisionType
% import org.allbinary.game.collision.CollisionTypeFactory
% import org.allbinary.game.combat.damage.DamageableInterface
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior
% import org.allbinary.layer.AllBinaryLayer

-module('CollidableDamageWeaponBehavior').
-allbinary_package('org.allbinary.game.layer.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableDestroyableDamageableBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableDestroyableDamageableBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, collided, false),
    allbinary_java:init_field(This, collisionHelper, undefined),
    ok.


new(Collidable) when is_boolean(Collidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Collidable),
    This.

'$init'(This, Collidable) when is_boolean(Collidable) ->
        'CollidableDestroyableDamageableBehavior':'$init'(This, Collidable),
        init_fields(This),
        (erlang:get({This, '$class'})):setCollided(This, false),
        (erlang:get({This, '$class'})):setCollidable(This, true),
        erlang:put({This, collisionHelper}, 'CollidableHelperFactory':getInstance()).

init(This, SourceLayerInterface) ->
        (erlang:get({This, '$class'})):setCollided(This, false),
        (fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):setOwnerLayerInterface(Target_N66101, SourceLayerInterface) end)(erlang:get({This, collisionHelper})).

isCollision(This, OwnerLayer, CollisionLayer) ->
        try
        case (fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):isCollidable(Target_N66180, CollisionLayer) end)(erlang:get({This, collisionHelper})) of
            true ->
            case (array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)) =/= array:get(0, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) of
                true ->
                throw({'$return', 'CollidableDestroyableDamageableBehavior':isCollision(This, OwnerLayer, CollisionLayer)});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collide(This, OwnerLayer, CollisionLayer) ->
        'CollidableDestroyableDamageableBehavior':collide(This, OwnerLayer, CollisionLayer),
        erlang:put({This, collided}, true).

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        try
        case (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):isCollidable(Target_N66573, CollidableInterfaceCompositeInterface) end)(erlang:get({This, collisionHelper})) of
            true ->
            LayerInterface = CollidableInterfaceCompositeInterface,
            case (array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)) =/= array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface))) of
                true ->
                case (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):isCollision(Target_N66738, OwnerLayer, LayerInterface) end)(erlang:get({This, layerCollisionUtil})) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):process(Target_N66894, OwnerLayer, CollidableInterfaceCompositeInterface) end)(erlang:get({This, damageUtil})),
        erlang:put({This, collided}, true).

getCollisionTypeWith(This, LayerInterface) ->
        erlang:get({'CollisionTypeFactory':getInstance(), 'COLLISION'}).

isCollided(This) ->
        erlang:get({This, collided}).

setCollided(This, Collided) when is_boolean(Collided) ->
        erlang:put({This, collided}, Collided);
setCollided(This, Argument1) ->
    'CollidableDestroyableDamageableBehavior':setCollided(This, Argument1).

