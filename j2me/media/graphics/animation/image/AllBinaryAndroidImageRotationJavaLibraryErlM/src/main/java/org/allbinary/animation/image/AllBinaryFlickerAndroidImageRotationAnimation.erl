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
% import android.graphics.Matrix
% import javax.microedition.lcdui.Image
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.AndroidImageUtil
% import org.allbinary.media.image.ImageModifierUtil

-module('AllBinaryFlickerAndroidImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageModifierUtil}, 'ImageModifierUtil':getInstanceOrCreate()),
    erlang:put({This, androidImageUtil}, 'AndroidImageUtil':getInstance()),
    erlang:put({This, matrix}, 'Matrix':new()),
    allbinary_java:init_field(This, halfWidth, 0),
    allbinary_java:init_field(This, halfHeight, 0),
    allbinary_java:init_field(This, increment, 0),
    allbinary_java:init_field(This, originalImage, undefined),
    ok.


new(OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior),
    This.

'$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
        'ImageBaseRotationAnimation':'$init'(This, Image, AngleInfo, TotalAngle, AnimationBehavior),
        init_fields(This),
        erlang:put({This, originalImage}, OriginalImage),
        erlang:put({This, halfWidth}, (((erlang:get({Image, '$class'})):getWidth(Image) bsr 1))),
        erlang:put({This, halfHeight}, (((erlang:get({Image, '$class'})):getHeight(Image) bsr 1))),
        erlang:put({This, increment}, trunc(((fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):getAngleIncrement(Target_N66259) end)((fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):getAngleIncrementInfo(Target_N66266) end)(erlang:get({This, angleInfo})))))).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66442', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):intValue(Target_N66507) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):setColor(Target_N66552, erlang:get({This, originalImage}), (erlang:get({This, '$class'})):getImage(This), 0, BasicColor) end)(erlang:get({This, imageModifierUtil})),
            erlang:put({local, ?MODULE, 'N66442', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66442', changed}) of
            true ->
            (fun(Target_N66678) -> (erlang:get({Target_N66678, '$class'})):setRotate(Target_N66678, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N66905', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N66905', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):setAlpha(Target_N67025, erlang:get({This, originalImage}), (erlang:get({This, '$class'})):getImage(This), 0, erlang:get({This, alphaP})) end)(erlang:get({This, imageModifierUtil})),
        case erlang:get({local, ?MODULE, 'N66905', changed}) of
            true ->
            (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):setRotate(Target_N67104, 0.0, float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):setRotate(Target_N67264, float(erlang:get({This, increment})), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):setRotate(Target_N67421, float((-erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        (fun(Target_N67568) -> (erlang:get({Target_N67568, '$class'})):rotate(Target_N67568, (erlang:get({This, '$class'})):getImage(This), erlang:get({This, originalImage}), erlang:get({This, matrix}), erlang:get({erlang:get({This, imageModifierUtil}), paint})) end)(erlang:get({This, androidImageUtil})).

setFrame(This, Index) when is_integer(Index) ->
        CurrentFrame = (fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):getIndex(Target_N67677) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67715) -> (erlang:get({Target_N67715, '$class'})):setIndex(Target_N67715, Index) end)(erlang:get({This, circularIndexUtil})),
        NewFrame = (fun(Target_N67768) -> (erlang:get({Target_N67768, '$class'})):getIndex(Target_N67768) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):adjustAngle(Target_N67802, NewFrame) end)(erlang:get({This, angleInfo})),
        (fun(Target_N67840) -> (erlang:get({Target_N67840, '$class'})):setRotate(Target_N67840, (float(((NewFrame - CurrentFrame))) * float(erlang:get({This, increment}))), float(erlang:get({This, halfWidth})), float(erlang:get({This, halfHeight}))) end)(erlang:get({This, matrix})),
        (erlang:get({This, '$class'})):updateImage(This);
setFrame(This, Argument1) ->
    'ImageBaseRotationAnimation':setFrame(This, Argument1).

