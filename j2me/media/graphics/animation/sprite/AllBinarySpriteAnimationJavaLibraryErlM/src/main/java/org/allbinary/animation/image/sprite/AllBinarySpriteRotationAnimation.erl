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
% package org.allbinary.animation.image.sprite
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.direction.Direction
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo

-module('AllBinarySpriteRotationAnimation').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HackRotationSpriteIndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HackRotationSpriteIndexedAnimation', Function, Arguments).

init_fields(This) ->
    ok.


new(Sprite, Image, AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, AnimationBehavior) ->
        'HackRotationSpriteIndexedAnimation':'$init'(This, Sprite, Image, 'AngleInfo':getInstance(trunc((allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (erlang:get({Sprite, '$class'})):getRawFrameCount(Sprite))))), AnimationBehavior),
        init_fields(This),
        (fun(Target_N65898) -> (erlang:get({Target_N65898, '$class'})):adjustAngle(Target_N65898, (fun(Target_N65918) -> (erlang:get({Target_N65918, '$class'})):getFrame(Target_N65918) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

nextRotation(This) ->
        (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):nextFrame(Target_N66048) end)(erlang:get({This, sprite})),
        (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):adjustAngle(Target_N66075, (fun(Target_N66095) -> (erlang:get({Target_N66095, '$class'})):getFrame(Target_N66095) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

previousRotation(This) ->
        (fun(Target_N66160) -> (erlang:get({Target_N66160, '$class'})):prevFrame(Target_N66160) end)(erlang:get({This, sprite})),
        (fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):adjustAngle(Target_N66187, (fun(Target_N66207) -> (erlang:get({Target_N66207, '$class'})):getFrame(Target_N66207) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

setFrameByDirection(This, Direction) ->
        Angle = (fun(Target_N66276) -> (erlang:get({Target_N66276, '$class'})):getFrameAngle(Target_N66276, Direction) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):setFrame(Target_N66493, Index) end)(erlang:get({This, sprite})),
        (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):adjustAngle(Target_N66527, (erlang:get({This, '$class'})):getFrame(This)) end)(erlang:get({This, angleInfo}));
setFrame(This, Argument1) ->
    'HackRotationSpriteIndexedAnimation':setFrame(This, Argument1).

adjustFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({Angle, '$class'})):getValue(Angle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        (erlang:get({This, '$class'})):setFrame(This, (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):getFrameForAngle(Target_N66718, Angle, trunc((fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):getAngleIncrement(Target_N66749) end)((fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):getAngleIncrementInfo(Target_N66756) end)(erlang:get({This, angleInfo}))))) end)(erlang:get({This, frameUtil})));
adjustFrame(This, Argument1) ->
    'HackRotationSpriteIndexedAnimation':adjustFrame(This, Argument1).

