% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.media.image
% import java.awt.image.BufferedImage
% import java.awt.image.ColorModel
% import java.awt.image.WritableRaster
% import javax.microedition.lcdui.Image
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('ImageModifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageModifierUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    erlang:put({This, colorArray}, array:new(1, {default, 0})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstanceOrCreate() ->
        erlang:get(allbinary_java:static_key('ImageModifierUtil', instance)).

setBasicColorP(This, BasicColor) ->
        ok.

setColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        NewBufferedImage = (fun(Target_N66096) -> (erlang:get({Target_N66096, '$class'})):getBufferedImage(Target_N66096, Image) end)(erlang:get({This, imageUtil})),
        R = erlang:get({BasicColor, red}),
        G = erlang:get({BasicColor, green}),
        B = erlang:get({BasicColor, blue}),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        erlang:put({local, ?MODULE, 'N66070', colorModel}, undefined),
        erlang:put({local, ?MODULE, 'N66070', dataElements}, undefined),
        erlang:put({local, ?MODULE, 'N66070', ax}, 0),
        erlang:put({local, ?MODULE, 'N66070', rx}, 0),
        erlang:put({local, ?MODULE, 'N66070', gx}, 0),
        erlang:put({local, ?MODULE, 'N66070', bx}, 0),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N66070', colorModel}, (erlang:get({NewBufferedImage, '$class'})):getColorModel(NewBufferedImage)),
                erlang:put({local, ?MODULE, 'N66070', dataElements}, (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):getDataElements(Target_N66586, Index, Index2, undefined) end)((erlang:get({NewBufferedImage, '$class'})):getRaster(NewBufferedImage))),
                erlang:put({local, ?MODULE, 'N66070', ax}, (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):getAlpha(Target_N66649, erlang:get({local, ?MODULE, 'N66070', dataElements})) end)(erlang:get({local, ?MODULE, 'N66070', colorModel}))),
                erlang:put({local, ?MODULE, 'N66070', rx}, (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):getRed(Target_N66693, erlang:get({local, ?MODULE, 'N66070', dataElements})) end)(erlang:get({local, ?MODULE, 'N66070', colorModel}))),
                erlang:put({local, ?MODULE, 'N66070', gx}, (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):getGreen(Target_N66737, erlang:get({local, ?MODULE, 'N66070', dataElements})) end)(erlang:get({local, ?MODULE, 'N66070', colorModel}))),
                erlang:put({local, ?MODULE, 'N66070', bx}, (fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):getBlue(Target_N66781, erlang:get({local, ?MODULE, 'N66070', dataElements})) end)(erlang:get({local, ?MODULE, 'N66070', colorModel}))),
                case (((erlang:get({local, ?MODULE, 'N66070', rx}) =/= 0) orelse (erlang:get({local, ?MODULE, 'N66070', gx}) =/= 0)) orelse (erlang:get({local, ?MODULE, 'N66070', bx}) =/= 0)) of
                    true ->
                    (erlang:get({NewBufferedImage, '$class'})):setRGB(NewBufferedImage, Index, Index2, (((((erlang:get({local, ?MODULE, 'N66070', ax}) bsl 24)) bor ((R bsl 16))) bor ((G bsl 8))) bor (B)));
                    false -> ok
                end
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

changeColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        NewBufferedImage = (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):getBufferedImage(Target_N67281, Image) end)(erlang:get({This, imageUtil})),
        MAX = 255.0,
        R = ((float(erlang:get({BasicColor, red}))) / MAX),
        G = ((float(erlang:get({BasicColor, green}))) / MAX),
        B = ((float(erlang:get({BasicColor, blue}))) / MAX),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        erlang:put({local, ?MODULE, 'N67255', colorModel}, undefined),
        erlang:put({local, ?MODULE, 'N67255', dataElements}, undefined),
        erlang:put({local, ?MODULE, 'N67255', ax}, 0),
        erlang:put({local, ?MODULE, 'N67255', rx}, 0),
        erlang:put({local, ?MODULE, 'N67255', gx}, 0),
        erlang:put({local, ?MODULE, 'N67255', bx}, 0),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N67255', colorModel}, (erlang:get({NewBufferedImage, '$class'})):getColorModel(NewBufferedImage)),
                erlang:put({local, ?MODULE, 'N67255', dataElements}, (fun(Target_N67880) -> (erlang:get({Target_N67880, '$class'})):getDataElements(Target_N67880, Index, Index2, undefined) end)((erlang:get({NewBufferedImage, '$class'})):getRaster(NewBufferedImage))),
                erlang:put({local, ?MODULE, 'N67255', ax}, (fun(Target_N67943) -> (erlang:get({Target_N67943, '$class'})):getAlpha(Target_N67943, erlang:get({local, ?MODULE, 'N67255', dataElements})) end)(erlang:get({local, ?MODULE, 'N67255', colorModel}))),
                erlang:put({local, ?MODULE, 'N67255', rx}, (fun(Target_N67987) -> (erlang:get({Target_N67987, '$class'})):getRed(Target_N67987, erlang:get({local, ?MODULE, 'N67255', dataElements})) end)(erlang:get({local, ?MODULE, 'N67255', colorModel}))),
                erlang:put({local, ?MODULE, 'N67255', gx}, (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):getGreen(Target_N68031, erlang:get({local, ?MODULE, 'N67255', dataElements})) end)(erlang:get({local, ?MODULE, 'N67255', colorModel}))),
                erlang:put({local, ?MODULE, 'N67255', bx}, (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):getBlue(Target_N68075, erlang:get({local, ?MODULE, 'N67255', dataElements})) end)(erlang:get({local, ?MODULE, 'N67255', colorModel}))),
                erlang:put({local, ?MODULE, 'N67255', rx}, trunc((erlang:get({local, ?MODULE, 'N67255', rx}) * R))),
                erlang:put({local, ?MODULE, 'N67255', gx}, trunc((erlang:get({local, ?MODULE, 'N67255', gx}) * G))),
                erlang:put({local, ?MODULE, 'N67255', bx}, trunc((erlang:get({local, ?MODULE, 'N67255', bx}) * B))),
                (erlang:get({NewBufferedImage, '$class'})):setRGB(NewBufferedImage, Index, Index2, (((((erlang:get({local, ?MODULE, 'N67255', ax}) bsl 24)) bor ((erlang:get({local, ?MODULE, 'N67255', rx}) bsl 16))) bor ((erlang:get({local, ?MODULE, 'N67255', gx}) bsl 8))) bor (erlang:get({local, ?MODULE, 'N67255', bx}))))
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

setAlpha(This, UnusedOriginalImage, Image, ImageIndex, AlphaInt) when is_integer(ImageIndex), is_integer(AlphaInt) ->
        Alpha = AlphaInt,
        NewBufferedImage = (fun(Target_N68621) -> (erlang:get({Target_N68621, '$class'})):getBufferedImage(Target_N68621, Image) end)(erlang:get({This, imageUtil})),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        Raster = (erlang:get({NewBufferedImage, '$class'})):getAlphaRaster(NewBufferedImage),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                (erlang:get({Raster, '$class'})):getPixel(Raster, Index, Index2, erlang:get({This, colorArray})),
                erlang:put({This, colorArray}, array:set(0, (Alpha band array:get(0, erlang:get({This, colorArray}))), erlang:get({This, colorArray}))),
                (erlang:get({Raster, '$class'})):setPixel(Raster, Index, Index2, erlang:get({This, colorArray}))
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

getImageArray(This, OriginalImageArray) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69233', newImageArray}, array:new(array:size(OriginalImageArray), {default, undefined})),
            Size = array:size(erlang:get({local, ?MODULE, 'N69233', newImageArray})),
            erlang:put({local, ?MODULE, 'N69233', originalImage}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N69233', originalImage}, array:get(Index, OriginalImageArray)),
                Image = (fun(Target_N69459) -> (erlang:get({Target_N69459, '$class'})):createImageWH(Target_N69459, (fun(Target_N69484) -> (erlang:get({Target_N69484, '$class'})):getWidth(Target_N69484) end)(erlang:get({local, ?MODULE, 'N69233', originalImage})), (fun(Target_N69500) -> (erlang:get({Target_N69500, '$class'})):getHeight(Target_N69500) end)(erlang:get({local, ?MODULE, 'N69233', originalImage}))) end)('ImageCreationUtil':getInstance()),
                (fun(Target_N69537) -> (erlang:get({Target_N69537, '$class'})):drawImage(Target_N69537, erlang:get({local, ?MODULE, 'N69233', originalImage}), 0, 0, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
                erlang:put({local, ?MODULE, 'N69233', newImageArray}, array:set(Index, Image, erlang:get({local, ?MODULE, 'N69233', newImageArray})))
            end, lists:seq(0, Size - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N69233', newImageArray})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "getImageArray", E),
            throw({'$return', OriginalImageArray})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

handleImage(This, ImageArray, Index, Image) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        ok.

reset(This) ->
        ok.

