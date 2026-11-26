% Generated Code Do Not Modify
% package org.allbinary.animation

-module('NullIndexedAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    ok.


new(AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior),
    This.

'$init'(This, AnimationBehavior) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This).

% throws Exception
getAnimationSize(This) ->
        0.

