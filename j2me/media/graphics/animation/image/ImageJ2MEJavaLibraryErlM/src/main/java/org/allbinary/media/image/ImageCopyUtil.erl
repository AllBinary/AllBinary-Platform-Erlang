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
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ImageCopyUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCopyUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageCreationUtil}, 'ImageCreationUtil':getInstance()),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    erlang:put({This, gameFeatureFactory}, 'GameFeatureFactory':getInstance()),
    erlang:put({This, features}, 'Features':getInstance()),
    erlang:put({This, 'NO_COPY'}, "J2ME does not need to copy images after initial loading"),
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
        case (not (fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):isFeature(Target_N66356, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):put(Target_N66406, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), {'Exception'}) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        Image = (fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):createImageWH(Target_N66507, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)(erlang:get({This, imageCreationUtil})),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):drawImage(Target_N66635, OriginalImage, 0, 0, erlang:get({This, anchor})) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageScale(This, OriginalImage, CanvasScale, Resize) when is_number(CanvasScale), is_boolean(Resize) ->
        try
        case (not (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):isFeature(Target_N66786, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):put(Target_N66836, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), {'Exception'}) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66771', newWidth}, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * CanvasScale)))),
        erlang:put({local, ?MODULE, 'N66771', newHeight}, trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * CanvasScale)))),
        case Resize of
            true ->
            case (erlang:get({local, ?MODULE, 'N66771', newWidth}) < erlang:get({local, ?MODULE, 'N66771', newHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N66771', newWidth}, erlang:get({local, ?MODULE, 'N66771', newHeight}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N66771', newHeight}) < erlang:get({local, ?MODULE, 'N66771', newWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N66771', newHeight}, erlang:get({local, ?MODULE, 'N66771', newWidth}));
                false -> ok
            end;
            false -> ok
        end,
        Image = (fun(Target_N67202) -> (erlang:get({Target_N67202, '$class'})):createImageWH(Target_N67202, erlang:get({local, ?MODULE, 'N66771', newWidth}), erlang:get({local, ?MODULE, 'N66771', newHeight})) end)(erlang:get({This, imageCreationUtil})),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            HalfWidthDelta = allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66771', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2),
            HalfHeightDelta = allbinary_java:divide(((erlang:get({local, ?MODULE, 'N66771', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2),
            Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, OriginalImage, HalfWidthDelta, HalfHeightDelta, erlang:get({This, anchor})),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

