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
% import org.allbinary.DisposalUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.ImageModifierUtil
% import org.allbinary.util.CircularIndexUtil

-module('ImageArrayBaseRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageModifierUtil}, 'ImageModifierUtil':getInstanceOrCreate()),
    allbinary_java:init_field(This, originalImageArray, undefined),
    erlang:put({This, imageArray}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
    allbinary_java:init_field(This, currentImage, undefined),
    allbinary_java:init_field(This, totalFrames, 0),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(OriginalImageArray, AngleInfo, AnimationBehavior) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OriginalImageArray, AngleInfo, AnimationBehavior),
    This.

'$init'(This, OriginalImageArray, AngleInfo, AnimationBehavior) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        'RotationAnimation':'$init'(This, AngleInfo, 'CircularIndexUtil':createInstance(allbinary_java:divide(360, (fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):getAngleIncrement(Target_N66134) end)((erlang:get({AngleInfo, '$class'})):getAngleIncrementInfo(AngleInfo)))), AnimationBehavior),
        init_fields(This),
        erlang:put({This, originalImageArray}, OriginalImageArray),
        (erlang:get({This, '$class'})):setImageArray(This, (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):getImageArray(Target_N66218, OriginalImageArray) end)(erlang:get({This, imageModifierUtil}))),
        erlang:put({This, currentImage}, array:get((fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):getIndex(Target_N66272) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, imageArray}))).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            'RotationAnimation':setAlpha(This, Alpha),
            (fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):reset(Target_N66547) end)(erlang:get({This, imageModifierUtil})),
            Index = (fun(Target_N66585) -> (erlang:get({Target_N66585, '$class'})):getIndex(Target_N66585) end)(erlang:get({This, circularIndexUtil})),
            (fun(Target_N66619) -> (erlang:get({Target_N66619, '$class'})):setAlpha(Target_N66619, array:get(Index, erlang:get({This, originalImageArray})), array:get(Index, erlang:get({This, imageArray})), Index, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil}));
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'RotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'RotationAnimation':nextRotation(This),
        Index = (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):getIndex(Target_N66802) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):setAlpha(Target_N66836, array:get(Index, erlang:get({This, originalImageArray})), array:get(Index, erlang:get({This, imageArray})), Index, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        erlang:put({This, currentImage}, array:get(Index, erlang:get({This, imageArray}))).

previousRotation(This) ->
        'RotationAnimation':previousRotation(This),
        Index = (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):getIndex(Target_N67036) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):setAlpha(Target_N67070, array:get(Index, erlang:get({This, originalImageArray})), array:get(Index, erlang:get({This, imageArray})), Index, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        erlang:put({This, currentImage}, array:get(Index, erlang:get({This, imageArray}))).

setFrame(This, Index2) when is_integer(Index2) ->
        'RotationAnimation':setFrame(This, Index2),
        Index = (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):getIndex(Target_N67281) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):setAlpha(Target_N67315, array:get(Index, erlang:get({This, originalImageArray})), array:get(Index, erlang:get({This, imageArray})), Index, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        erlang:put({This, currentImage}, array:get(Index, erlang:get({This, imageArray})));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

setImageArray(This, ImageArray) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        erlang:put({This, imageArray}, ImageArray),
        erlang:put({This, totalFrames}, array:size(ImageArray)),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get({This, totalFrames})));
setImageArray(This, Argument1) ->
    'RotationAnimation':setImageArray(This, Argument1).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, currentImage}), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

% throws Exception
close(This) ->
        DisposalUtil = 'DisposalUtil':getInstance(),
        Size2 = array:size(erlang:get({This, imageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, imageArray})))
        end, lists:seq(0, Size2 - 1)),
        Size = array:size(erlang:get({This, originalImageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, originalImageArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, currentImage})).

% throws Throwable
finalize(This) ->
        DisposalUtil = 'DisposalUtil':getInstance(),
        Size2 = array:size(erlang:get({This, imageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, imageArray})))
        end, lists:seq(0, Size2 - 1)),
        Size = array:size(erlang:get({This, originalImageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, originalImageArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, currentImage})).

