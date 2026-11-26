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
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('MotionRectanglesResultsEvent').
-allbinary_package('org.allbinary.media.image.comparison.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, frame, undefined),
    allbinary_java:init_field(This, motionRectangles, undefined),
    ok.


new(AnyType, Frame, MotionRectangles) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, Frame, MotionRectangles),
    This.

'$init'(This, AnyType, Frame, MotionRectangles) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        erlang:put({This, frame}, Frame),
        (erlang:get({This, '$class'})):setMotionRectangles(This, MotionRectangles).

getMotionRectangles(This) ->
        erlang:get({This, motionRectangles}).

setMotionRectangles(This, MotionRectangles) ->
        erlang:put({This, motionRectangles}, MotionRectangles).

getFrame(This) ->
        erlang:get({This, frame}).

