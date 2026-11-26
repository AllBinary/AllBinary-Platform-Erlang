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
% package org.allbinary.input.motion.gesture
% import org.allbinary.game.input.InputFactory
% import org.allbinary.logic.NullUtil

-module('TrackballMotionGestureFactory').
-allbinary_package('org.allbinary.input.motion.gesture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'LEFT', undefined),
    allbinary_java:init_field(This, 'RIGHT', undefined),
    allbinary_java:init_field(This, 'UP', undefined),
    allbinary_java:init_field(This, 'DOWN', undefined),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('TrackballMotionGestureFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('TrackballMotionGestureFactory', instance), 'TrackballMotionGestureFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('TrackballMotionGestureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        MAX = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        erlang:put({This, 'LEFT'}, 'MotionGestureInput':new((MAX - 26), "L Trackball")),
        erlang:put({This, 'RIGHT'}, 'MotionGestureInput':new((MAX - 27), "R Trackball")),
        erlang:put({This, 'UP'}, 'MotionGestureInput':new((MAX - 28), "Up Trackball")),
        erlang:put({This, 'DOWN'}, 'MotionGestureInput':new((MAX - 29), "D Trackball")).

