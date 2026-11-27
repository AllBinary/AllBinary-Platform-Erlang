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
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.collision.CollidableBaseBehavior
% import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.configuration.GameConfigurationUtil
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.score.NoScoreable
% import org.allbinary.game.score.ScoreableInterface
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.physics.movement.Movement
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase

-module('WeaponLayer').
-allbinary_package('org.allbinary.game.layer.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TickableInterface
-allbinary_super(['MultiPlayerGameLayer']).
-allbinary_implements(['TickableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MultiPlayerGameLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, animationInterface}, (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):getInstance(Target_N66235, 0) end)('NullAnimationFactory':getFactoryInstance())),
    allbinary_java:init_field(This, initAnimationInterface, undefined),
    allbinary_java:init_field(This, destroyedAnimationInterface, undefined),
    erlang:put({This, sourceLayerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    allbinary_java:init_field(This, totalDamage, 0),
    allbinary_java:init_field(This, initDamage, 0),
    erlang:put({This, destroyed}, true),
    erlang:put({This, scoreableInterface}, 'NoScoreable':getInstance()),
    allbinary_java:init_field(This, movement, undefined),
    erlang:put({This, weaponProperties}, erlang:get(allbinary_java:static_key('WeaponProperties', 'NULL_WEAPON_PROPERTIES'))),
    allbinary_java:init_field(This, multiPlayerType, 0),
    erlang:put({This, collidableWeaponBehavior}, 'CollidableWeaponBehavior':getNullInstance()),
    ok.


new(Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(MultiPlayerType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition),
    This.

'$init'(This, Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(MultiPlayerType) ->
        'MultiPlayerGameLayer':'$init'(This, RemoteInfo, erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'}), Name, Rectangle, ViewPosition),
        init_fields(This),
        erlang:put({This, initAnimationInterface}, AnimationInterface),
        (erlang:get({This, '$class'})):setAnimationInterface(This, AnimationInterface),
        erlang:put({This, destroyedAnimationInterface}, DestroyedAnimationInterface),
        erlang:put({This, movement}, Movement),
        erlang:put({This, multiPlayerType}, MultiPlayerType).

setCollidableInferface(This, CollidableInferface) ->
        'MultiPlayerGameLayer':setCollidableInferface(This, CollidableInferface),
        erlang:put({This, collidableWeaponBehavior}, (erlang:get({This, '$class'})):getCollidableInferface(This)).

% throws Exception
initXYZ(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, x}, X),
        erlang:put({This, y}, Y),
        erlang:put({This, z}, Z);
initXYZ(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':initXYZ(This, Argument1, Argument2, Argument3).

% throws Exception
init(This, SourceLayerInterface, Angle, OtherAngle, WeaponProperties, Scoreable) when is_integer(Angle), is_integer(OtherAngle) ->
        (erlang:get({This, '$class'})):setWeaponPropertiesP(This, WeaponProperties),
        (erlang:get({This, '$class'})):setReadyForExplosion(This, false),
        (erlang:get({This, '$class'})):setAnimationInterface(This, (erlang:get({This, '$class'})):getInitAnimationInterfaceP(This)),
        (erlang:get({This, '$class'})):setOwnerLayerInterface(This, SourceLayerInterface),
        (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):init(Target_N67511, SourceLayerInterface) end)(erlang:get({This, collidableWeaponBehavior})),
        (erlang:get({This, '$class'})):setGroupInterfaces(This),
        case (Scoreable =/= undefined) of
            true ->
            erlang:put({This, scoreableInterface}, Scoreable);
            false -> ok
        end,
        erlang:put({This, totalDamage}, 0),
        erlang:put({This, initDamage}, (erlang:get({WeaponProperties, '$class'})):getDamage(WeaponProperties)),
        (erlang:get({This, '$class'})):setDestroyed(This, false),
        (fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):init(Target_N67705, (erlang:get({WeaponProperties, '$class'})):getSpeed(WeaponProperties), Angle, OtherAngle) end)(erlang:get({This, movement}));
init(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'MultiPlayerGameLayer':init(This, Argument1, Argument2, Argument3, Argument4, Argument5).

setGroupInterfaces(This) ->
        BasicGroupFactory = 'BasicGroupFactory':getInstance(),
        case (array:get(0, (fun(Target_N67940) -> (erlang:get({Target_N67940, '$class'})):getGroupInterface(Target_N67940) end)(erlang:get({This, sourceLayerInterface}))) =:= erlang:get({BasicGroupFactory, 'ENEMY'})) of
            true ->
            (erlang:get({This, '$class'})):setGroupInterface(This, erlang:get({BasicGroupFactory, 'ENEMY_ARRAY'}));
            false ->
            (erlang:get({This, '$class'})):setGroupInterface(This, (fun(Target_N67997) -> (erlang:get({Target_N67997, '$class'})):getGroupInterface(Target_N67997) end)(erlang:get({This, sourceLayerInterface})))
        end.

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        case ((erlang:get({This, '$class'})):isExhausted(This) andalso (not (erlang:get({This, '$class'})):isDestroyed(This))) of
            true ->
            case (erlang:get({This, '$class'})):isReadyForExplosion(This) of
                true ->
                IndexedAnimationInterface = (erlang:get({This, '$class'})):getAnimationInterface(This),
                CurrentFrame = (erlang:get({IndexedAnimationInterface, '$class'})):getFrame(IndexedAnimationInterface),
                case (CurrentFrame < ((erlang:get({IndexedAnimationInterface, '$class'})):getAnimationSize(IndexedAnimationInterface) - 1)) of
                    true ->
                    (erlang:get({IndexedAnimationInterface, '$class'})):nextFrame(IndexedAnimationInterface);
                    false ->
                    (erlang:get({This, '$class'})):setDestroyed(This, true)
                end;
                false ->
                CollidableWeaponBehavior = (erlang:get({This, '$class'})):getCollidableInferface(This),
                case (erlang:get({CollidableWeaponBehavior, '$class'})):isCollided(CollidableWeaponBehavior) of
                    true ->
                    (erlang:get({This, '$class'})):setAnimationInterface(This, erlang:get({This, destroyedAnimationInterface})),
                    (fun(Target_N68301) -> (erlang:get({Target_N68301, '$class'})):stop(Target_N68301) end)((erlang:get({This, '$class'})):getMovement(This)),
                    (erlang:get({This, '$class'})):setReadyForExplosion(This, true);
                    false ->
                    (erlang:get({This, '$class'})):setDestroyed(This, true)
                end
            end;
            false -> ok
        end,
        (fun(Target_N68569) -> (erlang:get({Target_N68569, '$class'})):process(Target_N68569, This) end)(erlang:get({This, movement})),
        erlang:put({This, totalDamage}, (erlang:get({This, totalDamage}) + (fun(Target_N68613) -> (erlang:get({Target_N68613, '$class'})):getDissipation(Target_N68613) end)(erlang:get({This, weaponProperties})))).

isDestroyed(This) ->
        erlang:get({This, destroyed}).

damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        erlang:put({This, totalDamage}, (erlang:get({This, totalDamage}) + (Damage * Damage)));
damage(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':damage(This, Argument1, Argument2).

givePoints(This, Total) when is_integer(Total) ->
        (fun(Target_N68870) -> (erlang:get({Target_N68870, '$class'})):addPoints(Target_N68870, ((fun(Target_N68894) -> (erlang:get({Target_N68894, '$class'})):getCompetitionValue(Target_N68894) end)('GameConfigurationUtil':getInstance()) * Total)) end)(erlang:get({This, scoreableInterface}));
givePoints(This, Argument1) ->
    'MultiPlayerGameLayer':givePoints(This, Argument1).

isExhausted(This) ->
        try
        case ((erlang:get({This, totalDamage}) > (erlang:get({This, '$class'})):getInitDamage(This)) orelse (erlang:get({This, totalDamage}) < 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDamage(This, DamageType) when is_integer(DamageType) ->
        try
        case (not (erlang:get({This, '$class'})):isExhausted(This)) of
            true ->
            Total = ((erlang:get({This, '$class'})):getInitDamage(This) - erlang:get({This, totalDamage})),
            (erlang:get({This, '$class'})):givePoints(This, Total),
            throw({'$return', Total});
            false -> ok
        end,
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getDamage(This, Argument1) ->
    'MultiPlayerGameLayer':getDamage(This, Argument1).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        erlang:put({This, destroyed}, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            erlang:put({This, scoreableInterface}, 'NoScoreable':getInstance()),
            (fun(Target_N69357) -> (erlang:get({Target_N69357, '$class'})):add(Target_N69357, This) end)('DestroyedLayerProcessor':getInstance());
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'MultiPlayerGameLayer':setDestroyed(This, Argument1).

getInitDamage(This) ->
        erlang:get({This, initDamage}).

setAnimationInterface(This, AnimationInterface) ->
        erlang:put({This, animationInterface}, AnimationInterface).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

getInitAnimationInterfaceP(This) ->
        erlang:get({This, initAnimationInterface}).

setInitAnimationInterfaceP(This, InitAnimationInterface) ->
        erlang:put({This, initAnimationInterface}, InitAnimationInterface).

getDestroyedAnimationInterface(This) ->
        erlang:get({This, destroyedAnimationInterface}).

getOwnerLayerInterface(This) ->
        erlang:get({This, sourceLayerInterface}).

setOwnerLayerInterface(This, SourceLayerInterface) ->
        erlang:put({This, sourceLayerInterface}, SourceLayerInterface).

paint(This, Graphics) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        (fun(Target_N69936) -> (erlang:get({Target_N69936, '$class'})):paintXY(Target_N69936, Graphics, ((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) - (erlang:get({This, '$class'})):getHalfWidth(This)), ((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) - (erlang:get({This, '$class'})):getHalfHeight(This))) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        (fun(Target_N70139) -> (erlang:get({Target_N70139, '$class'})):paintThreedXYZ(Target_N70139, Graphics, ((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) - (erlang:get({This, '$class'})):getHalfWidth(This)), ((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) - (erlang:get({This, '$class'})):getHalfHeight(This)), ((erlang:get({ViewPosition, '$class'})):getZ(ViewPosition) - (erlang:get({This, '$class'})):getHalfDepth(This))) end)(erlang:get({This, animationInterface})).

getMovement(This) ->
        erlang:get({This, movement}).

setMovement(This, Movement) ->
        erlang:put({This, movement}, Movement).

getType(This) ->
        'WeaponLayer':getStaticType().

getStaticType() ->
        0.

getMultiPlayerType(This) ->
        erlang:get({This, multiPlayerType}).

setWeaponPropertiesP(This, WeaponProperties) ->
        erlang:put({This, weaponProperties}, WeaponProperties).

getWeaponPropertiesP(This) ->
        erlang:get({This, weaponProperties}).

implmentsTickableInterface(This) ->
        true.

% throws Exception
set(This, Gl) ->
        (fun(Target_N70761) -> (erlang:get({Target_N70761, '$class'})):set(Target_N70761, Gl) end)(erlang:get({This, initAnimationInterface})).

