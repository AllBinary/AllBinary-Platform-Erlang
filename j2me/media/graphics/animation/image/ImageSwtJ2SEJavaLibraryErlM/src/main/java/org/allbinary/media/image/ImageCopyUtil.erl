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
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.opengles.OpenGLUtil
% import org.allbinary.image.opengles.OpenGLESDeviceImageTranslate
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
% import org.allbinary.image.opengles.OpenGLESImageProperties
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.eclipse.swt.graphics.ImageData
% import org.microemu.app.ui.swt.SwtDeviceComponent
% import org.microemu.device.swt.PostLoadSwtImmutableImageProcessor
% import org.microemu.device.swt.PostLoadSwtMutableImageProcessor
% import org.microemu.device.swt.SwtImmutableImage
% import org.microemu.device.swt.SwtMutableImage

-module('ImageCopyUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageCopyUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pImageCopyUtil'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'gameFeatureFactory_pImageCopyUtil'}, 'GameFeatureFactory':getInstance()),
    erlang:put({This, 'features_pImageCopyUtil'}, 'Features':getInstance()),
    erlang:put({This, 'openGLFeatureFactory_pImageCopyUtil'}, 'OpenGLFeatureFactory':getInstance()),
    erlang:put({This, 'openGLUtil_pImageCopyUtil'}, 'OpenGLUtil':getInstance()),
    erlang:put({This, 'openGLESImageExclusionUtil_pImageCopyUtil'}, 'OpenGLESImageExclusionUtil':getInstance()),
    erlang:put({This, 'NO_COPY_pImageCopyUtil'}, "SWT should not copy images after initial loading as the alpha is not honored"),
    erlang:put({This, 'UNABLE_pImageCopyUtil'}, "Unable to scale image without dimensions"),
    erlang:put({This, 'INFORMATION_pImageCopyUtil'}, "about_"),
    erlang:put({This, 'LEADERBOARD_pImageCopyUtil'}, "leaderboard"),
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
        try
        case (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):isFeature(Target_N66709, erlang:get({erlang:get({This, 'openGLFeatureFactory_pImageCopyUtil'}), 'OPENGL'})) end)(erlang:get({This, 'features_pImageCopyUtil'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66698', image}, OriginalImage),
            erlang:put({local, ?MODULE, 'N66698', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, 'openGLUtil_pImageCopyUtil'}), erlang:get({local, ?MODULE, 'N66698', image}))),
            throw({'$return', erlang:get({local, ?MODULE, 'N66698', image})});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):createImage(This, OriginalImage)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage(This, OriginalImage) ->
        try
        case (not (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):isFeature(Target_N66971, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageCopyUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageCopyUtil'}))) of
            true ->
            (fun(Target_N67021) -> (erlang:get({Target_N67021, '$class'})):putF(Target_N67021, erlang:get({This, 'NO_COPY_pImageCopyUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageCopyUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66956', originalImage2}, OriginalImage),
        case (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):isFeature(Target_N67131, erlang:get({erlang:get({This, 'openGLFeatureFactory_pImageCopyUtil'}), 'OPENGL'})) end)(erlang:get({This, 'features_pImageCopyUtil'})) of
            true ->
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage),
                erlang:put({local, ?MODULE, 'N66956', originalImage2}, 'SwtOpenGLESImageBridge':getBitmapImage(OpenGLESImage));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66956', image}, undefined),
        case (fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):isMutable(Target_N67375) end)(erlang:get({local, ?MODULE, 'N66956', originalImage2})) of
            true ->
            OriginalMutableImage = erlang:get({local, ?MODULE, 'N66956', originalImage2}),
            erlang:put({local, ?MODULE, 'N66956', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage((fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):getImageData(Target_N67635) end)(erlang:get({OriginalMutableImage, image})))));
            false ->
            OriginalImmutableImage = erlang:get({local, ?MODULE, 'N66956', originalImage2}),
            erlang:put({local, ?MODULE, 'N66956', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage((fun(Target_N67495) -> (erlang:get({Target_N67495, '$class'})):getImageData(Target_N67495) end)(erlang:get({OriginalImmutableImage, image})))))
        end,
        erlang:put({local, ?MODULE, 'N66956', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, 'openGLUtil_pImageCopyUtil'}), erlang:get({local, ?MODULE, 'N66956', image}))),
        erlang:get({local, ?MODULE, 'N66956', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageWH(This, OriginalImage, Width, Height, Mutable) when is_integer(Width), is_integer(Height), is_boolean(Mutable) ->
        try
        erlang:put({local, ?MODULE, 'N67813', originalImage2}, OriginalImage),
        case (not (fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):isFeature(Target_N67864, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageCopyUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageCopyUtil'}))) of
            true ->
            (fun(Target_N67914) -> (erlang:get({Target_N67914, '$class'})):putF(Target_N67914, erlang:get({This, 'NO_COPY_pImageCopyUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageCopyUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        case (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):isFeature(Target_N67988, erlang:get({erlang:get({This, 'openGLFeatureFactory_pImageCopyUtil'}), 'OPENGL'})) end)(erlang:get({This, 'features_pImageCopyUtil'})) of
            true ->
            case 'SwtOpenGLESImageBridge':isCustomScaling(erlang:get({This, 'openGLESImageExclusionUtil_pImageCopyUtil'}), OriginalImage) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):createImage2(This, OriginalImage, Width, Height, Mutable)});
                false -> ok
            end,
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage),
                erlang:put({local, ?MODULE, 'N67813', originalImage2}, 'SwtOpenGLESImageBridge':getBitmapImage(OpenGLESImage));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67813', image}, undefined),
        case ((fun(Target_N68335) -> (erlang:get({Target_N68335, '$class'})):isMutable(Target_N68335) end)(erlang:get({local, ?MODULE, 'N67813', originalImage2})) andalso Mutable) of
            true ->
            OriginalMutableImage = erlang:get({local, ?MODULE, 'N67813', originalImage2}),
            case ((erlang:get({OriginalMutableImage, '$class'})):getImage(OriginalMutableImage) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67813', imageData2}, (fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):getImageData(Target_N69111) end)(erlang:get({OriginalMutableImage, image}))),
                erlang:put({local, ?MODULE, 'N67813', imageData}, (fun(Target_N69169) -> (erlang:get({Target_N69169, '$class'})):scaledTo(Target_N69169, Width, Height) end)(erlang:get({local, ?MODULE, 'N67813', imageData2}))),
                erlang:put({local, ?MODULE, 'N67813', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N67813', imageData}))));
                false ->
                erlang:put({local, ?MODULE, 'N67813', image}, 'SwtMutableImage':new((erlang:get({OriginalMutableImage, '$class'})):getName(OriginalMutableImage), 'PostLoadSwtMutableImageProcessor':new(OriginalMutableImage)))
            end;
            false ->
            OriginalImmutableImage = erlang:get({local, ?MODULE, 'N67813', originalImage2}),
            case ((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67813', imageData2}, (fun(Target_N68547) -> (erlang:get({Target_N68547, '$class'})):getImageData(Target_N68547) end)(erlang:get({OriginalImmutableImage, image}))),
                case ((Width > 0) andalso (Height > 0)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67813', imageData}, (fun(Target_N68786) -> (erlang:get({Target_N68786, '$class'})):scaledTo(Target_N68786, Width, Height) end)(erlang:get({local, ?MODULE, 'N67813', imageData2}))),
                    erlang:put({local, ?MODULE, 'N67813', image}, 'SwtImmutableImage':new((erlang:get({OriginalImage, '$class'})):getName(OriginalImage), 'SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N67813', imageData}))));
                    false ->
                    (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):putF(Target_N68637, erlang:get({This, 'UNABLE_pImageCopyUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageCopyUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N67813', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
                end;
                false ->
                erlang:put({local, ?MODULE, 'N67813', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
            end
        end,
        erlang:put({local, ?MODULE, 'N67813', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, 'openGLUtil_pImageCopyUtil'}), erlang:get({local, ?MODULE, 'N67813', image}))),
        erlang:get({local, ?MODULE, 'N67813', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage2(This, OriginalImage, Width, Height, Mutable) when is_integer(Width), is_integer(Height), is_boolean(Mutable) ->
        try
        OriginalImage2 = OriginalImage,
        case (not (fun(Target_N69605) -> (erlang:get({Target_N69605, '$class'})):isFeature(Target_N69605, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageCopyUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageCopyUtil'}))) of
            true ->
            (fun(Target_N69655) -> (erlang:get({Target_N69655, '$class'})):putF(Target_N69655, erlang:get({This, 'NO_COPY_pImageCopyUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageCopyUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N69554', image}, undefined),
        case (fun(Target_N69760) -> (erlang:get({Target_N69760, '$class'})):isFeature(Target_N69760, erlang:get({erlang:get({This, 'openGLFeatureFactory_pImageCopyUtil'}), 'OPENGL'})) end)(erlang:get({This, 'features_pImageCopyUtil'})) of
            true ->
            DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                erlang:put({local, ?MODULE, 'N69554', openGLESImage}, 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage)),
                erlang:put({local, ?MODULE, 'N69554', openGLESImageProperties}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageProperties})),
                OpenGLWidth = (fun(Target_N72143) -> (erlang:get({Target_N72143, '$class'})):getWidth(Target_N72143) end)(erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLBitmap})),
                OpenGLHeight = (fun(Target_N72201) -> (erlang:get({Target_N72201, '$class'})):getHeight(Target_N72201) end)(erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLBitmap})),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2}, (((float(Width)) / float(OpenGLWidth)))),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2}, (((float(Height)) / float(OpenGLHeight)))),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}) * 0.75)),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}) * 0.75)),
                case (((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) rem 2) =/= 0) of
                    true ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2}) + (1.0 / float(OpenGLWidth)))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2}) + (1.0 / float(OpenGLHeight))));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69554', image}, 'SwtOpenGLESImageBridge':asImage(erlang:get({local, ?MODULE, 'N69554', openGLESImage})));
                false ->
                erlang:put({local, ?MODULE, 'N69554', image}, OriginalImage),
                erlang:put({local, ?MODULE, 'N69554', openGLESImage}, 'SwtOpenGLESImageBridge':getOpenGLESImage('SwtOpenGLESImageBridge':addImage(erlang:get({This, 'openGLUtil_pImageCopyUtil'}), erlang:get({local, ?MODULE, 'N69554', image})))),
                erlang:put({local, ?MODULE, 'N69554', openGLESImageProperties}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageProperties})),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2}, float((((float(Width)) / (fun(Target_N70987) -> (erlang:get({Target_N70987, '$class'})):getWidth(Target_N70987) end)(erlang:get({local, ?MODULE, 'N69554', openGLESImage})))))),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2}, float((((float(Height)) / (fun(Target_N71086) -> (erlang:get({Target_N71086, '$class'})):getHeight(Target_N71086) end)(erlang:get({local, ?MODULE, 'N69554', openGLESImage})))))),
                erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY2})),
                case (fun(Target_N71115) -> (erlang:get({Target_N71115, '$class'})):startsWith(Target_N71115, erlang:get({This, 'INFORMATION_pImageCopyUtil'})) end)((fun(Target_N71122) -> (erlang:get({Target_N71122, '$class'})):getName(Target_N71122) end)(erlang:get({local, ?MODULE, 'N69554', image}))) of
                    true ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageTranslate}, 'OpenGLESDeviceImageTranslate':new()),
                    erlang:put({local, ?MODULE, 'N69554', openGLESDeviceImageTranslate}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageTranslate})),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESDeviceImageTranslate}), translateX}, allbinary_java:divide(((erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton) / 1.4), erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESDeviceImageTranslate}), translateY}, allbinary_java:divide(allbinary_java:divide((erlang:get({DisplayInfoSingleton, '$class'})):getLastHeight(DisplayInfoSingleton), 4), erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}) * 0.25)),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}) * 0.25));
                    false ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}) * 0.75)),
                    erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}) * 0.75)),
                    case (fun(Target_N71265) -> (erlang:get({Target_N71265, '$class'})):startsWith(Target_N71265, erlang:get({This, 'LEADERBOARD_pImageCopyUtil'})) end)((fun(Target_N71272) -> (erlang:get({Target_N71272, '$class'})):getName(Target_N71272) end)(erlang:get({local, ?MODULE, 'N69554', image}))) of
                        true ->
                        erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageTranslate}, 'OpenGLESDeviceImageTranslate':new()),
                        erlang:put({local, ?MODULE, 'N69554', openGLESDeviceImageTranslate}, erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImage}), openGLESImageTranslate})),
                        erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESDeviceImageTranslate}), translateX}, allbinary_java:divide(allbinary_java:divide((-(erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton)), 40), erlang:get({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX})));
                        false -> ok
                    end,
                    case (fun(Target_N71493) -> (erlang:get({Target_N71493, '$class'})):startsWith(Target_N71493, erlang:get({This, 'LEADERBOARD_pImageCopyUtil'})) end)((fun(Target_N71500) -> (erlang:get({Target_N71500, '$class'})):getName(Target_N71500) end)(erlang:get({local, ?MODULE, 'N69554', image}))) of
                        true ->
                        ok;
                        false ->
                        erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleX}, 1.0),
                        erlang:put({erlang:get({local, ?MODULE, 'N69554', openGLESImageProperties}), scaleY}, 1.0)
                    end
                end,
                erlang:put({local, ?MODULE, 'N69554', image}, 'SwtOpenGLESImageBridge':asImage(erlang:get({local, ?MODULE, 'N69554', openGLESImage})))
            end;
            false ->
            case ((erlang:get({OriginalImage2, '$class'})):isMutable(OriginalImage2) andalso Mutable) of
                true ->
                OriginalMutableImage = OriginalImage2,
                case ((erlang:get({OriginalMutableImage, '$class'})):getImage(OriginalMutableImage) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69554', imageData2}, (fun(Target_N70405) -> (erlang:get({Target_N70405, '$class'})):getImageData(Target_N70405) end)(erlang:get({OriginalMutableImage, image}))),
                    erlang:put({local, ?MODULE, 'N69554', imageData}, (fun(Target_N70463) -> (erlang:get({Target_N70463, '$class'})):scaledTo(Target_N70463, Width, Height) end)(erlang:get({local, ?MODULE, 'N69554', imageData2}))),
                    erlang:put({local, ?MODULE, 'N69554', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N69554', imageData}))));
                    false ->
                    erlang:put({local, ?MODULE, 'N69554', image}, 'SwtMutableImage':new((erlang:get({OriginalMutableImage, '$class'})):getName(OriginalMutableImage), 'PostLoadSwtMutableImageProcessor':new(OriginalMutableImage)))
                end;
                false ->
                OriginalImmutableImage = OriginalImage2,
                case ((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69554', imageData2}, (fun(Target_N70025) -> (erlang:get({Target_N70025, '$class'})):getImageData(Target_N70025) end)(erlang:get({OriginalImmutableImage, image}))),
                    erlang:put({local, ?MODULE, 'N69554', imageData}, (fun(Target_N70083) -> (erlang:get({Target_N70083, '$class'})):scaledTo(Target_N70083, Width, Height) end)(erlang:get({local, ?MODULE, 'N69554', imageData2}))),
                    erlang:put({local, ?MODULE, 'N69554', image}, 'SwtImmutableImage':new((erlang:get({OriginalImage, '$class'})):getName(OriginalImage), 'SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N69554', imageData}))));
                    false ->
                    erlang:put({local, ?MODULE, 'N69554', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
                end
            end,
            erlang:put({local, ?MODULE, 'N69554', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, 'openGLUtil_pImageCopyUtil'}), erlang:get({local, ?MODULE, 'N69554', image})))
        end,
        erlang:get({local, ?MODULE, 'N69554', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageScale(This, OriginalImage, CanvasScale, Resize) when is_number(CanvasScale), is_boolean(Resize) ->
        try
        case (not (fun(Target_N72847) -> (erlang:get({Target_N72847, '$class'})):isFeature(Target_N72847, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageCopyUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageCopyUtil'}))) of
            true ->
            (fun(Target_N72897) -> (erlang:get({Target_N72897, '$class'})):putF(Target_N72897, erlang:get({This, 'NO_COPY_pImageCopyUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageCopyUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N72832', newWidth}, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * CanvasScale)))),
        erlang:put({local, ?MODULE, 'N72832', newHeight}, trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * CanvasScale)))),
        case Resize of
            true ->
            case (erlang:get({local, ?MODULE, 'N72832', newWidth}) < erlang:get({local, ?MODULE, 'N72832', newHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N72832', newWidth}, erlang:get({local, ?MODULE, 'N72832', newHeight}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N72832', newHeight}) < erlang:get({local, ?MODULE, 'N72832', newWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N72832', newHeight}, erlang:get({local, ?MODULE, 'N72832', newWidth}));
                false -> ok
            end;
            false -> ok
        end,
        Image = (erlang:get({This, '$class'})):createImageWH(This, OriginalImage, erlang:get({local, ?MODULE, 'N72832', newWidth}), erlang:get({local, ?MODULE, 'N72832', newHeight}), true),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N72832', originalImageData}, (fun(Target_N74503) -> (erlang:get({Target_N74503, '$class'})):getImageData(Target_N74503) end)(((erlang:get({OriginalImage, '$class'})):getImage(OriginalImage)))),
            MutableImage2 = Image,
            erlang:put({local, ?MODULE, 'N72832', halfWidthDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72832', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72832', halfHeightDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72832', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72832', originalPixelArray}, array:new(((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72832', newPixelArray}, array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72832', width}, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)),
            erlang:put({local, ?MODULE, 'N72832', height}, (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)),
            lists:foreach(fun(I) ->
                begin erlang:erase({'$out_array', 'getPixels', 5, 4}), erlang:put({'$out_array_taking', 'getPixels', 5, 4}, true), OutArrayCall_N75066 = (fun(Target_N75066) -> (erlang:get({Target_N75066, '$class'})):getPixels(Target_N75066, 0, I, erlang:get({local, ?MODULE, 'N72832', width}), erlang:get({local, ?MODULE, 'N72832', originalPixelArray}), ((I * erlang:get({local, ?MODULE, 'N72832', width})))) end)(erlang:get({local, ?MODULE, 'N72832', originalImageData})), erlang:erase({'$out_array_taking', 'getPixels', 5, 4}), case erlang:erase({'$out_array', 'getPixels', 5, 4}) of undefined -> ok; OutArray_N75103 -> erlang:put({local, ?MODULE, 'N72832', originalPixelArray}, OutArray_N75103) end, OutArrayCall_N75066 end
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N72832', height}) - 1)),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N72832', newPixelArray}, array:set((Index + ((Index2 * erlang:get({local, ?MODULE, 'N72832', width})))), array:get((((Index - erlang:get({local, ?MODULE, 'N72832', halfWidthDelta}))) + ((((Index2 - erlang:get({local, ?MODULE, 'N72832', halfHeightDelta}))) * erlang:get({local, ?MODULE, 'N72832', width})))), erlang:get({local, ?MODULE, 'N72832', originalPixelArray})), erlang:get({local, ?MODULE, 'N72832', newPixelArray})))
                end, allbinary_java:seq(erlang:get({local, ?MODULE, 'N72832', halfHeightDelta}), erlang:get({local, ?MODULE, 'N72832', height}) - 1))
            end, allbinary_java:seq(erlang:get({local, ?MODULE, 'N72832', halfWidthDelta}), erlang:get({local, ?MODULE, 'N72832', width}) - 1)),
            begin erlang:erase({'$out_array', 'setPixels', 5, 4}), erlang:put({'$out_array_taking', 'setPixels', 5, 4}, true), OutArrayCall_N75507 = (fun(Target_N75507) -> (erlang:get({Target_N75507, '$class'})):setPixels(Target_N75507, 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), erlang:get({local, ?MODULE, 'N72832', newPixelArray}), 0) end)((fun(Target_N75514) -> (erlang:get({Target_N75514, '$class'})):getImageData(Target_N75514) end)(((erlang:get({MutableImage2, '$class'})):getImage(MutableImage2)))), erlang:erase({'$out_array_taking', 'setPixels', 5, 4}), case erlang:erase({'$out_array', 'setPixels', 5, 4}) of undefined -> ok; OutArray_N75612 -> erlang:put({local, ?MODULE, 'N72832', newPixelArray}, OutArray_N75612) end, OutArrayCall_N75507 end,
            throw({'$return', Image});
            false ->
            OriginalImmutableImage = Image,
            erlang:put({local, ?MODULE, 'N72832', originalImageData}, (fun(Target_N73403) -> (erlang:get({Target_N73403, '$class'})):getImageData(Target_N73403) end)(((erlang:get({OriginalImage, '$class'})):getImage(OriginalImage)))),
            erlang:put({local, ?MODULE, 'N72832', halfWidthDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72832', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72832', halfHeightDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72832', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72832', originalPixelArray}, array:new(((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72832', newPixelArray}, array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72832', width}, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)),
            erlang:put({local, ?MODULE, 'N72832', height}, (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)),
            lists:foreach(fun(I) ->
                begin erlang:erase({'$out_array', 'getPixels', 5, 4}), erlang:put({'$out_array_taking', 'getPixels', 5, 4}, true), OutArrayCall_N73912 = (fun(Target_N73912) -> (erlang:get({Target_N73912, '$class'})):getPixels(Target_N73912, 0, I, erlang:get({local, ?MODULE, 'N72832', width}), erlang:get({local, ?MODULE, 'N72832', originalPixelArray}), ((I * erlang:get({local, ?MODULE, 'N72832', width})))) end)(erlang:get({local, ?MODULE, 'N72832', originalImageData})), erlang:erase({'$out_array_taking', 'getPixels', 5, 4}), case erlang:erase({'$out_array', 'getPixels', 5, 4}) of undefined -> ok; OutArray_N73949 -> erlang:put({local, ?MODULE, 'N72832', originalPixelArray}, OutArray_N73949) end, OutArrayCall_N73912 end
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N72832', height}) - 1)),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N72832', newPixelArray}, array:set((Index + ((Index2 * erlang:get({local, ?MODULE, 'N72832', width})))), array:get((((Index - erlang:get({local, ?MODULE, 'N72832', halfWidthDelta}))) + ((((Index2 - erlang:get({local, ?MODULE, 'N72832', halfHeightDelta}))) * erlang:get({local, ?MODULE, 'N72832', width})))), erlang:get({local, ?MODULE, 'N72832', originalPixelArray})), erlang:get({local, ?MODULE, 'N72832', newPixelArray})))
                end, allbinary_java:seq(erlang:get({local, ?MODULE, 'N72832', halfHeightDelta}), erlang:get({local, ?MODULE, 'N72832', height}) - 1))
            end, allbinary_java:seq(erlang:get({local, ?MODULE, 'N72832', halfWidthDelta}), erlang:get({local, ?MODULE, 'N72832', width}) - 1)),
            begin erlang:erase({'$out_array', 'setPixels', 5, 4}), erlang:put({'$out_array_taking', 'setPixels', 5, 4}, true), OutArrayCall_N74353 = (fun(Target_N74353) -> (erlang:get({Target_N74353, '$class'})):setPixels(Target_N74353, 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), erlang:get({local, ?MODULE, 'N72832', newPixelArray}), 0) end)((fun(Target_N74360) -> (erlang:get({Target_N74360, '$class'})):getImageData(Target_N74360) end)(((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage)))), erlang:erase({'$out_array_taking', 'setPixels', 5, 4}), case erlang:erase({'$out_array', 'setPixels', 5, 4}) of undefined -> ok; OutArray_N74458 -> erlang:put({local, ?MODULE, 'N72832', newPixelArray}, OutArray_N74458) end, OutArrayCall_N74353 end,
            throw({'$return', Image})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

