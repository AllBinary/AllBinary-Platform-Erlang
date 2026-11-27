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
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageModifierUtil
% import org.allbinary.media.image.ImageRotationUtil

-module('AllBinaryJ2SEImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageBaseRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageBaseRotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageRotationUtil}, 'ImageRotationUtil':getInstance()),
    erlang:put({This, imageModifierUtil}, 'ImageModifierUtil':getInstanceOrCreate()),
    allbinary_java:init_field(This, realOriginalImage, undefined),
    erlang:put({This, originalImageArray}, array:new(1, {default, undefined})),
    erlang:put({This, twoImages}, array:new(2, {default, undefined})),
    allbinary_java:init_field(This, imageToShow, undefined),
    allbinary_java:init_field(This, bufferedImageIndex, 0),
    erlang:put({This, lastScaleX}, 1.0),
    erlang:put({This, lastScaleY}, 1.0),
    erlang:put({This, scaleX}, 1.0),
    erlang:put({This, scaleY}, 1.0),
    allbinary_java:init_field(This, maxScaleX, 0.0),
    allbinary_java:init_field(This, maxScaleY, 0.0),
    erlang:put({This, alphaProcessor}, 'ModifierBaseProcessor':getInstance()),
    erlang:put({This, setColorProcessor}, 'ModifierBaseProcessor':getInstance()),
    erlang:put({This, changeColorProcessor}, 'ModifierBaseProcessor':getInstance()),
    erlang:put({This, scaleProcessor}, 'ScaleProcessor':getInstance()),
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
        erlang:put({This, realOriginalImage}, OriginalImage),
        erlang:put({This, originalImageArray}, array:set(0, OriginalImage, erlang:get({This, originalImageArray}))),
        erlang:put({This, imageToShow}, Image),
        erlang:put({This, twoImages}, array:set(0, Image, erlang:get({This, twoImages}))),
        erlang:put({This, twoImages}, array:set(1, (fun(Target_N66750) -> (erlang:get({Target_N66750, '$class'})):createImageForRotation(Target_N66750, Image) end)('ImageCopyUtil':getInstance()), erlang:get({This, twoImages}))).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66937', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):intValue(Target_N67002) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N66937', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66937', changed}) of
            true ->
            erlang:put({This, setColorProcessor}, 'SetColorProcessor':getInstance()),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N67219', changed}, false),
        case (((erlang:get({This, '$class'})):getChangeBasicColor(This) =:= undefined) orelse ((fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):intValue(Target_N67284) end)((erlang:get({This, '$class'})):getChangeBasicColor(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N67219', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':changeBasicColor(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N67219', changed}) of
            true ->
            erlang:put({This, changeColorProcessor}, 'ChangeColorProcessor':getInstance()),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end.

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N67505', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N67505', changed}, true);
            false -> ok
        end,
        'ImageBaseRotationAnimation':setAlpha(This, Alpha),
        case erlang:get({local, ?MODULE, 'N67505', changed}) of
            true ->
            erlang:put({This, alphaProcessor}, 'AlphaProcessor':getInstance()),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'ImageBaseRotationAnimation':setAlpha(This, Argument1).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        erlang:put({This, scaleX}, ScaleX),
        erlang:put({This, scaleY}, ScaleY),
        case ((erlang:get({This, scaleX}) /= erlang:get({This, lastScaleX})) orelse (erlang:get({This, scaleY}) /= erlang:get({This, lastScaleY}))) of
            true ->
            (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):update(Target_N67881, erlang:get({This, realOriginalImage}), erlang:get({This, originalImageArray}), erlang:get({This, twoImages}), erlang:get({This, bufferedImageIndex}), erlang:get({This, scaleX}), erlang:get({This, scaleY}), erlang:get({This, maxScaleX}), erlang:get({This, maxScaleY})) end)(erlang:get({This, scaleProcessor})),
            (erlang:get({This, '$class'})):updateImage(This);
            false -> ok
        end,
        erlang:put({This, lastScaleX}, erlang:get({This, scaleX})),
        erlang:put({This, lastScaleY}, erlang:get({This, scaleY}));
setScale(This, Argument1, Argument2) ->
    'ImageBaseRotationAnimation':setScale(This, Argument1, Argument2).

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        erlang:put({This, maxScaleX}, MaxScaleX),
        erlang:put({This, maxScaleY}, MaxScaleY),
        (fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):update(Target_N68214, erlang:get({This, realOriginalImage}), erlang:get({This, originalImageArray}), erlang:get({This, twoImages}), erlang:get({This, bufferedImageIndex}), erlang:get({This, scaleX}), erlang:get({This, scaleY}), erlang:get({This, maxScaleX}), erlang:get({This, maxScaleY})) end)(erlang:get({This, scaleProcessor})),
        (erlang:get({This, '$class'})):updateImage(This);
setMaxScale(This, Argument1, Argument2) ->
    'ImageBaseRotationAnimation':setMaxScale(This, Argument1, Argument2).

nextRotation(This) ->
        'ImageBaseRotationAnimation':nextRotation(This),
        (erlang:get({This, '$class'})):updateImage(This).

previousRotation(This) ->
        'ImageBaseRotationAnimation':previousRotation(This),
        (erlang:get({This, '$class'})):updateImage(This).

updateImage(This) ->
        (fun(Target_N68554) -> (erlang:get({Target_N68554, '$class'})):rotateImage(Target_N68554, array:get(0, erlang:get({This, originalImageArray})), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), ((fun(Target_N68623) -> (erlang:get({Target_N68623, '$class'})):getAngle(Target_N68623) end)(erlang:get({This, angleInfo})) + 90)) end)(erlang:get({This, imageRotationUtil})),
        (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):updateAlpha(Target_N68653, erlang:get({This, imageModifierUtil}), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), 0, erlang:get({This, alphaP})) end)(erlang:get({This, alphaProcessor})),
        (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):updateColor(Target_N68747, erlang:get({This, imageModifierUtil}), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), 0, erlang:get({This, basicColor})) end)(erlang:get({This, setColorProcessor})),
        (fun(Target_N68841) -> (erlang:get({Target_N68841, '$class'})):updateColor(Target_N68841, erlang:get({This, imageModifierUtil}), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages})), 0, erlang:get({This, changeBasicColorP})) end)(erlang:get({This, changeColorProcessor})),
        (erlang:get({This, '$class'})):swap(This).

