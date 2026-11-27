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
% package org.allbinary.game.layer.special
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory
% import org.allbinary.game.combat.damage.DamageableInterface
% import org.allbinary.game.combat.destroy.DestroyableInterface
% import org.allbinary.game.combat.destroy.event.DestroyedEvent
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.game.layer.pickup.PickupBehavior
% import org.allbinary.game.layer.pickup.PickupCompositeInterface
% import org.allbinary.game.part.PartInterface
% import org.allbinary.game.part.PartInterfaceUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.view.ViewPositionBase

-module('CollidableDestroyableDamageableLayer').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DestroyableInterface
% implements DamageableInterface
% implements PickupCompositeInterface
% implements SpecialGameInputInterface
-allbinary_super(['CollidableCompositeLayer']).
-allbinary_implements(['DestroyableInterface', 'DamageableInterface', 'PickupCompositeInterface', 'SpecialGameInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableCompositeLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'READYFOREXPLOSION'}, "ReadyForExplosion: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, groupInterface, undefined),
    allbinary_java:init_field(This, readyForExplosion, false),
    allbinary_java:init_field(This, initWidth, 0),
    allbinary_java:init_field(This, initHeight, 0),
    allbinary_java:init_field(This, initX, 0),
    allbinary_java:init_field(This, initY, 0),
    allbinary_java:init_field(This, initZ, 0),
    erlang:put({This, partInterfaceArrayP}, 'PartInterfaceUtil':getZeroArray()),
    allbinary_java:init_field(This, pickupBehavior, undefined),
    erlang:put({This, allBinaryGameLayerManagerP}, 'AllBinaryGameLayerManager':getNullInstance()),
    erlang:put({This, isDraggable}, false),
    erlang:put({This, isDragged}, false),
    erlang:put({This, isDropped}, false),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('CollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('CollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER'), 'CollidableDestroyableDamageableLayer':new(erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), erlang:get(allbinary_java:static_key('ViewPositionBase', 'NULL_VIEW_POSITION'))));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('CollidableDestroyableDamageableLayer', 'NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER')).

new(GroupInterface, Name, LayerInfo, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface, Name, LayerInfo, ViewPosition),
    This.

'$init'(This, GroupInterface, Name, LayerInfo, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        'CollidableCompositeLayer':'$init'(This, Name, LayerInfo, ViewPosition, 'CollidableNeverCollideBehaviorFactory':getInstance()),
        init_fields(This),
        erlang:put({This, initWidth}, (erlang:get({LayerInfo, '$class'})):getWidth(LayerInfo)),
        erlang:put({This, initHeight}, (erlang:get({LayerInfo, '$class'})):getHeight(LayerInfo)),
        erlang:put({This, groupInterface}, GroupInterface),
        erlang:put({This, pickupBehavior}, 'PickupBehavior':getNullInstance()).

% throws Exception
initPosition(This) ->
        (erlang:get({This, '$class'})):setPosition(This, erlang:get({This, initX}), erlang:get({This, initY}), erlang:get({This, initZ})).

% throws Exception
initPositionXYZ(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, initX}, X),
        erlang:put({This, initY}, Y),
        erlang:put({This, initZ}, Z);
initPositionXYZ(This, Argument1, Argument2, Argument3) ->
    'CollidableCompositeLayer':initPositionXYZ(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        'CollidableCompositeLayer':paint(This, Graphics).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})});
damage(This, Argument1, Argument2) ->
    'CollidableCompositeLayer':damage(This, Argument1, Argument2).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})});
getDamage(This, Argument1) ->
    'CollidableCompositeLayer':getDamage(This, Argument1).

