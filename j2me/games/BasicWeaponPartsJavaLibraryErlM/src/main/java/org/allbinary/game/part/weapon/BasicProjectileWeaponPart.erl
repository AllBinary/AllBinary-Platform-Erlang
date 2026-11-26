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
% package org.allbinary.game.part.weapon
% import org.allbinary.animation.Animation
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.layer.weapon.WeaponLayer
% import org.allbinary.game.layer.weapon.WeaponLayerCircularPool
% import org.allbinary.game.score.NoScoreable
% import org.allbinary.game.score.ScoreableInterface
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager

-module('BasicProjectileWeaponPart').
-allbinary_package('org.allbinary.game.part.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicWeaponPart']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicWeaponPart', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, weaponLayerCircularStaticPool, undefined),
    ok.


createBasicProjectileWeaponPart(AnimationInterface, WeaponLayerCircularStaticPool) ->
        'BasicProjectileWeaponPart':new(AnimationInterface, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER')), WeaponLayerCircularStaticPool, erlang:get(allbinary_java:static_key('WeaponProperties', 'NULL_WEAPON_PROPERTIES')), 'NoScoreable':getInstance(), erlang:get(allbinary_java:static_key('RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP'))).

new(AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, WeaponProperties, ScoreableInterface, RelativeRelationship) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, WeaponProperties, ScoreableInterface, RelativeRelationship),
    This.

'$init'(This, AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, WeaponProperties, ScoreableInterface, RelativeRelationship) ->
        'BasicWeaponPart':'$init'(This, AnimationInterface, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship),
        init_fields(This),
        erlang:put({This, weaponLayerCircularStaticPool}, WeaponLayerCircularStaticPool).

% throws Exception
processScore(This, AllbinaryLayerManager, Angle, OtherAngle, WeaponProperties, ScoreableInterface) when is_integer(Angle), is_integer(OtherAngle) ->
        WeaponLayer = (fun(Target_N66349) -> (erlang:get({Target_N66349, '$class'})):getInstanceWeaponLayer(Target_N66349, (erlang:get({This, '$class'})):getOwnerLayerInterface(This), (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):getX(Target_N66380) end)(erlang:get({This, relativeRelationship})), (fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):getY(Target_N66399) end)(erlang:get({This, relativeRelationship})), (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):getZ(Target_N66418) end)(erlang:get({This, relativeRelationship})), Angle, OtherAngle, WeaponProperties, ScoreableInterface) end)(erlang:get({This, weaponLayerCircularStaticPool})),
        (erlang:get({AllbinaryLayerManager, '$class'})):append(AllbinaryLayerManager, WeaponLayer);
processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'BasicWeaponPart':processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5).

