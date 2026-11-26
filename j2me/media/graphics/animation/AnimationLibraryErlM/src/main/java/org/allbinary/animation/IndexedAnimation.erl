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
% package org.allbinary.animation
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.string.CommonStrings

-module('IndexedAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements IndexedAnimationInterface
-allbinary_super(['Animation']).
-allbinary_implements(['IndexedAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, animationBehaviorP, undefined),
    ok.


new(AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior),
    This.

'$init'(This, AnimationBehavior) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, animationBehaviorP}, AnimationBehavior).

getAnimationBehavior(This) ->
        erlang:get({This, animationBehaviorP}).

reset(This) ->
        (fun(Target_N65965) -> (erlang:get({Target_N65965, '$class'})):reset(Target_N65965) end)(erlang:get({This, animationBehaviorP})),
        (erlang:get({This, '$class'})):setFrame(This, 0).

setFrame(This, Index) when is_integer(Index) ->
        ok;
setFrame(This, Argument1) ->
    'Animation':setFrame(This, Argument1).

getFrame(This) ->
        0.

% throws Exception
getAnimationSize(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

getSize(This) ->
        0.

previousFrame(This) ->
        ok.

isLastFrame(This) ->
        try
        case ((erlang:get({This, '$class'})):getFrame(This) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'Animation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

setState(This, IndexedAnimation) ->
        (erlang:get({This, '$class'})):setFrame(This, (erlang:get({IndexedAnimation, '$class'})):getFrame(IndexedAnimation)),
        (erlang:get({This, '$class'})):setDx(This, (erlang:get({IndexedAnimation, '$class'})):getDx(IndexedAnimation)),
        (erlang:get({This, '$class'})):setDy(This, (erlang:get({IndexedAnimation, '$class'})):getDy(IndexedAnimation)).

getWidth(This) ->
        0.

getHeight(This) ->
        0.

