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
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonLabels

-module('MotionGestureEvent').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'PREVIOUS'}, " Previous: "),
    erlang:put({?MODULE, 'HASHCODE'}, " hashcode: "),
    ok.

init_fields(This) ->
    erlang:put({This, motionGesture}, erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})),
    allbinary_java:init_field(This, id, 0),
    erlang:put({This, previousPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, currentPoint}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, commonLabels}, 'CommonLabels':getInstance()),
    ok.


new(Source, Id, MotionGesture) when is_integer(Id) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Source, Id, MotionGesture),
    This.

'$init'(This, Source, Id, MotionGesture) when is_integer(Id) ->
        'AllBinaryEventObject':'$init'(This, Source),
        init_fields(This),
        erlang:put({This, id}, Id),
        (erlang:get({This, '$class'})):setMotionGesture(This, MotionGesture).

getMotionGesture(This) ->
        erlang:get({This, motionGesture}).

setMotionGesture(This, MotionGesture) ->
        erlang:put({This, motionGesture}, MotionGesture).

getPreviousPoint(This) ->
        erlang:get({This, previousPoint}).

setPreviousPoint(This, PreviousPoint) ->
        erlang:put({This, previousPoint}, PreviousPoint).

getCurrentPoint(This) ->
        erlang:get({This, currentPoint}).

setCurrentPoint(This, CurrentPoint) ->
        erlang:put({This, currentPoint}, CurrentPoint).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, motionGesture}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'CURRENT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, currentPoint}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('MotionGestureEvent', 'PREVIOUS'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({This, previousPoint}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('MotionGestureEvent', 'HASHCODE'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):hashCode(Target_N67105, This) end)('TsUtil':getInstance()))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getId(This) ->
        erlang:get({This, id}).

