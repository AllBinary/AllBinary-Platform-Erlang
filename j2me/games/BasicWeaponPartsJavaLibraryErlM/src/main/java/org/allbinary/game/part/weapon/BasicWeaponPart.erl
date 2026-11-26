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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.part.PartInterface
% import org.allbinary.game.score.NoScoreable
% import org.allbinary.game.score.ScoreableInterface
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.view.ViewPositionBase

-module('BasicWeaponPart').
-allbinary_package('org.allbinary.game.part.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PartInterface
% implements SalvoInterface
-allbinary_implements(['PartInterface', 'SalvoInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_BASIC_WEAPON_PART'}, 'BasicWeaponPart':createBasicWeaponPart((fun(Target_N66124) -> (erlang:get({Target_N66124, '$class'})):getInstance(Target_N66124, 0) end)('NullAnimationFactory':getFactoryInstance()))),
    ok.

init_fields(This) ->
    erlang:put({This, animationInterface}, (fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):getInstance(Target_N66187, 0) end)('NullAnimationFactory':getFactoryInstance())),
    erlang:put({This, ownerLayerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    erlang:put({This, weaponProperties}, erlang:get(allbinary_java:static_key('WeaponProperties', 'NULL_WEAPON_PROPERTIES'))),
    erlang:put({This, scoreableInterface}, 'NoScoreable':getInstance()),
    erlang:put({This, relativeRelationship}, erlang:get(allbinary_java:static_key('RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP'))),
    ok.


createBasicWeaponPart(AnimationInterface) ->
        'BasicWeaponPart':new(AnimationInterface, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER')), erlang:get(allbinary_java:static_key('WeaponProperties', 'NULL_WEAPON_PROPERTIES')), 'NoScoreable':getInstance(), erlang:get(allbinary_java:static_key('RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP'))).

new(AnimationInterface, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship),
    This.

'$init'(This, AnimationInterface, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship),
        (erlang:get({This, '$class'})):setAnimationInterface(This, AnimationInterface).

init(This, SourceLayerInterface, WeaponProperties, ScoreableInterface, RelativeRelationship) ->
        (erlang:get({This, '$class'})):setOwnerLayerInterface(This, SourceLayerInterface),
        (erlang:get({This, '$class'})):setWeaponProperties(This, WeaponProperties),
        erlang:put({This, scoreableInterface}, ScoreableInterface),
        erlang:put({This, relativeRelationship}, RelativeRelationship).

% throws Exception
process(This, AllbinaryLayerManager, Angle, OtherAngle) when is_integer(Angle), is_integer(OtherAngle) ->
        (erlang:get({This, '$class'})):processScore(This, AllbinaryLayerManager, Angle, OtherAngle, (erlang:get({This, '$class'})):getWeaponProperties(This), erlang:get({This, scoreableInterface})).

% throws Exception
processScore(This, AllbinaryLayerManager, Angle, OtherAngle, WeaponProperties, ScoreableInterface) when is_integer(Angle), is_integer(OtherAngle) ->
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).

getOwnerLayerInterface(This) ->
        erlang:get({This, ownerLayerInterface}).

setOwnerLayerInterface(This, OwnerLayerInterface) ->
        erlang:put({This, ownerLayerInterface}, OwnerLayerInterface).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

setAnimationInterface(This, AnimationInterface) ->
        erlang:put({This, animationInterface}, AnimationInterface).

paint(This, Graphics) ->
        ViewPosition = (fun(Target_N67544) -> (erlang:get({Target_N67544, '$class'})):getViewPosition(Target_N67544) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        (fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):paintXY(Target_N67674, Graphics, ViewX, ViewY) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        ok.

getWeaponProperties(This) ->
        erlang:get({This, weaponProperties}).

setWeaponProperties(This, WeaponProperties) ->
        erlang:put({This, weaponProperties}, WeaponProperties).

