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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.NullCanvas
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicMenuInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BaseMotionGestureEventListener
-allbinary_super(['PlayerGameInput']).
-allbinary_implements(['BaseMotionGestureEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, motionGestureEventList}, 'BasicArrayListD':new()),
    erlang:put({This, canvas}, erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))),
    ok.


new(GameKeyEventList, PlayerInputId, GameCanvas) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, PlayerInputId, GameCanvas),
    This.

'$init'(This, GameKeyEventList, PlayerInputId, GameCanvas) when is_integer(PlayerInputId) ->
        'PlayerGameInput':'$init'(This, GameKeyEventList, 'BasicArrayListD':new(), PlayerInputId),
        init_fields(This),
        erlang:put({This, canvas}, GameCanvas).

onMotionGestureEvent(This, MotionGestureEvent) ->
        (fun(Target_N66092) -> (erlang:get({Target_N66092, '$class'})):add(Target_N66092, MotionGestureEvent) end)(erlang:get({This, motionGestureEventList})).

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

setCanvas(This, Canvas) ->
        erlang:put({This, canvas}, Canvas).

getCanvas(This) ->
        erlang:get({This, canvas}).

% throws Exception
processInputList(This) ->
        (-1).

