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
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.util.CircularIndexUtil

-module('HackRotationSpriteIndexedAnimation').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, sprite, undefined),
    allbinary_java:init_field(This, image, undefined),
    ok.


new(Sprite, Image, AngleInfo, AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, AngleInfo, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, AngleInfo, AnimationBehavior) ->
        'RotationAnimation':'$init'(This, AngleInfo, 'CircularIndexUtil':createInstance(allbinary_java:divide(360, (fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):getAngleIncrement(Target_N65926) end)((erlang:get({AngleInfo, '$class'})):getAngleIncrementInfo(AngleInfo)))), AnimationBehavior),
        init_fields(This),
        erlang:put({This, sprite}, Sprite),
        erlang:put({This, image}, Image).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

paintFrame(This, G, Frame, X, Y) when is_integer(Frame), is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):setFrame(This, Frame),
        (erlang:get({This, '$class'})):paintXY(This, G, X, Y);
paintFrame(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintFrame(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66391) -> (erlang:get({Target_N66391, '$class'})):setPosition(Target_N66391, X, Y) end)(erlang:get({This, sprite})),
        (erlang:get({This, '$class'})):paint(This, G);
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paint(This, G) ->
        (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):paint(Target_N66562, G) end)(erlang:get({This, sprite})).

nextRotation(This) ->
        (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):nextFrame(Target_N66648) end)(erlang:get({This, sprite})).

previousRotation(This) ->
        (fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):prevFrame(Target_N66707) end)(erlang:get({This, sprite})).

getSize(This) ->
        (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):getRawFrameCount(Target_N66766) end)(erlang:get({This, sprite})).

setFrame(This, Frame) when is_integer(Frame) ->
        (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):setFrame(Target_N66830, Frame) end)(erlang:get({This, sprite}));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66923) -> (erlang:get({Target_N66923, '$class'})):getFrame(Target_N66923) end)(erlang:get({This, sprite})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

