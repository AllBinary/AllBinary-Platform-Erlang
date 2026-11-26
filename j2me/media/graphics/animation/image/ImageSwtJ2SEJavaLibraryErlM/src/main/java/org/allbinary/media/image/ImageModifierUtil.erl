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
% import javax.microedition.lcdui.Image
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.image.opengles.ModifierOpenGLESImageProcessor
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.eclipse.swt.graphics.ImageData
% import org.microemu.device.swt.SwtImmutableImage
% import org.microemu.device.swt.SwtMutableImage

-module('ImageModifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageModifierUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageCopyUtil}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, features}, 'Features':getInstance()),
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
        erlang:put({local, ?MODULE, 'N66262', newBufferedImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N66262', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N66262', newBufferedImage}, (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):getImage(Target_N66567) end)(erlang:get({local, ?MODULE, 'N66262', swtImage})));
            false ->
            erlang:put({local, ?MODULE, 'N66262', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N66262', newBufferedImage}, (fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):getImage(Target_N66425) end)(erlang:get({local, ?MODULE, 'N66262', swtImage})))
        end,
        R = erlang:get({BasicColor, red}),
        G = erlang:get({BasicColor, green}),
        B = erlang:get({BasicColor, blue}),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        ImageData = (fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):getImageData(Target_N66877) end)(erlang:get({local, ?MODULE, 'N66262', newBufferedImage})),
        case (erlang:get({ImageData, depth}) =:= 24) of
            true ->
            erlang:put({local, ?MODULE, 'N66262', rx}, 0),
            erlang:put({local, ?MODULE, 'N66262', gx}, 0),
            erlang:put({local, ?MODULE, 'N66262', bx}, 0),
            erlang:put({local, ?MODULE, 'N66262', index3}, 0),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N66262', index3}, (((Index2 * erlang:get({ImageData, bytesPerLine}))) + ((Index * 4)))),
                    erlang:put({local, ?MODULE, 'N66262', rx}, (((array:get(erlang:get({local, ?MODULE, 'N66262', index3}), erlang:get({ImageData, data})) band 16#FF)) bsl 16)),
                    erlang:put({local, ?MODULE, 'N66262', gx}, (((array:get((erlang:get({local, ?MODULE, 'N66262', index3}) + 1), erlang:get({ImageData, data})) band 16#FF)) bsl 8)),
                    erlang:put({local, ?MODULE, 'N66262', bx}, ((array:get((erlang:get({local, ?MODULE, 'N66262', index3}) + 2), erlang:get({ImageData, data})) band 16#FF))),
                    case (((erlang:get({local, ?MODULE, 'N66262', rx}) =/= 0) orelse (erlang:get({local, ?MODULE, 'N66262', gx}) =/= 0)) orelse (erlang:get({local, ?MODULE, 'N66262', bx}) =/= 0)) of
                        true ->
                        erlang:put({ImageData, data}, array:set(erlang:get({local, ?MODULE, 'N66262', index3}), R, erlang:get({ImageData, data}))),
                        erlang:put({ImageData, data}, array:set((erlang:get({local, ?MODULE, 'N66262', index3}) + 1), G, erlang:get({ImageData, data}))),
                        erlang:put({ImageData, data}, array:set((erlang:get({local, ?MODULE, 'N66262', index3}) + 2), B, erlang:get({ImageData, data})));
                        false -> ok
                    end
                end, lists:seq(0, Height - 1))
            end, lists:seq(0, Width - 1));
            false -> ok
        end.

changeColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        try
        case (fun(Target_N67855) -> (erlang:get({Target_N67855, '$class'})):isFeature(Target_N67855, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            case ((erlang:get({Image, '$class'})):getType(Image) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(Image),
                erlang:put({OpenGLESImage, imageProcessor}, 'ModifierOpenGLESImageProcessor':getInstance()),
                erlang:put({erlang:get({OpenGLESImage, openGLESImageProperties}), redf}, (erlang:get({BasicColor, '$class'})):getRedComponent(BasicColor)),
                erlang:put({erlang:get({OpenGLESImage, openGLESImageProperties}), greenf}, (erlang:get({BasicColor, '$class'})):getGreenComponent(BasicColor)),
                erlang:put({erlang:get({OpenGLESImage, openGLESImageProperties}), bluef}, (erlang:get({BasicColor, '$class'})):getBlueComponent(BasicColor)),
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67844', newBufferedImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N67844', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N67844', newBufferedImage}, (fun(Target_N68510) -> (erlang:get({Target_N68510, '$class'})):getImage(Target_N68510) end)(erlang:get({local, ?MODULE, 'N67844', swtImage})));
            false ->
            erlang:put({local, ?MODULE, 'N67844', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N67844', newBufferedImage}, (fun(Target_N68368) -> (erlang:get({Target_N68368, '$class'})):getImage(Target_N68368) end)(erlang:get({local, ?MODULE, 'N67844', swtImage})))
        end,
        MAX = 255.0,
        R = ((float(erlang:get({BasicColor, red}))) / MAX),
        G = ((float(erlang:get({BasicColor, green}))) / MAX),
        B = ((float(erlang:get({BasicColor, blue}))) / MAX),
        erlang:put({local, ?MODULE, 'N67844', rx}, 0),
        erlang:put({local, ?MODULE, 'N67844', gx}, 0),
        erlang:put({local, ?MODULE, 'N67844', bx}, 0),
        ImageData = (fun(Target_N68910) -> (erlang:get({Target_N68910, '$class'})):getImageData(Target_N68910) end)(erlang:get({local, ?MODULE, 'N67844', newBufferedImage})),
        case (erlang:get({ImageData, depth}) =:= 24) of
            true ->
            Size = array:size(erlang:get({ImageData, data})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67844', rx}, (((array:get(Index, erlang:get({ImageData, data})) band 16#FF)) bsl 16)),
                erlang:put({local, ?MODULE, 'N67844', gx}, (((array:get((Index + 1), erlang:get({ImageData, data})) band 16#FF)) bsl 8)),
                erlang:put({local, ?MODULE, 'N67844', bx}, ((array:get((Index + 2), erlang:get({ImageData, data})) band 16#FF))),
                erlang:put({local, ?MODULE, 'N67844', rx}, trunc((erlang:get({local, ?MODULE, 'N67844', rx}) * R))),
                erlang:put({local, ?MODULE, 'N67844', gx}, trunc((erlang:get({local, ?MODULE, 'N67844', gx}) * G))),
                erlang:put({local, ?MODULE, 'N67844', bx}, trunc((erlang:get({local, ?MODULE, 'N67844', bx}) * B))),
                erlang:put({ImageData, data}, array:set(Index, erlang:get({local, ?MODULE, 'N67844', rx}), erlang:get({ImageData, data}))),
                erlang:put({ImageData, data}, array:set((Index + 1), erlang:get({local, ?MODULE, 'N67844', gx}), erlang:get({ImageData, data}))),
                erlang:put({ImageData, data}, array:set((Index + 2), erlang:get({local, ?MODULE, 'N67844', bx}), erlang:get({ImageData, data})))
            end, lists:seq(0, Size - 1, 4));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setAlpha(This, UnusedOriginalImage, Image, ImageIndex, AlphaInt) when is_integer(ImageIndex), is_integer(AlphaInt) ->
        try
        case (fun(Target_N69707) -> (erlang:get({Target_N69707, '$class'})):isFeature(Target_N69707, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            case ((erlang:get({Image, '$class'})):getType(Image) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(Image),
                erlang:put({OpenGLESImage, imageProcessor}, 'ModifierOpenGLESImageProcessor':getInstance()),
                erlang:put({erlang:get({OpenGLESImage, openGLESImageProperties}), alphaf}, ((float(AlphaInt)) / 255.0)),
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        (erlang:get({This, '$class'})):setAlphaSWT(This, Image, AlphaInt)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setAlphaSWT(This, Image, AlphaInt) when is_integer(AlphaInt) ->
        Alpha = AlphaInt,
        erlang:put({local, ?MODULE, 'N70122', newBufferedImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N70122', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N70122', newBufferedImage}, (fun(Target_N70466) -> (erlang:get({Target_N70466, '$class'})):getImage(Target_N70466) end)(erlang:get({local, ?MODULE, 'N70122', swtImage})));
            false ->
            erlang:put({local, ?MODULE, 'N70122', swtImage}, Image),
            erlang:put({local, ?MODULE, 'N70122', newBufferedImage}, (fun(Target_N70324) -> (erlang:get({Target_N70324, '$class'})):getImage(Target_N70324) end)(erlang:get({local, ?MODULE, 'N70122', swtImage})))
        end,
        erlang:put({(fun(Target_N70542) -> (erlang:get({Target_N70542, '$class'})):getImageData(Target_N70542) end)(erlang:get({local, ?MODULE, 'N70122', newBufferedImage})), alpha}, Alpha).

getImageArray(This, OriginalImageArray) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N70633', newImageArray}, array:new(array:size(OriginalImageArray), {default, undefined})),
            Size = array:size(erlang:get({local, ?MODULE, 'N70633', newImageArray})),
            erlang:put({local, ?MODULE, 'N70633', originalImage}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N70633', originalImage}, array:get(Index, OriginalImageArray)),
                Image = (fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):createImage(Target_N70859, erlang:get({local, ?MODULE, 'N70633', originalImage})) end)(erlang:get({This, imageCopyUtil})),
                erlang:put({local, ?MODULE, 'N70633', newImageArray}, array:set(Index, Image, erlang:get({local, ?MODULE, 'N70633', newImageArray})))
            end, lists:seq(0, Size - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N70633', newImageArray})})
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

