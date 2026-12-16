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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('SimultaneousCompoundIndexedAnimation').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation', undefined),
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
        erlang:put({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}, AnimationInterfaceArray).

setFrame(This, FrameIndex) when is_integer(FrameIndex) ->
        erlang:put({local, ?MODULE, 'N65889', indexedAnimation}, undefined),
        erlang:put({local, ?MODULE, 'N65889', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65889', index}, erlang:get({local, ?MODULE, 'N65889', index}) - 1), erlang:get({local, ?MODULE, 'N65889', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65889', indexedAnimation}, array:get(erlang:get({local, ?MODULE, 'N65889', index}), erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
            (fun(Target_N65987) -> (erlang:get({Target_N65987, '$class'})):setFrame(Target_N65987, FrameIndex) end)(erlang:get({local, ?MODULE, 'N65889', indexedAnimation})),
            Loop();
        false -> ok end end)();
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        IndexedAnimation = array:get(0, erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):getFrame(IndexedAnimation).

getSize(This) ->
        IndexedAnimation = array:get(0, erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})),
        (erlang:get({IndexedAnimation, '$class'})):getSize(IndexedAnimation).

previousFrame(This) ->
        erlang:put({local, ?MODULE, 'N66376', indexedAnimation}, undefined),
        erlang:put({local, ?MODULE, 'N66376', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66376', index}, erlang:get({local, ?MODULE, 'N66376', index}) - 1), erlang:get({local, ?MODULE, 'N66376', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66376', indexedAnimation}, array:get(erlang:get({local, ?MODULE, 'N66376', index}), erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
            (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):previousFrame(Target_N66474) end)(erlang:get({local, ?MODULE, 'N66376', indexedAnimation})),
            Loop();
        false -> ok end end)().

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

% throws Exception
nextFrame(This) ->
        erlang:put({local, ?MODULE, 'N66707', index}, array:size(erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66707', index}, erlang:get({local, ?MODULE, 'N66707', index}) - 1), erlang:get({local, ?MODULE, 'N66707', index}) end >= 0) of true ->
            (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):nextFrame(Target_N66726) end)(array:get(erlang:get({local, ?MODULE, 'N66707', index}), erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}))),
            Loop();
        false -> ok end end)().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):paintXY(Target_N66924, Graphics, X, Y) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        Size = array:size(erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})),
        lists:foreach(fun(Index) ->
            (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):paintThreedXYZ(Target_N67205, Graphics, X, Y, Z) end)(array:get(Index, erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'})))
        end, allbinary_java:seq(0, Size - 1));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getAnimationInterfaceArray(This) ->
        erlang:get({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}).

setAnimationInterfaceArray(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        erlang:put({This, 'animationInterfaceArray_pSimultaneousCompoundIndexedAnimation'}, AnimationInterfaceArray);
setAnimationInterfaceArray(This, Argument1) ->
    'IndexedAnimation':setAnimationInterfaceArray(This, Argument1).

