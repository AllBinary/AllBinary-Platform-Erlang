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
% import java.awt.image.BufferedImage
% import javax.microedition.lcdui.Image
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.communication.log.LogUtil
% import org.microemu.device.j2se.J2SEImmutableImage

-module('ImageCopyUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCopyUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    erlang:put({This, imageCreationUtil}, 'ImageCreationUtil':getInstance()),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageCopyUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
createImageForRotation(This, OriginalImage) ->
        (erlang:get({This, '$class'})):createImage(This, OriginalImage).

% throws Exception
createImage(This, OriginalImage) ->
        try
        Image = (fun(Target_N66161) -> (erlang:get({Target_N66161, '$class'})):createImageWH(Target_N66161, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)(erlang:get({This, imageCreationUtil})),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):drawImage(Target_N66288, OriginalImage, 0, 0, erlang:get({This, anchor})) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageScale(This, OriginalImage, CanvasScale, Resize) when is_number(CanvasScale), is_boolean(Resize) ->
        erlang:put({local, ?MODULE, 'N66422', newWidth}, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * CanvasScale)))),
        erlang:put({local, ?MODULE, 'N66422', newHeight}, trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * CanvasScale)))),
        case Resize of
            true ->
            case (erlang:get({local, ?MODULE, 'N66422', newWidth}) < erlang:get({local, ?MODULE, 'N66422', newHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N66422', newWidth}, erlang:get({local, ?MODULE, 'N66422', newHeight}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N66422', newHeight}) < erlang:get({local, ?MODULE, 'N66422', newWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N66422', newHeight}, erlang:get({local, ?MODULE, 'N66422', newWidth}));
                false -> ok
            end;
            false -> ok
        end,
        OriginalBufferedImage = (fun(Target_N66713) -> (erlang:get({Target_N66713, '$class'})):getBufferedImage(Target_N66713, OriginalImage) end)(erlang:get({This, imageUtil})),
        BufferedImage = (fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):createBufferedImageWithLargerCanvas(Target_N66781, OriginalBufferedImage, erlang:get({local, ?MODULE, 'N66422', newWidth}), erlang:get({local, ?MODULE, 'N66422', newHeight})) end)(erlang:get({This, imageUtil})),
        Image = 'J2SEImmutableImage':new(BufferedImage),
        Image.

