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
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.eclipse.swt.SWT
% import org.eclipse.swt.graphics.GC
% import org.eclipse.swt.graphics.ImageData
% import org.eclipse.swt.graphics.Image

-module('ImageSwtRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageSwtRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pImageSwtRotationUtil'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'imageUtil_pImageSwtRotationUtil'}, 'ImageUtil':getInstance()),
    erlang:put({This, 'gameFeatureFactory_pImageSwtRotationUtil'}, 'GameFeatureFactory':getInstance()),
    erlang:put({This, 'features_pImageSwtRotationUtil'}, 'Features':getInstance()),
    erlang:put({This, 'NO_COPY_pImageSwtRotationUtil'}, "SWT should not copy images after initial loading as the alpha is not honored"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageSwtRotationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getRotatedImage(This, BufferedImage, TotalAngle) when is_integer(TotalAngle) ->
        try
        case (not (fun(Target_N66261) -> (erlang:get({Target_N66261, '$class'})):isFeature(Target_N66261, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageSwtRotationUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageSwtRotationUtil'}))) of
            true ->
            (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):putF(Target_N66311, erlang:get({This, 'NO_COPY_pImageSwtRotationUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageSwtRotationUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', BufferedImage});
            false -> ok
        end,
        BufferedImage
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRotatedImage2(This, BufferedImage, NewBufferedImage, Gc, Angle) when is_number(Angle) ->
        try
        case (not (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):isFeature(Target_N66482, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageSwtRotationUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageSwtRotationUtil'}))) of
            true ->
            (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):putF(Target_N66532, erlang:get({This, 'NO_COPY_pImageSwtRotationUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageSwtRotationUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', BufferedImage});
            false -> ok
        end,
        BufferedImage
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rotateImage(This, OriginalSwtImage, NewSwtImage, Gc, TotalAngle) when is_integer(TotalAngle) ->
        (erlang:get({This, '$class'})):getRotatedImage2(This, OriginalSwtImage, NewSwtImage, Gc, TotalAngle).

getRotatedImageSWT(This, BufferedImage, NewSwtImage, Gc, TotalAngle) when is_integer(TotalAngle) ->
        (erlang:get({This, '$class'})):getRotatedImage2(This, BufferedImage, NewSwtImage, Gc, TotalAngle).

getRotatedImages(This, BufferedImage, NumberOfFrames, TotalAngle) when is_integer(NumberOfFrames), is_integer(TotalAngle) ->
        erlang:put({local, ?MODULE, 'N67090', bufferedImageArray}, array:new(NumberOfFrames, {default, undefined})),
        erlang:put({local, ?MODULE, 'N67090', angle}, 0),
        Size = array:size(erlang:get({local, ?MODULE, 'N67090', bufferedImageArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67090', angle}, (((TotalAngle div Size)) * Index)),
            erlang:put({local, ?MODULE, 'N67090', bufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):getRotatedImage(This, BufferedImage, erlang:get({local, ?MODULE, 'N67090', angle})), erlang:get({local, ?MODULE, 'N67090', bufferedImageArray})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67090', bufferedImageArray}).

createSpriteImage(This, BufferedImageArray) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67527', columns}, 9),
        erlang:put({local, ?MODULE, 'N67527', rows}, 0),
        Size = array:size(BufferedImageArray),
        case (Size < erlang:get({local, ?MODULE, 'N67527', columns})) of
            true ->
            erlang:put({local, ?MODULE, 'N67527', columns}, Size);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67527', rows}, ((Size div erlang:get({local, ?MODULE, 'N67527', columns})))),
        case ((Size rem erlang:get({local, ?MODULE, 'N67527', columns})) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67527', rows}, erlang:get({local, ?MODULE, 'N67527', rows}) + 1);
            false -> ok
        end,
        FirstBufferedImage = array:get(0, BufferedImageArray),
        erlang:put({local, ?MODULE, 'N67527', imageData}, (erlang:get({FirstBufferedImage, '$class'})):getImageData(FirstBufferedImage)),
        BufferedImage = (fun(Target_N67907) -> (erlang:get({Target_N67907, '$class'})):create(Target_N67907, (erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), width}) * erlang:get({local, ?MODULE, 'N67527', columns})), (erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), height}) * erlang:get({local, ?MODULE, 'N67527', rows}))) end)(erlang:get({This, 'imageUtil_pImageSwtRotationUtil'})),
        Gc = 'GC':new(BufferedImage),
        (erlang:get({Gc, '$class'})):setAntialias(Gc, erlang:get(allbinary_java:static_key('SWT', 'ON'))),
        (erlang:get({Gc, '$class'})):setInterpolation(Gc, erlang:get(allbinary_java:static_key('SWT', 'HIGH'))),
        erlang:put({local, ?MODULE, 'N67527', columnIndex}, 0),
        erlang:put({local, ?MODULE, 'N67527', rowIndex}, 0),
        erlang:put({local, ?MODULE, 'N67527', nextBufferedImage}, undefined),
        lists:foreach(fun(Index) ->
            case (((Index div 9) =/= 0) andalso ((Index rem 9) =:= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67527', rowIndex}, erlang:get({local, ?MODULE, 'N67527', rowIndex}) + 1),
                erlang:put({local, ?MODULE, 'N67527', columnIndex}, 0);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67527', nextBufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N67527', imageData}, (fun(Target_N68389) -> (erlang:get({Target_N68389, '$class'})):getImageData(Target_N68389) end)(erlang:get({local, ?MODULE, 'N67527', nextBufferedImage}))),
            (erlang:get({Gc, '$class'})):drawImage(Gc, BufferedImage, 0, 0, erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), width}), erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), height}), (erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), width}) * erlang:get({local, ?MODULE, 'N67527', columnIndex})), (erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), height}) * erlang:get({local, ?MODULE, 'N67527', rowIndex})), erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), width}), erlang:get({erlang:get({local, ?MODULE, 'N67527', imageData}), height})),
            erlang:put({local, ?MODULE, 'N67527', columnIndex}, erlang:get({local, ?MODULE, 'N67527', columnIndex}) + 1)
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({Gc, '$class'})):dispose(Gc),
        BufferedImage.

