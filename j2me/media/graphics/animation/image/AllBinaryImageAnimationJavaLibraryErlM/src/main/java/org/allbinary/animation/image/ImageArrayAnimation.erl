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
% import javax.microedition.lcdui.NullImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.util.CircularIndexUtil

-module('ImageArrayAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageArray}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
    allbinary_java:init_field(This, totalFrames, 0),
    erlang:put({This, circularIndexUtil}, erlang:get(allbinary_java:static_key('CircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL'))),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(ImageArray, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, AnimationBehavior),
    This.

'$init'(This, ImageArray, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):setImageArray(This, ImageArray).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

nextFrame(This) ->
        (fun(Target_N66142) -> (erlang:get({Target_N66142, '$class'})):next(Target_N66142) end)(erlang:get({This, circularIndexUtil})).

previousFrame(This) ->
        (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):previous(Target_N66201) end)(erlang:get({This, circularIndexUtil})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):setIndex(Target_N66260, Index) end)(erlang:get({This, circularIndexUtil}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66346) -> (erlang:get({Target_N66346, '$class'})):getIndex(Target_N66346) end)(erlang:get({This, circularIndexUtil})).

getSize(This) ->
        erlang:get({This, totalFrames}).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

getImage(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({This, imageArray}));
getImage(This, Argument1) ->
    'IndexedAnimation':getImage(This, Argument1).

getImageArray(This) ->
        erlang:get({This, imageArray}).

setImageArray(This, ImageArray) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, totalFrames}, array:size(ImageArray)),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get({This, totalFrames})));
setImageArray(This, Argument1) ->
    'IndexedAnimation':setImageArray(This, Argument1).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, array:get((fun(Target_N66925) -> (erlang:get({Target_N66925, '$class'})):getIndex(Target_N66925) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, imageArray})), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

