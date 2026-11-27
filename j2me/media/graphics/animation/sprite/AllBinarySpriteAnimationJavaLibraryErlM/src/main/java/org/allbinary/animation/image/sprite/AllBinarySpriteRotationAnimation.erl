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
% import javax.microedition.lcdui.MidpImage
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
        (fun(Target_N65899) -> (erlang:get({Target_N65899, '$class'})):adjustAngle(Target_N65899, (fun(Target_N65919) -> (erlang:get({Target_N65919, '$class'})):getFrame(Target_N65919) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

nextRotation(This) ->
        (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):nextFrame(Target_N66050) end)(erlang:get({This, sprite})),
        (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):adjustAngle(Target_N66077, (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):getFrame(Target_N66097) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

previousRotation(This) ->
        (fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):prevFrame(Target_N66162) end)(erlang:get({This, sprite})),
        (fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):adjustAngle(Target_N66189, (fun(Target_N66209) -> (erlang:get({Target_N66209, '$class'})):getFrame(Target_N66209) end)(erlang:get({This, sprite}))) end)(erlang:get({This, angleInfo})).

setFrameByDirection(This, Direction) ->
        Angle = (fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):getFrameAngle(Target_N66278, Direction) end)(erlang:get({This, directionUtil})),
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrameToAngle(This, Angle).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):setFrame(Target_N66495, Index) end)(erlang:get({This, sprite})),
        (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):adjustAngle(Target_N66529, (erlang:get({This, '$class'})):getFrame(This)) end)(erlang:get({This, angleInfo}));
setFrame(This, Argument1) ->
    'HackRotationSpriteIndexedAnimation':setFrame(This, Argument1).

adjustFrameToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({Angle, '$class'})):getValue(Angle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        (erlang:get({This, '$class'})):setFrame(This, (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):getFrameForAngle(Target_N66720, Angle, trunc((fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):getAngleIncrement(Target_N66751) end)((fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):getAngleIncrementInfo(Target_N66758) end)(erlang:get({This, angleInfo}))))) end)(erlang:get({This, frameUtil})));
adjustFrame(This, Argument1) ->
    'HackRotationSpriteIndexedAnimation':adjustFrame(This, Argument1).