setFrame(This, Index) when is_integer(Index) ->
        'ImageBaseRotationAnimation':setFrame(This, Index),
        (erlang:get({This, '$class'})):updateImage(This);
setFrame(This, Argument1) ->
    'ImageBaseRotationAnimation':setFrame(This, Argument1).

swap(This) ->
        erlang:put({This, imageToShow}, array:get(erlang:get({This, bufferedImageIndex}), erlang:get({This, twoImages}))),
        case (erlang:get({This, bufferedImageIndex}) =:= 0) of
            true ->
            erlang:put({This, bufferedImageIndex}, 1);
            false ->
            erlang:put({This, bufferedImageIndex}, 0)
        end.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, imageToShow}), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageBaseRotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

% throws Exception
close(This) ->
        'ImageBaseRotationAnimation':close(This),
        DisposalUtil = 'DisposalUtil':getInstance(),
        Size2 = array:size(erlang:get({This, twoImages})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, twoImages})))
        end, lists:seq(0, Size2 - 1)),
        Size = array:size(erlang:get({This, originalImageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, originalImageArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, realOriginalImage})),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, imageToShow})).

% throws Throwable
finalize(This) ->
        'ImageBaseRotationAnimation':finalize(This),
        DisposalUtil = 'DisposalUtil':getInstance(),
        Size2 = array:size(erlang:get({This, twoImages})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, twoImages})))
        end, lists:seq(0, Size2 - 1)),
        Size = array:size(erlang:get({This, originalImageArray})),
        lists:foreach(fun(Index) ->
            (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, array:get(Index, erlang:get({This, originalImageArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, realOriginalImage})),
        (erlang:get({DisposalUtil, '$class'})):disposeImage(DisposalUtil, erlang:get({This, imageToShow})).

