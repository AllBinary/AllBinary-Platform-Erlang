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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.DisposalUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.util.CircularIndexUtil

-module('TweenedImageAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, totalFrames, 0),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Image, Dx, Dy, TotalFrames, AnimationBehavior) when is_integer(Dx), is_integer(Dy), is_integer(TotalFrames) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Dx, Dy, TotalFrames, AnimationBehavior),
    This.

'$init'(This, Image, Dx, Dy, TotalFrames, AnimationBehavior) when is_integer(Dx), is_integer(Dy), is_integer(TotalFrames) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, image}, Image),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy),
        erlang:put({This, totalFrames}, TotalFrames),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get({This, totalFrames}))).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

nextFrame(This) ->
        (fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):next(Target_N66356) end)(erlang:get({This, circularIndexUtil})).

previousFrame(This) ->
        (fun(Target_N66415) -> (erlang:get({Target_N66415, '$class'})):previous(Target_N66415) end)(erlang:get({This, circularIndexUtil})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):setIndex(Target_N66474, Index) end)(erlang:get({This, circularIndexUtil}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):getIndex(Target_N66560) end)(erlang:get({This, circularIndexUtil})).

getSize(This) ->
        erlang:get({This, totalFrames}).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Frame = (erlang:get({This, '$class'})):getFrame(This),
        CurrentX = (erlang:get({This, dx}) * Frame),
        CurrentY = (erlang:get({This, dy}) * Frame),
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, image}), (X + CurrentX), (Y + CurrentY), erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

% throws Exception
close(This) ->
        (fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):disposeImage(Target_N67126, erlang:get({This, image})) end)('DisposalUtil':getInstance()).

% throws Throwable
finalize(This) ->
        (fun(Target_N67204) -> (erlang:get({Target_N67204, '$class'})):disposeImage(Target_N67204, erlang:get({This, image})) end)('DisposalUtil':getInstance()).

