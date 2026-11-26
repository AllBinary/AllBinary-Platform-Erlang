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
% import javax.microedition.lcdui.Image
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
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, gameFeatureFactory}, 'GameFeatureFactory':getInstance()),
    erlang:put({This, features}, 'Features':getInstance()),
    erlang:put({This, openGLFeatureFactory}, 'OpenGLFeatureFactory':getInstance()),
    erlang:put({This, openGLUtil}, 'OpenGLUtil':getInstance()),
    erlang:put({This, openGLESImageExclusionUtil}, 'OpenGLESImageExclusionUtil':getInstance()),
    erlang:put({This, 'NO_COPY'}, "SWT should not copy images after initial loading as the alpha is not honored"),
    erlang:put({This, 'UNABLE'}, "Unable to scale image without dimensions"),
    erlang:put({This, 'INFORMATION'}, "about_"),
    erlang:put({This, 'LEADERBOARD'}, "leaderboard"),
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
        case (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):isFeature(Target_N66708, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            erlang:put({local, ?MODULE, 'N66697', image}, OriginalImage),
            erlang:put({local, ?MODULE, 'N66697', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, openGLUtil}), erlang:get({local, ?MODULE, 'N66697', image}))),
            throw({'$return', erlang:get({local, ?MODULE, 'N66697', image})});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):createImage(This, OriginalImage)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage(This, OriginalImage) ->
        try
        case (not (fun(Target_N66967) -> (erlang:get({Target_N66967, '$class'})):isFeature(Target_N66967, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):putF(Target_N67017, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66952', originalImage2}, OriginalImage),
        case (fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):isFeature(Target_N67126, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage),
                erlang:put({local, ?MODULE, 'N66952', originalImage2}, 'SwtOpenGLESImageBridge':getBitmapImage(OpenGLESImage));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66952', image}, undefined),
        case (fun(Target_N67369) -> (erlang:get({Target_N67369, '$class'})):isMutable(Target_N67369) end)(erlang:get({local, ?MODULE, 'N66952', originalImage2})) of
            true ->
            OriginalMutableImage = erlang:get({local, ?MODULE, 'N66952', originalImage2}),
            erlang:put({local, ?MODULE, 'N66952', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage((fun(Target_N67629) -> (erlang:get({Target_N67629, '$class'})):getImageData(Target_N67629) end)(erlang:get({OriginalMutableImage, image})))));
            false ->
            OriginalImmutableImage = erlang:get({local, ?MODULE, 'N66952', originalImage2}),
            erlang:put({local, ?MODULE, 'N66952', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage((fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):getImageData(Target_N67489) end)(erlang:get({OriginalImmutableImage, image})))))
        end,
        erlang:put({local, ?MODULE, 'N66952', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, openGLUtil}), erlang:get({local, ?MODULE, 'N66952', image}))),
        erlang:get({local, ?MODULE, 'N66952', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageWH(This, OriginalImage, Width, Height, Mutable) when is_integer(Width), is_integer(Height), is_boolean(Mutable) ->
        try
        erlang:put({local, ?MODULE, 'N67805', originalImage2}, OriginalImage),
        case (not (fun(Target_N67855) -> (erlang:get({Target_N67855, '$class'})):isFeature(Target_N67855, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):putF(Target_N67905, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        case (fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):isFeature(Target_N67979, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            case 'SwtOpenGLESImageBridge':isCustomScaling(erlang:get({This, openGLESImageExclusionUtil}), OriginalImage) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):createImage2(This, OriginalImage, Width, Height, Mutable)});
                false -> ok
            end,
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage),
                erlang:put({local, ?MODULE, 'N67805', originalImage2}, 'SwtOpenGLESImageBridge':getBitmapImage(OpenGLESImage));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67805', image}, undefined),
        case ((fun(Target_N68325) -> (erlang:get({Target_N68325, '$class'})):isMutable(Target_N68325) end)(erlang:get({local, ?MODULE, 'N67805', originalImage2})) andalso Mutable) of
            true ->
            OriginalMutableImage = erlang:get({local, ?MODULE, 'N67805', originalImage2}),
            case ((erlang:get({OriginalMutableImage, '$class'})):getImage(OriginalMutableImage) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67805', imageData2}, (fun(Target_N69101) -> (erlang:get({Target_N69101, '$class'})):getImageData(Target_N69101) end)(erlang:get({OriginalMutableImage, image}))),
                erlang:put({local, ?MODULE, 'N67805', imageData}, (fun(Target_N69159) -> (erlang:get({Target_N69159, '$class'})):scaledTo(Target_N69159, Width, Height) end)(erlang:get({local, ?MODULE, 'N67805', imageData2}))),
                erlang:put({local, ?MODULE, 'N67805', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N67805', imageData}))));
                false ->
                erlang:put({local, ?MODULE, 'N67805', image}, 'SwtMutableImage':new((erlang:get({OriginalMutableImage, '$class'})):getName(OriginalMutableImage), 'PostLoadSwtMutableImageProcessor':new(OriginalMutableImage)))
            end;
            false ->
            OriginalImmutableImage = erlang:get({local, ?MODULE, 'N67805', originalImage2}),
            case ((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67805', imageData2}, (fun(Target_N68537) -> (erlang:get({Target_N68537, '$class'})):getImageData(Target_N68537) end)(erlang:get({OriginalImmutableImage, image}))),
                case ((Width > 0) andalso (Height > 0)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67805', imageData}, (fun(Target_N68776) -> (erlang:get({Target_N68776, '$class'})):scaledTo(Target_N68776, Width, Height) end)(erlang:get({local, ?MODULE, 'N67805', imageData2}))),
                    erlang:put({local, ?MODULE, 'N67805', image}, 'SwtImmutableImage':new((erlang:get({OriginalImage, '$class'})):getName(OriginalImage), 'SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N67805', imageData}))));
                    false ->
                    (fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):putF(Target_N68627, erlang:get({This, 'UNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N67805', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
                end;
                false ->
                erlang:put({local, ?MODULE, 'N67805', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
            end
        end,
        erlang:put({local, ?MODULE, 'N67805', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, openGLUtil}), erlang:get({local, ?MODULE, 'N67805', image}))),
        erlang:get({local, ?MODULE, 'N67805', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImage2(This, OriginalImage, Width, Height, Mutable) when is_integer(Width), is_integer(Height), is_boolean(Mutable) ->
        try
        OriginalImage2 = OriginalImage,
        case (not (fun(Target_N69592) -> (erlang:get({Target_N69592, '$class'})):isFeature(Target_N69592, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N69642) -> (erlang:get({Target_N69642, '$class'})):putF(Target_N69642, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N69542', image}, undefined),
        case (fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):isFeature(Target_N69746, erlang:get({erlang:get({This, openGLFeatureFactory}), 'OPENGL'})) end)(erlang:get({This, features})) of
            true ->
            DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
            case ((erlang:get({OriginalImage, '$class'})):getType(OriginalImage) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                erlang:put({local, ?MODULE, 'N69542', openGLESImage}, 'SwtOpenGLESImageBridge':getOpenGLESImage(OriginalImage)),
                erlang:put({local, ?MODULE, 'N69542', openGLESImageProperties}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageProperties})),
                OpenGLWidth = (fun(Target_N72129) -> (erlang:get({Target_N72129, '$class'})):getWidth(Target_N72129) end)(erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLBitmap})),
                OpenGLHeight = (fun(Target_N72187) -> (erlang:get({Target_N72187, '$class'})):getHeight(Target_N72187) end)(erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLBitmap})),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2}, (((float(Width)) / float(OpenGLWidth)))),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2}, (((float(Height)) / float(OpenGLHeight)))),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}) * 0.75)),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}) * 0.75)),
                case (((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) rem 2) =/= 0) of
                    true ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2}) + (1.0 / float(OpenGLWidth)))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2}) + (1.0 / float(OpenGLHeight))));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69542', image}, 'SwtOpenGLESImageBridge':asImage(erlang:get({local, ?MODULE, 'N69542', openGLESImage})));
                false ->
                erlang:put({local, ?MODULE, 'N69542', image}, OriginalImage),
                erlang:put({local, ?MODULE, 'N69542', openGLESImage}, 'SwtOpenGLESImageBridge':getOpenGLESImage('SwtOpenGLESImageBridge':addImage(erlang:get({This, openGLUtil}), erlang:get({local, ?MODULE, 'N69542', image})))),
                erlang:put({local, ?MODULE, 'N69542', openGLESImageProperties}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageProperties})),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2}, float((((float(Width)) / (fun(Target_N70973) -> (erlang:get({Target_N70973, '$class'})):getWidth(Target_N70973) end)(erlang:get({local, ?MODULE, 'N69542', openGLESImage})))))),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX2})),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2}, float((((float(Height)) / (fun(Target_N71072) -> (erlang:get({Target_N71072, '$class'})):getHeight(Target_N71072) end)(erlang:get({local, ?MODULE, 'N69542', openGLESImage})))))),
                erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY2})),
                case (fun(Target_N71101) -> (erlang:get({Target_N71101, '$class'})):startsWith(Target_N71101, erlang:get({This, 'INFORMATION'})) end)((fun(Target_N71108) -> (erlang:get({Target_N71108, '$class'})):getName(Target_N71108) end)(erlang:get({local, ?MODULE, 'N69542', image}))) of
                    true ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageTranslate}, 'OpenGLESDeviceImageTranslate':new()),
                    erlang:put({local, ?MODULE, 'N69542', openGLESDeviceImageTranslate}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageTranslate})),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESDeviceImageTranslate}), translateX}, allbinary_java:divide(((erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton) / 1.4), erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESDeviceImageTranslate}), translateY}, allbinary_java:divide(allbinary_java:divide((erlang:get({DisplayInfoSingleton, '$class'})):getLastHeight(DisplayInfoSingleton), 4), erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}))),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}) * 0.25)),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}) * 0.25));
                    false ->
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}) * 0.75)),
                    erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, (erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}) * 0.75)),
                    case (fun(Target_N71251) -> (erlang:get({Target_N71251, '$class'})):startsWith(Target_N71251, erlang:get({This, 'LEADERBOARD'})) end)((fun(Target_N71258) -> (erlang:get({Target_N71258, '$class'})):getName(Target_N71258) end)(erlang:get({local, ?MODULE, 'N69542', image}))) of
                        true ->
                        erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageTranslate}, 'OpenGLESDeviceImageTranslate':new()),
                        erlang:put({local, ?MODULE, 'N69542', openGLESDeviceImageTranslate}, erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImage}), openGLESImageTranslate})),
                        erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESDeviceImageTranslate}), translateX}, allbinary_java:divide(allbinary_java:divide((-(erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton)), 40), erlang:get({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX})));
                        false -> ok
                    end,
                    case (fun(Target_N71479) -> (erlang:get({Target_N71479, '$class'})):startsWith(Target_N71479, erlang:get({This, 'LEADERBOARD'})) end)((fun(Target_N71486) -> (erlang:get({Target_N71486, '$class'})):getName(Target_N71486) end)(erlang:get({local, ?MODULE, 'N69542', image}))) of
                        true ->
                        ok;
                        false ->
                        erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleX}, 1.0),
                        erlang:put({erlang:get({local, ?MODULE, 'N69542', openGLESImageProperties}), scaleY}, 1.0)
                    end
                end,
                erlang:put({local, ?MODULE, 'N69542', image}, 'SwtOpenGLESImageBridge':asImage(erlang:get({local, ?MODULE, 'N69542', openGLESImage})))
            end;
            false ->
            case ((erlang:get({OriginalImage2, '$class'})):isMutable(OriginalImage2) andalso Mutable) of
                true ->
                OriginalMutableImage = OriginalImage2,
                case ((erlang:get({OriginalMutableImage, '$class'})):getImage(OriginalMutableImage) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69542', imageData2}, (fun(Target_N70391) -> (erlang:get({Target_N70391, '$class'})):getImageData(Target_N70391) end)(erlang:get({OriginalMutableImage, image}))),
                    erlang:put({local, ?MODULE, 'N69542', imageData}, (fun(Target_N70449) -> (erlang:get({Target_N70449, '$class'})):scaledTo(Target_N70449, Width, Height) end)(erlang:get({local, ?MODULE, 'N69542', imageData2}))),
                    erlang:put({local, ?MODULE, 'N69542', image}, 'SwtMutableImage':new('SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N69542', imageData}))));
                    false ->
                    erlang:put({local, ?MODULE, 'N69542', image}, 'SwtMutableImage':new((erlang:get({OriginalMutableImage, '$class'})):getName(OriginalMutableImage), 'PostLoadSwtMutableImageProcessor':new(OriginalMutableImage)))
                end;
                false ->
                OriginalImmutableImage = OriginalImage2,
                case ((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69542', imageData2}, (fun(Target_N70011) -> (erlang:get({Target_N70011, '$class'})):getImageData(Target_N70011) end)(erlang:get({OriginalImmutableImage, image}))),
                    erlang:put({local, ?MODULE, 'N69542', imageData}, (fun(Target_N70069) -> (erlang:get({Target_N70069, '$class'})):scaledTo(Target_N70069, Width, Height) end)(erlang:get({local, ?MODULE, 'N69542', imageData2}))),
                    erlang:put({local, ?MODULE, 'N69542', image}, 'SwtImmutableImage':new((erlang:get({OriginalImage, '$class'})):getName(OriginalImage), 'SwtDeviceComponent':createImage(erlang:get({local, ?MODULE, 'N69542', imageData}))));
                    false ->
                    erlang:put({local, ?MODULE, 'N69542', image}, 'SwtImmutableImage':new((erlang:get({OriginalImmutableImage, '$class'})):getName(OriginalImmutableImage), 'PostLoadSwtImmutableImageProcessor':new(OriginalImmutableImage)))
                end
            end,
            erlang:put({local, ?MODULE, 'N69542', image}, 'SwtOpenGLESImageBridge':addImage(erlang:get({This, openGLUtil}), erlang:get({local, ?MODULE, 'N69542', image})))
        end,
        erlang:get({local, ?MODULE, 'N69542', image})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createImageScale(This, OriginalImage, CanvasScale, Resize) when is_number(CanvasScale), is_boolean(Resize) ->
        try
        case (not (fun(Target_N72831) -> (erlang:get({Target_N72831, '$class'})):isFeature(Target_N72831, erlang:get({erlang:get({This, gameFeatureFactory}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, features}))) of
            true ->
            (fun(Target_N72881) -> (erlang:get({Target_N72881, '$class'})):putF(Target_N72881, erlang:get({This, 'NO_COPY'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N72816', newWidth}, trunc((((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * CanvasScale)))),
        erlang:put({local, ?MODULE, 'N72816', newHeight}, trunc((((erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage) * CanvasScale)))),
        case Resize of
            true ->
            case (erlang:get({local, ?MODULE, 'N72816', newWidth}) < erlang:get({local, ?MODULE, 'N72816', newHeight})) of
                true ->
                erlang:put({local, ?MODULE, 'N72816', newWidth}, erlang:get({local, ?MODULE, 'N72816', newHeight}));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N72816', newHeight}) < erlang:get({local, ?MODULE, 'N72816', newWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N72816', newHeight}, erlang:get({local, ?MODULE, 'N72816', newWidth}));
                false -> ok
            end;
            false -> ok
        end,
        Image = (erlang:get({This, '$class'})):createImageWH(This, OriginalImage, erlang:get({local, ?MODULE, 'N72816', newWidth}), erlang:get({local, ?MODULE, 'N72816', newHeight}), true),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N72816', originalImageData}, (fun(Target_N74486) -> (erlang:get({Target_N74486, '$class'})):getImageData(Target_N74486) end)(((erlang:get({OriginalImage, '$class'})):getImage(OriginalImage)))),
            MutableImage2 = Image,
            erlang:put({local, ?MODULE, 'N72816', halfWidthDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72816', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72816', halfHeightDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72816', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72816', originalPixelArray}, array:new(((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72816', newPixelArray}, array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72816', width}, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)),
            erlang:put({local, ?MODULE, 'N72816', height}, (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)),
            lists:foreach(fun(I) ->
                (fun(Target_N75049) -> (erlang:get({Target_N75049, '$class'})):getPixels(Target_N75049, 0, I, erlang:get({local, ?MODULE, 'N72816', width}), erlang:get({local, ?MODULE, 'N72816', originalPixelArray}), ((I * erlang:get({local, ?MODULE, 'N72816', width})))) end)(erlang:get({local, ?MODULE, 'N72816', originalImageData}))
            end, lists:seq(0, erlang:get({local, ?MODULE, 'N72816', height}) - 1)),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N72816', newPixelArray}, array:set((Index + ((Index2 * erlang:get({local, ?MODULE, 'N72816', width})))), array:get((((Index - erlang:get({local, ?MODULE, 'N72816', halfWidthDelta}))) + ((((Index2 - erlang:get({local, ?MODULE, 'N72816', halfHeightDelta}))) * erlang:get({local, ?MODULE, 'N72816', width})))), erlang:get({local, ?MODULE, 'N72816', originalPixelArray})), erlang:get({local, ?MODULE, 'N72816', newPixelArray})))
                end, lists:seq(erlang:get({local, ?MODULE, 'N72816', halfHeightDelta}), erlang:get({local, ?MODULE, 'N72816', height}) - 1))
            end, lists:seq(erlang:get({local, ?MODULE, 'N72816', halfWidthDelta}), erlang:get({local, ?MODULE, 'N72816', width}) - 1)),
            (fun(Target_N75490) -> (erlang:get({Target_N75490, '$class'})):setPixels(Target_N75490, 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), erlang:get({local, ?MODULE, 'N72816', newPixelArray}), 0) end)((fun(Target_N75497) -> (erlang:get({Target_N75497, '$class'})):getImageData(Target_N75497) end)(((erlang:get({MutableImage2, '$class'})):getImage(MutableImage2)))),
            throw({'$return', Image});
            false ->
            OriginalImmutableImage = Image,
            erlang:put({local, ?MODULE, 'N72816', originalImageData}, (fun(Target_N73386) -> (erlang:get({Target_N73386, '$class'})):getImageData(Target_N73386) end)(((erlang:get({OriginalImage, '$class'})):getImage(OriginalImage)))),
            erlang:put({local, ?MODULE, 'N72816', halfWidthDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72816', newWidth}) - (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72816', halfHeightDelta}, allbinary_java:divide(((erlang:get({local, ?MODULE, 'N72816', newHeight}) - (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage))), 2)),
            erlang:put({local, ?MODULE, 'N72816', originalPixelArray}, array:new(((erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage) * (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72816', newPixelArray}, array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
            erlang:put({local, ?MODULE, 'N72816', width}, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)),
            erlang:put({local, ?MODULE, 'N72816', height}, (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)),
            lists:foreach(fun(I) ->
                (fun(Target_N73895) -> (erlang:get({Target_N73895, '$class'})):getPixels(Target_N73895, 0, I, erlang:get({local, ?MODULE, 'N72816', width}), erlang:get({local, ?MODULE, 'N72816', originalPixelArray}), ((I * erlang:get({local, ?MODULE, 'N72816', width})))) end)(erlang:get({local, ?MODULE, 'N72816', originalImageData}))
            end, lists:seq(0, erlang:get({local, ?MODULE, 'N72816', height}) - 1)),
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N72816', newPixelArray}, array:set((Index + ((Index2 * erlang:get({local, ?MODULE, 'N72816', width})))), array:get((((Index - erlang:get({local, ?MODULE, 'N72816', halfWidthDelta}))) + ((((Index2 - erlang:get({local, ?MODULE, 'N72816', halfHeightDelta}))) * erlang:get({local, ?MODULE, 'N72816', width})))), erlang:get({local, ?MODULE, 'N72816', originalPixelArray})), erlang:get({local, ?MODULE, 'N72816', newPixelArray})))
                end, lists:seq(erlang:get({local, ?MODULE, 'N72816', halfHeightDelta}), erlang:get({local, ?MODULE, 'N72816', height}) - 1))
            end, lists:seq(erlang:get({local, ?MODULE, 'N72816', halfWidthDelta}), erlang:get({local, ?MODULE, 'N72816', width}) - 1)),
            (fun(Target_N74336) -> (erlang:get({Target_N74336, '$class'})):setPixels(Target_N74336, 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), erlang:get({local, ?MODULE, 'N72816', newPixelArray}), 0) end)((fun(Target_N74343) -> (erlang:get({Target_N74343, '$class'})):getImageData(Target_N74343) end)(((erlang:get({OriginalImmutableImage, '$class'})):getImage(OriginalImmutableImage)))),
            throw({'$return', Image})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

