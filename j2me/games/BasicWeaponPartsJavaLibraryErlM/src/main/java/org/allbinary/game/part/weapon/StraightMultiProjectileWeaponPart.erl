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
% import org.allbinary.math.NoDecimalTrigTable

-module('StraightMultiProjectileWeaponPart').
-allbinary_package('org.allbinary.game.part.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicWeaponPart']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicWeaponPart', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, weaponLayerCircularStaticPool, undefined),
    allbinary_java:init_field(This, total, 0),
    erlang:put({This, noDecimalTrigTable}, 'NoDecimalTrigTable':getInstance()),
    ok.


createStraightMultiProjectileWeaponPart(AnimationInterface, WeaponLayerCircularStaticPool) ->
        'StraightMultiProjectileWeaponPart':new(AnimationInterface, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER')), WeaponLayerCircularStaticPool, 2, erlang:get(allbinary_java:static_key('WeaponProperties', 'NULL_WEAPON_PROPERTIES')), 'NoScoreable':getInstance(), erlang:get(allbinary_java:static_key('RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP'))).

new(AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, Total, WeaponProperties, ScoreableInterface, RelativeRelationship) when is_integer(Total) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, Total, WeaponProperties, ScoreableInterface, RelativeRelationship),
    This.

'$init'(This, AnimationInterface, SourceLayerInterface, WeaponLayerCircularStaticPool, Total, WeaponProperties, ScoreableInterface, RelativeRelationship) when is_integer(Total) ->
        'BasicWeaponPart':'$init'(This, AnimationInterface, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship),
        init_fields(This),
        erlang:put({This, total}, Total),
        erlang:put({This, weaponLayerCircularStaticPool}, WeaponLayerCircularStaticPool).

% throws Exception
processScore(This, AllbinaryLayerManager, Angle, OtherAngle, WeaponProperties, ScoreableInterface) when is_integer(Angle), is_integer(OtherAngle) ->
        SourceLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        ReducedWidth = (allbinary_java:divide(((erlang:get({SourceLayerInterface, '$class'})):getWidth(SourceLayerInterface) * 8), 10)),
        HalfWidth = ((ReducedWidth bsr 1)),
        X = (fun(Target_N66674) -> (erlang:get({Target_N66674, '$class'})):getX(Target_N66674) end)(erlang:get({This, relativeRelationship})),
        Y = (fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):getY(Target_N66727) end)(erlang:get({This, relativeRelationship})),
        erlang:put({local, ?MODULE, 'N66484', sine}, 0),
        erlang:put({local, ?MODULE, 'N66484', beamX}, 0),
        erlang:put({local, ?MODULE, 'N66484', cosine}, 0),
        erlang:put({local, ?MODULE, 'N66484', beamY}, 0),
        erlang:put({local, ?MODULE, 'N66484', weaponLayer}, undefined),
        Increment = (ReducedWidth div ((erlang:get({This, total}) - 1))),
        erlang:put({local, ?MODULE, 'N66484', next}, (-HalfWidth)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66484', sine}, trunc(((erlang:get({local, ?MODULE, 'N66484', next}) * (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):sin(Target_N67025, Angle) end)(erlang:get({This, noDecimalTrigTable})))))),
            erlang:put({local, ?MODULE, 'N66484', beamX}, trunc((allbinary_java:divide(erlang:get({local, ?MODULE, 'N66484', sine}), erlang:get({erlang:get({This, noDecimalTrigTable}), 'SCALE'}))))),
            erlang:put({local, ?MODULE, 'N66484', cosine}, trunc(((erlang:get({local, ?MODULE, 'N66484', next}) * (fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):cos(Target_N67166, Angle) end)(erlang:get({This, noDecimalTrigTable})))))),
            erlang:put({local, ?MODULE, 'N66484', beamY}, (-trunc((allbinary_java:divide(erlang:get({local, ?MODULE, 'N66484', cosine}), erlang:get({erlang:get({This, noDecimalTrigTable}), 'SCALE'})))))),
            erlang:put({local, ?MODULE, 'N66484', weaponLayer}, (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):getInstanceWeaponLayer(Target_N67294, SourceLayerInterface, (X + erlang:get({local, ?MODULE, 'N66484', beamX})), (Y + erlang:get({local, ?MODULE, 'N66484', beamY})), 0, Angle, OtherAngle, WeaponProperties, ScoreableInterface) end)(erlang:get({This, weaponLayerCircularStaticPool}))),
            (erlang:get({AllbinaryLayerManager, '$class'})):append(AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66484', weaponLayer})),
            erlang:put({local, ?MODULE, 'N66484', next}, (erlang:get({local, ?MODULE, 'N66484', next}) + Increment))
        end, lists:seq(0, erlang:get({This, total}) - 1));
processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'BasicWeaponPart':processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5).

