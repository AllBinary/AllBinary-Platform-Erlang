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
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.util.CircularIndexUtil

-module('CompoundIndexedAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CompoundAnimationInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['CompoundAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'circularIndexUtil_pCompoundIndexedAnimation', undefined),
    allbinary_java:init_field(This, 'animationInterfaceArray_pCompoundIndexedAnimation', undefined),
    ok.


new(AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterfaceArray, AnimationBehavior),
    This.

'$init'(This, AnimationInterfaceArray, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}, AnimationInterfaceArray),
        erlang:put({This, 'circularIndexUtil_pCompoundIndexedAnimation'}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})))).

setFrame(This, Index) when is_integer(Index) ->
        IndexedAnimation = array:get((fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):getIndex(Target_N66071) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):setFrame(IndexedAnimation, Index);
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        IndexedAnimation = array:get((fun(Target_N66241) -> (erlang:get({Target_N66241, '$class'})):getIndex(Target_N66241) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):getFrame(IndexedAnimation).

getSize(This) ->
        IndexedAnimation = array:get((fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):getIndex(Target_N66378) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):getSize(IndexedAnimation).

previousFrame(This) ->
        IndexedAnimation = array:get((fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):getIndex(Target_N66515) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):previousFrame(IndexedAnimation).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

% throws Exception
nextFrame(This) ->
        (fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):nextFrame(Target_N66745) end)(array:get((fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):getIndex(Target_N66755) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):paintXY(Target_N66838, Graphics, X, Y) end)(array:get((fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):getIndex(Target_N66848) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67014) -> (erlang:get({Target_N67014, '$class'})):paintThreedXYZ(Target_N67014, Graphics, X, Y, Z) end)(array:get((fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):getIndex(Target_N67024) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getCurrentAnimation(This) ->
        array:get((fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):getIndex(Target_N67224) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'})).

nextAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):next(Target_N67343) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

previousAnimation(This) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):previous(Target_N67462) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})),
        (erlang:get({This, '$class'})):setFrame(This, Frame).

setAnimation(This, Index) when is_integer(Index) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        (fun(Target_N67581) -> (erlang:get({Target_N67581, '$class'})):setIndex(Target_N67581, Index) end)(erlang:get({This, 'circularIndexUtil_pCompoundIndexedAnimation'})),
        (erlang:get({This, '$class'})):setFrame(This, Frame);
setAnimation(This, Argument1) ->
    'IndexedAnimation':setAnimation(This, Argument1).

getAnimationInterfaceArray(This) ->
        erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'IndexedAnimation':setAnimationInterfaceArray(This, Argument1).

% throws Exception
set(This, Gl) ->
        erlang:put({local, ?MODULE, 'N67832', index}, array:size(erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67832', index}, erlang:get({local, ?MODULE, 'N67832', index}) - 1), erlang:get({local, ?MODULE, 'N67832', index}) end >= 0) of true ->
            (fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):set(Target_N67851, Gl) end)(array:get(erlang:get({local, ?MODULE, 'N67832', index}), erlang:get({This, 'animationInterfaceArray_pCompoundIndexedAnimation'}))),
            Loop();
        false -> ok end end)().

