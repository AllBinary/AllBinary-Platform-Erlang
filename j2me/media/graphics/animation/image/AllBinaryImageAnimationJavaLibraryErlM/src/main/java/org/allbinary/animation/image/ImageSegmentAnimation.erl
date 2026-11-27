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
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.util.CircularIndexUtil

-module('ImageSegmentAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, startX, 0),
    allbinary_java:init_field(This, startY, 0),
    allbinary_java:init_field(This, drawWidth, 0),
    allbinary_java:init_field(This, drawHeight, 0),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    allbinary_java:init_field(This, sequenceArray, undefined),
    ok.


new(Image, SequenceArray, AnimationBehavior) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, SequenceArray, AnimationBehavior),
    This.

'$init'(This, Image, SequenceArray, AnimationBehavior) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined) ->
        'ImageAnimation':'$init'(This, Image, AnimationBehavior),
        init_fields(This),
        erlang:put({This, startX}, 0),
        erlang:put({This, startY}, 0),
        erlang:put({This, drawWidth}, (fun(Target_N65966) -> (erlang:get({Target_N65966, '$class'})):getWidth(Target_N65966) end)((erlang:get({This, '$class'})):getImage(This))),
        erlang:put({This, drawHeight}, (fun(Target_N66005) -> (erlang:get({Target_N66005, '$class'})):getHeight(Target_N66005) end)((erlang:get({This, '$class'})):getImage(This))),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get({This, drawHeight}))),
        erlang:put({This, sequenceArray}, SequenceArray).

nextFrame(This) ->
        (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):next(Target_N66221) end)(erlang:get({This, circularIndexUtil})).

previousFrame(This) ->
        (fun(Target_N66280) -> (erlang:get({Target_N66280, '$class'})):previous(Target_N66280) end)(erlang:get({This, circularIndexUtil})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66339) -> (erlang:get({Target_N66339, '$class'})):setIndex(Target_N66339, Index) end)(erlang:get({This, circularIndexUtil}));
setFrame(This, Argument1) ->
    'ImageAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):getIndex(Target_N66425) end)(erlang:get({This, circularIndexUtil})).

getSize(This) ->
        (fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):getSize(Target_N66485) end)(erlang:get({This, circularIndexUtil})).

setSequence(This, SequenceArray) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined) ->
        erlang:put({This, sequenceArray}, SequenceArray);
setSequence(This, Argument1) ->
    'ImageAnimation':setSequence(This, Argument1).

getSequence(This) ->
        erlang:get({This, sequenceArray}).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageAnimation':paintXY(This, Argument1, Argument2, Argument3).

getStartX(This) ->
        erlang:get({This, startX}).

setStartX(This, StartX) when is_integer(StartX) ->
        erlang:put({This, startX}, StartX);
setStartX(This, Argument1) ->
    'ImageAnimation':setStartX(This, Argument1).

getStartY(This) ->
        erlang:get({This, startY}).

setStartY(This, StartY) when is_integer(StartY) ->
        erlang:put({This, startY}, StartY);
setStartY(This, Argument1) ->
    'ImageAnimation':setStartY(This, Argument1).

getDrawWidth(This) ->
        erlang:get({This, drawWidth}).

setDrawWidth(This, DrawWidth) when is_integer(DrawWidth) ->
        erlang:put({This, drawWidth}, DrawWidth);
setDrawWidth(This, Argument1) ->
    'ImageAnimation':setDrawWidth(This, Argument1).

getDrawHeight(This) ->
        erlang:get({This, drawHeight}).

setDrawHeight(This, DrawHeight) when is_integer(DrawHeight) ->
        erlang:put({This, drawHeight}, DrawHeight);
setDrawHeight(This, Argument1) ->
    'ImageAnimation':setDrawHeight(This, Argument1).

