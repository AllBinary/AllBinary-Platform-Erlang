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
% package org.allbinary.animation.compound
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.direction.Direction
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.util.CircularIndexUtil

-module('CompoundRotationAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CompoundAnimationInterface
-allbinary_super(['RotationAnimation']).
-allbinary_implements(['CompoundAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationInterfaceArray, undefined),
    ok.


new(AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterfaceArray, AnimationBehavior),
    This.

'$init'(This, AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        'RotationAnimation':'$init'(This, 'AngleInfo':getInstance(erlang:get({'AngleFactory':getInstance(), 'QUARTER_TOTAL_ANGLE'})), 'CircularIndexUtil':createInstance(4), AnimationBehavior),
        init_fields(This),
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, animationInterfaceArray})))).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):setFrame(Target_N66186, Index) end)(array:get((fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):getIndex(Target_N66196) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):getFrame(Target_N66302) end)(array:get((fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):getIndex(Target_N66312) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

% throws Exception
getAnimationSize(This) ->
        (fun(Target_N66385) -> (erlang:get({Target_N66385, '$class'})):getAnimationSize(Target_N66385) end)(array:get((fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):getIndex(Target_N66395) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

getSize(This) ->
        (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):getSize(Target_N66479) end)(array:get((fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):getIndex(Target_N66489) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

previousFrame(This) ->
        (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):previousFrame(Target_N66562) end)(array:get((fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):getIndex(Target_N66572) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

% throws Exception
nextFrame(This) ->
        (fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):nextFrame(Target_N66644) end)(array:get((fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):getIndex(Target_N66654) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

previousRotation(This) ->
        (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):previousRotation(Target_N66737) end)(array:get((fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):getIndex(Target_N66747) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

nextRotation(This) ->
        (fun(Target_N66819) -> (erlang:get({Target_N66819, '$class'})):nextRotation(Target_N66819) end)(array:get((fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):getIndex(Target_N66829) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):paintXY(Target_N67016, Graphics, X, Y) end)(array:get((fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):getIndex(Target_N67026) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):paintThreedXYZ(Target_N67192, Graphics, X, Y, Z) end)(array:get((fun(Target_N67202) -> (erlang:get({Target_N67202, '$class'})):getIndex(Target_N67202) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getCurrentAnimation(This) ->
        array:get((fun(Target_N67399) -> (erlang:get({Target_N67399, '$class'})):getIndex(Target_N67399) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})).

nextAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67509) -> (erlang:get({Target_N67509, '$class'})):next(Target_N67509) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

previousAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):previous(Target_N67628) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

setAnimation(This, Index) when is_integer(Index) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67747) -> (erlang:get({Target_N67747, '$class'})):setIndex(Target_N67747, Index) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame);
setAnimation(This, Argument1) ->
    'RotationAnimation':setAnimation(This, Argument1).

setFrameByDirection(This, Direction) ->
        (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):setFrameByDirection(Target_N67866, Direction) end)(array:get((fun(Target_N67876) -> (erlang:get({Target_N67876, '$class'})):getIndex(Target_N67876) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

setFrameToAngle(This, Angle) ->
        (fun(Target_N67986) -> (erlang:get({Target_N67986, '$class'})):setFrameToAngle(Target_N67986, Angle) end)(array:get((fun(Target_N67996) -> (erlang:get({Target_N67996, '$class'})):getIndex(Target_N67996) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

adjustFrameToAngle(This, NewAngle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({NewAngle, '$class'})):getValue(NewAngle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        (fun(Target_N68203) -> (erlang:get({Target_N68203, '$class'})):adjustFrame(Target_N68203, Angle) end)(array:get((fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):getIndex(Target_N68213) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
adjustFrame(This, Argument1) ->
    'RotationAnimation':adjustFrame(This, Argument1).

getAngleInfoP(This) ->
        (fun(Target_N68319) -> (erlang:get({Target_N68319, '$class'})):getAngleInfoP(Target_N68319) end)(array:get((fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):getIndex(Target_N68329) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

getAnimationInterfaceArray(This) ->
        erlang:get({This, animationInterfaceArray}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'RotationAnimation':setAnimationInterfaceArray(This, Argument1).

% throws Exception
set(This, Gl) ->
        erlang:put({local, ?MODULE, 'N68538', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68538', index}, erlang:get({local, ?MODULE, 'N68538', index}) - 1), erlang:get({local, ?MODULE, 'N68538', index}) end >= 0) of true ->
            (fun(Target_N68557) -> (erlang:get({Target_N68557, '$class'})):set(Target_N68557, Gl) end)(array:get(erlang:get({local, ?MODULE, 'N68538', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

