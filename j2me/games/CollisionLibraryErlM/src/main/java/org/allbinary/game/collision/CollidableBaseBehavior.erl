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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('CollidableBaseBehavior').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CollidableInterface
-allbinary_implements(['CollidableInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, layerCollisionUtil}, 'LayerCollisionUtil':getInstance()),
    erlang:put({This, collidable}, true),
    ok.


new(Collidable) when is_boolean(Collidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Collidable),
    This.

'$init'(This, Collidable) when is_boolean(Collidable) ->
    init_fields(This),
        erlang:put({This, collidable}, Collidable).

update(This) ->
        ok.

getName(This) ->
        'Class':getName(erlang:get({This, '$class'})).

setCollidable(This, Collidable) when is_boolean(Collidable) ->
        erlang:put({This, collidable}, Collidable).

isCollidable(This, OwnerLayer) ->
        erlang:get({This, collidable}).

% throws Exception
collide(This, OwnerLayer, AllbinaryCollidableLayer) ->
        erlang:error({'Exception', (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):toString(Target_N66307) end)((fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):append(Target_N66314, 'Class':getName(erlang:get({This, '$class'}))) end)((fun(Target_N66321) -> (erlang:get({Target_N66321, '$class'})):append(Target_N66321, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})) end)((fun(Target_N66328) -> (erlang:get({Target_N66328, '$class'})):append(Target_N66328, erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})) end)('StringMaker':new()))))}).

isCollision(This, OwnerLayer, CollisionLayer) ->
        (fun(Target_N66530) -> (erlang:get({Target_N66530, '$class'})):isCollision(Target_N66530, OwnerLayer, CollisionLayer) end)(erlang:get({This, layerCollisionUtil})).

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):isCollision(Target_N66664, OwnerLayer, CollidableInterfaceCompositeInterface) end)(erlang:get({This, layerCollisionUtil})).

% throws Exception
collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

paint(This, OwnerLayer, Graphics) ->
        ok.

getCollisionTypeWith(This, LayerInterface) ->
        erlang:get({'CollisionTypeFactory':getInstance(), 'NONE'}).

