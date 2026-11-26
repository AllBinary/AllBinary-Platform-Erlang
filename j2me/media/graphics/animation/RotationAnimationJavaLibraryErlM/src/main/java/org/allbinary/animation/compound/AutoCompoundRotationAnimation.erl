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

-module('AutoCompoundRotationAnimation').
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
        (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):previous(Target_N66562) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66585) -> (erlang:get({Target_N66585, '$class'})):previousFrame(Target_N66585) end)(array:get((fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):getIndex(Target_N66595) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

% throws Exception
nextFrame(This) ->
        (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):next(Target_N66667) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):nextFrame(Target_N66690) end)(array:get((fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):getIndex(Target_N66700) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

previousRotation(This) ->
        (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):previousRotation(Target_N66783) end)(array:get((fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):getIndex(Target_N66793) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

nextRotation(This) ->
        (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):nextRotation(Target_N66865) end)(array:get((fun(Target_N66875) -> (erlang:get({Target_N66875, '$class'})):getIndex(Target_N66875) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67062) -> (erlang:get({Target_N67062, '$class'})):paintXY(Target_N67062, Graphics, X, Y) end)(array:get((fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):getIndex(Target_N67072) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67238) -> (erlang:get({Target_N67238, '$class'})):paintThreedXYZ(Target_N67238, Graphics, X, Y, Z) end)(array:get((fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):getIndex(Target_N67248) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'RotationAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getCurrentAnimation(This) ->
        array:get((fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):getIndex(Target_N67445) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})).

nextAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67555) -> (erlang:get({Target_N67555, '$class'})):next(Target_N67555) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

previousAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):previous(Target_N67674) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

setAnimation(This, Index) when is_integer(Index) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):setIndex(Target_N67800, Index) end)(erlang:get({This, circularIndexUtil})),
        (erlang:get({This, '$class'})):setFrame(This, Frame);
setAnimation(This, Argument1) ->
    'RotationAnimation':setAnimation(This, Argument1).

setFrameByDirection(This, Direction) ->
        (fun(Target_N67919) -> (erlang:get({Target_N67919, '$class'})):setFrameByDirection(Target_N67919, Direction) end)(array:get((fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):getIndex(Target_N67929) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

setFrameToAngle(This, Angle) ->
        (fun(Target_N68039) -> (erlang:get({Target_N68039, '$class'})):setFrameToAngle(Target_N68039, Angle) end)(array:get((fun(Target_N68049) -> (erlang:get({Target_N68049, '$class'})):getIndex(Target_N68049) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

adjustFrameToAngle(This, NewAngle) ->
        (erlang:get({This, '$class'})):adjustFrame(This, (erlang:get({NewAngle, '$class'})):getValue(NewAngle)).

adjustFrame(This, Angle) when is_integer(Angle) ->
        (fun(Target_N68256) -> (erlang:get({Target_N68256, '$class'})):adjustFrame(Target_N68256, Angle) end)(array:get((fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):getIndex(Target_N68266) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray})));
adjustFrame(This, Argument1) ->
    'RotationAnimation':adjustFrame(This, Argument1).

getAngleInfoP(This) ->
        (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):getAngleInfoP(Target_N68372) end)(array:get((fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):getIndex(Target_N68382) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, animationInterfaceArray}))).

getAnimationInterfaceArray(This) ->
        erlang:get({This, animationInterfaceArray}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'RotationAnimation':setAnimationInterfaceArray(This, Argument1).

% throws Exception
set(This, Gl) ->
        erlang:put({local, ?MODULE, 'N68591', index}, array:size(erlang:get({This, animationInterfaceArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68591', index}, erlang:get({local, ?MODULE, 'N68591', index}) - 1), erlang:get({local, ?MODULE, 'N68591', index}) end >= 0) of true ->
            (fun(Target_N68610) -> (erlang:get({Target_N68610, '$class'})):set(Target_N68610, Gl) end)(array:get(erlang:get({local, ?MODULE, 'N68591', index}), erlang:get({This, animationInterfaceArray}))),
            Loop();
        false -> ok end end)().

