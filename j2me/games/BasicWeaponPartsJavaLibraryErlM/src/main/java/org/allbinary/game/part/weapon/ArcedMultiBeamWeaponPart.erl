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
% import org.allbinary.game.score.ScoreableInterface
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.math.AngleFactory

-module('ArcedMultiBeamWeaponPart').
-allbinary_package('org.allbinary.game.part.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicWeaponPart']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicWeaponPart', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, weaponLayerCircularStaticPool, undefined),
    allbinary_java:init_field(This, total, 0),
    erlang:put({This, 'TOTAL_ANGLE'}, trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}))),
    ok.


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
        Increment = ((((erlang:get({This, total}) - 1)) div erlang:get({This, 'TOTAL_ANGLE'}))),
        MinAngle = ((Angle - ((((Increment * erlang:get({This, total}))) bsr 1)))),
        erlang:put({local, ?MODULE, 'N66282', next}, 0),
        erlang:put({local, ?MODULE, 'N66282', weaponLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66282', weaponLayer}, (fun(Target_N66549) -> (erlang:get({Target_N66549, '$class'})):getInstanceWeaponLayer(Target_N66549, (erlang:get({This, '$class'})):getOwnerLayerInterface(This), (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):getX(Target_N66580) end)(erlang:get({This, relativeRelationship})), (fun(Target_N66599) -> (erlang:get({Target_N66599, '$class'})):getY(Target_N66599) end)(erlang:get({This, relativeRelationship})), 0, ((MinAngle + Increment)), OtherAngle, WeaponProperties, ScoreableInterface) end)(erlang:get({This, weaponLayerCircularStaticPool}))),
            (erlang:get({AllbinaryLayerManager, '$class'})):append(AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N66282', weaponLayer})),
            erlang:put({local, ?MODULE, 'N66282', next}, (erlang:get({local, ?MODULE, 'N66282', next}) + Increment))
        end, lists:seq(0, erlang:get({This, total}) - 1));
processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'BasicWeaponPart':processScore(This, Argument1, Argument2, Argument3, Argument4, Argument5).

