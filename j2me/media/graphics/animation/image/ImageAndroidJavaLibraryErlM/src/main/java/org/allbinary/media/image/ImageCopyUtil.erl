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
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.communication.log.LogUtil

-module('ImageCopyUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCopyUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        Image = (fun(Target_N66084) -> (erlang:get({Target_N66084, '$class'})):createImageWH(Target_N66084, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)(erlang:get({This, imageCreationUtil})),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):drawImage(Target_N66212, OriginalImage, 0, 0, erlang:get({This, anchor})) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageScale(This, OriginalImage, CanvasScale, Resize) when is_number(CanvasScale), is_boolean(Resize) ->
        try
        erlang:put({local, ?MODULE, 'N66348', newWidth}, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * CanvasScale)))),
        erlang:put({local, ?MODULE, 'N66348', newHeight}, trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * CanvasScale)))),
        case Resize of
            true ->
            case (erlang:get({local, ?MODULE, 'N66348', newWidth}) < erlang:get({local, ?MODULE, 'N66348', newHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N66348', newWidth}, erlang:get({local, ?MODULE, 'N66348', newHeight}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N66348', newHeight}) < erlang:get({local, ?MODULE, 'N66348', newWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N66348', newHeight}, erlang:get({local, ?MODULE, 'N66348', newWidth}));
                false -> ok
            end;
            false -> ok
        end,
        Image = (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):createImageWH(Target_N66639, erlang:get({local, ?MODULE, 'N66348', newWidth}), erlang:get({local, ?MODULE, 'N66348', newHeight})) end)(erlang:get({This, imageCreationUtil})),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            HalfWidthDelta = allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66348', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2),
            HalfHeightDelta = allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66348', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2),
            Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, OriginalImage, HalfWidthDelta, HalfHeightDelta, erlang:get({This, anchor})),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