% throws Exception
isDestroyed(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

getGroupInterface(This) ->
        erlang:get({This, groupInterface}).

setGroupInterface(This, TeamInterface) when (is_tuple(TeamInterface) orelse TeamInterface =:= undefined) ->
        erlang:put({This, groupInterface}, TeamInterface);
setGroupInterface(This, Argument1) ->
    'CollidableCompositeLayer':setGroupInterface(This, Argument1).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        erlang:put({This, allBinaryGameLayerManagerP}, AllBinaryGameLayerManager),
        case (erlang:get({This, allBinaryGameLayerManagerP}) =:= undefined) of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end.

isReadyForExplosion(This) ->
        erlang:get({This, readyForExplosion}).

setReadyForExplosion(This, IsReadyForExplosion) when is_boolean(IsReadyForExplosion) ->
        erlang:put({This, readyForExplosion}, IsReadyForExplosion);
setReadyForExplosion(This, Argument1) ->
    'CollidableCompositeLayer':setReadyForExplosion(This, Argument1).

getInitWidth(This) ->
        erlang:get({This, initWidth}).

getInitHeight(This) ->
        erlang:get({This, initHeight}).

getInitX(This) ->
        erlang:get({This, initX}).

getInitY(This) ->
        erlang:get({This, initY}).

% throws Exception
up(This) ->
        ok.

% throws Exception
down(This) ->
        ok.

% throws Exception
right(This) ->
        ok.

% throws Exception
left(This) ->
        ok.

% throws Exception
strafeLeft(This) ->
        ok.

% throws Exception
strafeRight(This) ->
        ok.

% throws Exception
fire(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
special1(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
special2(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
special3(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
special4(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
special5(This, LayerManager, GameKeyEvent) ->
        ok.

% throws Exception
upAnalog(This, YAnalogValue) when is_integer(YAnalogValue) ->
        ok;
upAnalog(This, Argument1) ->
    'CollidableCompositeLayer':upAnalog(This, Argument1).

% throws Exception
downAnalog(This, YAnalogValue) when is_integer(YAnalogValue) ->
        ok;
downAnalog(This, Argument1) ->
    'CollidableCompositeLayer':downAnalog(This, Argument1).

% throws Exception
rightAnalog(This, XAnalogValue) when is_integer(XAnalogValue) ->
        ok;
rightAnalog(This, Argument1) ->
    'CollidableCompositeLayer':rightAnalog(This, Argument1).

% throws Exception
leftAnalog(This, XAnalogValue) when is_integer(XAnalogValue) ->
        ok;
leftAnalog(This, Argument1) ->
    'CollidableCompositeLayer':leftAnalog(This, Argument1).

% throws Exception
rightTrigger(This, LayerManager, GameKeyEvent, XAnalogValue) when is_integer(XAnalogValue) ->
        ok;
rightTrigger(This, Argument1, Argument2, Argument3) ->
    'CollidableCompositeLayer':rightTrigger(This, Argument1, Argument2, Argument3).

% throws Exception
leftTrigger(This, LayerManager, GameKeyEvent, XAnalogValue) when is_integer(XAnalogValue) ->
        ok;
leftTrigger(This, Argument1, Argument2, Argument3) ->
    'CollidableCompositeLayer':leftTrigger(This, Argument1, Argument2, Argument3).

onDestroyed(This, DestroyedEvent) ->
        ok.

getPickupBehavior(This) ->
        erlang:get({This, pickupBehavior}).

setPickupBehavior(This, PickupBehavior) ->
        erlang:put({This, pickupBehavior}, PickupBehavior).

% throws Exception
addPart(This, PickedUpLayerInterfaceFactoryInterface) ->
        ok.

setPartInterfaceArray(This, PartInterfaceArray) when (is_tuple(PartInterfaceArray) orelse PartInterfaceArray =:= undefined) ->
        erlang:put({This, partInterfaceArrayP}, PartInterfaceArray);
setPartInterfaceArray(This, Argument1) ->
    'CollidableCompositeLayer':setPartInterfaceArray(This, Argument1).

getPartInterfaceArray(This) ->
        erlang:get({This, partInterfaceArrayP}).

toStringAppend(This, StringBuffer) ->
        CommonSeps = 'CommonSeps':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        'CollidableCompositeLayer':toStringAppend(This, StringBuffer),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        GroupInterfaceArray = (erlang:get({This, '$class'})):getGroupInterface(This),
        Size = array:size(GroupInterfaceArray),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70642) -> (erlang:get({Target_N70642, '$class'})):toString(Target_N70642) end)(array:get(Index, GroupInterfaceArray))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA'}))
        end, lists:seq(0, Size - 1)),
        PickupBehavior = (erlang:get({This, '$class'})):getPickupBehavior(This),
        case (PickupBehavior =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({PickupBehavior, '$class'})):toString(PickupBehavior));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('CollidableDestroyableDamageableLayer', 'READYFOREXPLOSION'))),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, erlang:get({This, readyForExplosion})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonStrings}), 'INIT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, initX})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, initX})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Z_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, initZ})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({This, '$class'})):toStringAppend(This, StringBuffer),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

