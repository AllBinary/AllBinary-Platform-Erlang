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
% package org.allbinary.animation.special
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.IndexedAnimationBehavior

-module('SpecialAnimation').
-allbinary_package('org.allbinary.animation.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SpecialAnimationInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['SpecialAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_SPECIAL_ANIMATION'}, 'SpecialAnimation':new('IndexedAnimationBehavior':new(1, 250))),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SpecialAnimation', 'NULL_SPECIAL_ANIMATION')).

new(AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior),
    This.

'$init'(This, AnimationBehavior) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This).

nextFrame(This) ->
        IndexedAnimationBehavior = (erlang:get({This, animationBehaviorP})),
        erlang:put({IndexedAnimationBehavior, loopIndex}, erlang:get({IndexedAnimationBehavior, loopIndex}) + 1).

setLastFrame(This) ->
        ok.

isComplete(This) ->
        false.

open(This) ->
        ok.

close(This) ->
        ok.

process(This) ->
        ok.

