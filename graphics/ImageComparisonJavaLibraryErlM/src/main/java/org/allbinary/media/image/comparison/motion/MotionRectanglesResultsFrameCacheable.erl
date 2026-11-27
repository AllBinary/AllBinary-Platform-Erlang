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
% package org.allbinary.media.image.comparison.motion
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.CacheableInterface

-module('MotionRectanglesResultsFrameCacheable').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, motionRectangles, undefined),
    allbinary_java:init_field(This, frame, undefined),
    ok.


new(MotionRectangles, Frame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MotionRectangles, Frame),
    This.

'$init'(This, MotionRectangles, Frame) ->
    init_fields(This),
        erlang:put({This, frame}, Frame),
        (erlang:get({This, '$class'})):setMotionRectangles(This, MotionRectangles).

getKey(This) ->
        erlang:get({This, frame}).

getMotionRectangles(This) ->
        erlang:get({This, motionRectangles}).

setMotionRectangles(This, MotionRectangles) ->
        erlang:put({This, motionRectangles}, MotionRectangles).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Frame: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):toString(Target_N66141) end)((erlang:get({This, '$class'})):getKey(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

