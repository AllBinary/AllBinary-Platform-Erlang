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
% package org.allbinary.media.image
% import java.awt.Graphics2D
% import java.awt.GraphicsConfiguration
% import java.awt.GraphicsDevice
% import java.awt.GraphicsEnvironment
% import java.awt.Transparency
% import java.awt.geom.AffineTransform
% import java.awt.image.BufferedImage
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.microemu.device.j2se.J2SEImmutableImage
% import org.microemu.device.j2se.J2SEMutableImage

-module('ImageUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, 'IIOIMAGE_POOL_NAME'}, "IIOIMAGE_POOL_NAME"),
    erlang:put({This, 'CREATE_BUFFERED_IMAGE'}, "createBufferedImage"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getDefaultConfiguration(This) ->
        Ge = 'GraphicsEnvironment':getLocalGraphicsEnvironment(),
        Gd = (erlang:get({Ge, '$class'})):getDefaultScreenDevice(Ge),
        (erlang:get({Gd, '$class'})):getDefaultConfiguration(Gd).

create(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        GraphicsConfiguration = (erlang:get({This, '$class'})):getDefaultConfiguration(This),
        (erlang:get({GraphicsConfiguration, '$class'})):createCompatibleImage(GraphicsConfiguration, Width, Height, erlang:get(allbinary_java:static_key('Transparency', 'TRANSLUCENT'))).

% throws Exception
createBufferedImageForResize(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N66553', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66553', bufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66553', bufferedImage}, array:get(Index, BufferedImageArray)),
            NewWidth = trunc((allbinary_java:divide(((fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getWidth(Target_N66777) end)(erlang:get({local, ?MODULE, 'N66553', bufferedImage})) * Percent), 100))),
            NewHeight = trunc((allbinary_java:divide(((fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):getHeight(Target_N66857) end)(erlang:get({local, ?MODULE, 'N66553', bufferedImage})) * Percent), 100))),
            erlang:put({local, ?MODULE, 'N66553', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage(This, erlang:get({local, ?MODULE, 'N66553', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N66553', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66553', scaledBufferedImageArray}).

% throws Exception
createBufferedImage2(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_number(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N67168', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N67168', bufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67168', bufferedImage}, array:get(Index, BufferedImageArray)),
            NewWidth = trunc((((fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):getWidth(Target_N67388) end)(erlang:get({local, ?MODULE, 'N67168', bufferedImage})) * Percent))),
            NewHeight = trunc((((fun(Target_N67459) -> (erlang:get({Target_N67459, '$class'})):getHeight(Target_N67459) end)(erlang:get({local, ?MODULE, 'N67168', bufferedImage})) * Percent))),
            erlang:put({local, ?MODULE, 'N67168', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage(This, erlang:get({local, ?MODULE, 'N67168', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N67168', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67168', scaledBufferedImageArray}).

% throws Exception
createBufferedImage3(This, BufferedImageArray, Width, Height, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Width), is_integer(Height), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N67765', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67765', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage(This, array:get(Index, BufferedImageArray), Width, Height, Scale), erlang:get({local, ?MODULE, 'N67765', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67765', scaledBufferedImageArray}).

% throws Exception
createBufferedImageForSave(This, BufferedImage, NewWidth, NewHeight) when is_integer(NewWidth), is_integer(NewHeight) ->
        (erlang:get({This, '$class'})):createBufferedImage(This, BufferedImage, NewWidth, NewHeight, true).

% throws Exception
createBufferedImage(This, BufferedImage, NewWidth, NewHeight, Scale) when is_integer(NewWidth), is_integer(NewHeight), is_boolean(Scale) ->
        (erlang:get({This, '$class'})):createBufferedImageAllowTranslate(This, BufferedImage, NewWidth, NewHeight, Scale, false).

% throws Exception
createBufferedImageAllowTranslate(This, BufferedImage, NewWidth, NewHeight, Scale, AllowTranslate) when is_integer(NewWidth), is_integer(NewHeight), is_boolean(Scale), is_boolean(AllowTranslate) ->
        Width = (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage),
        Height = (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage),
        D_newWidth = float(NewWidth),
        D_newHeight = float(NewHeight),
        WidthRatio = (D_newWidth / Width),
        HeightRatio = (D_newHeight / Height),
        erlang:put({local, ?MODULE, 'N68510', ratioX}, 1.0),
        erlang:put({local, ?MODULE, 'N68510', ratioY}, 1.0),
        case Scale of
            true ->
            erlang:put({local, ?MODULE, 'N68510', ratioX}, WidthRatio),
            erlang:put({local, ?MODULE, 'N68510', ratioY}, HeightRatio);
            false -> ok
        end,
        AffineTransform = 'AffineTransform':getScaleInstance(erlang:get({local, ?MODULE, 'N68510', ratioX}), erlang:get({local, ?MODULE, 'N68510', ratioY})),
        case ((not Scale) andalso AllowTranslate) of
            true ->
            Dx = (((float(NewWidth) - Width)) / 2.0),
            Dy = (((float(NewHeight) - Height)) / 2.0),
            (erlang:get({AffineTransform, '$class'})):translate(AffineTransform, Dx, Dy);
            false -> ok
        end,
        NewBufferedImage = 'BufferedImage':new(NewWidth, NewHeight, erlang:get(allbinary_java:static_key('BufferedImage', 'TYPE_INT_ARGB_PRE'))),
        Graphics = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        (erlang:get({Graphics, '$class'})):drawRenderedImage(Graphics, BufferedImage, AffineTransform),
        NewBufferedImage.

% throws Exception
createBufferedImageWithLargerCanvas(This, BufferedImage, NewWidth, NewHeight) when is_integer(NewWidth), is_integer(NewHeight) ->
        Width = (erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage),
        Height = (erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage),
        D_newWidth = float(NewWidth),
        D_newHeight = float(NewHeight),
        WidthRatio = (D_newWidth / Width),
        HeightRatio = (D_newHeight / Height),
        Dx2 = trunc(((float(NewWidth) - Width))),
        Dy2 = trunc(((float(NewHeight) - Height))),
        Dx = (Dx2 div 2),
        Dy = (Dy2 div 2),
        Dx4 = (Dx2 div 4),
        Dy4 = (Dy2 div 4),
        NewBufferedImage = 'BufferedImage':new(NewWidth, NewHeight, erlang:get(allbinary_java:static_key('BufferedImage', 'TYPE_INT_ARGB_PRE'))),
        Graphics = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, BufferedImage, Dx4, Dy4, undefined),
        NewBufferedImage.

convertToBufferedImage(This, ToolkitImage) ->
        try
        case (ToolkitImage =:= undefined) of
            true ->
            throw({'$return', undefined});
            false -> ok
        end,
        BufferedImage = 'BufferedImage':new((erlang:get({ToolkitImage, '$class'})):getWidth(ToolkitImage, undefined), (erlang:get({ToolkitImage, '$class'})):getHeight(ToolkitImage, undefined), erlang:get(allbinary_java:static_key('BufferedImage', 'TYPE_INT_ARGB'))),
        G2d = (erlang:get({BufferedImage, '$class'})):createGraphics(BufferedImage),
        (erlang:get({G2d, '$class'})):drawImage(G2d, ToolkitImage, 0, 0, undefined),
        (erlang:get({G2d, '$class'})):dispose(G2d),
        BufferedImage
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getBufferedImage(This, Image) ->
        erlang:put({local, ?MODULE, 'N70774', bufferedImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N70774', j2seImage}, Image),
            erlang:put({local, ?MODULE, 'N70774', bufferedImage}, (fun(Target_N71015) -> (erlang:get({Target_N71015, '$class'})):getImage(Target_N71015) end)(erlang:get({local, ?MODULE, 'N70774', j2seImage})));
            false ->
            erlang:put({local, ?MODULE, 'N70774', j2seImage}, Image),
            erlang:put({local, ?MODULE, 'N70774', bufferedImage}, (fun(Target_N70905) -> (erlang:get({Target_N70905, '$class'})):getImage(Target_N70905) end)(erlang:get({local, ?MODULE, 'N70774', j2seImage})))
        end,
        erlang:get({local, ?MODULE, 'N70774', bufferedImage}).

toString(This, BufferedImage) ->
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BufferedImage -"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({BufferedImage, '$class'})):getWidth(BufferedImage))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({BufferedImage, '$class'})):getHeight(BufferedImage))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Type: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({BufferedImage, '$class'})):getType(BufferedImage))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

