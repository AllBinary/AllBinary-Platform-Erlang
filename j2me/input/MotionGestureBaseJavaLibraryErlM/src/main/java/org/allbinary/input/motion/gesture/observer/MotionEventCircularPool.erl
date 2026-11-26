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
% package org.allbinary.input.motion.gesture.observer
% import org.allbinary.game.input.InputFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.util.event.AllBinaryEventCircularPool

-module('MotionEventCircularPool').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'MIN'}, (fun(Target_N65824) -> (erlang:get({Target_N65824, '$class'})):getId(Target_N65824) end)(erlang:get({'TouchMotionGestureFactory':getInstance(), 'LAST_MOTION'}))),
    erlang:put({This, eventPool}, 'AllBinaryEventCircularPool':new((((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 1)) - erlang:get({This, 'MIN'})))),
    ok.


createPool(Id) when is_integer(Id) ->
        'MotionEventCircularPool':new(Id).

new(Id) when is_integer(Id) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id),
    This.

'$init'(This, Id) when is_integer(Id) ->
    init_fields(This),
        (fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):initAllBinaryEventCircularPool(Target_N65976, 'MotionEventFactory':new(erlang:get({This, eventPool}), Id)) end)(erlang:get({This, eventPool})).

% throws Exception
getInstance(This, MotionGestureInput) ->
        (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):getInstance(Target_N66077, ((erlang:get({MotionGestureInput, '$class'})):getId(MotionGestureInput) - erlang:get({This, 'MIN'}))) end)(erlang:get({This, eventPool})).

