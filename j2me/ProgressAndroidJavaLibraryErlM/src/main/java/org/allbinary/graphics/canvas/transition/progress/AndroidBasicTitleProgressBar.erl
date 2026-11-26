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
% package org.allbinary.graphics.canvas.transition.progress
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.NullImage
% import android.app.Activity
% import org.allbinary.AndroidUtil
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.image.PreResourceImageUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.java.exception.ExceptionUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.image.ImageAnimation
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.thread.ARunnable
% import org.allbinary.thread.NullRunnable

-module('AndroidBasicTitleProgressBar').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DisplayChangeEventListener
-allbinary_super(['ProgressCanvas']).
-allbinary_implements(['DisplayChangeEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProgressCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'RESOURCE'}, "ProgressImage"),
    erlang:put({?MODULE, background}, 0),
    ok.

init_fields(This) ->
    erlang:put({This, showTitleProgressBarRunnable}, 'NullRunnable':getInstance()),
    erlang:put({This, dismissTitleProgressBarRunnable}, 'NullRunnable':getInstance()),
    erlang:put({This, titleProgressDialogPortionSetProgressRunnable}, 'NullRunnable':getInstance()),
    erlang:put({This, titleProgressDialogSetProgressRunnable}, 'NullRunnable':getInstance()),
    erlang:put({This, midletActivity}, erlang:get(allbinary_java:static_key('AndroidUtil', 'NULL_ACTIVITY'))),
    erlang:put({This, portion}, 0),
    erlang:put({This, 'IMAGE'}, array:new(4, {default, undefined})),
    erlang:put({This, image}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    erlang:put({This, animation}, (fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):getInstance(Target_N66824, 0) end)('NullAnimationFactory':getFactoryInstance())),
    ok.


new(Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'ProgressCanvas':'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This),
        (fun(Target_N66958) -> (erlang:get({Target_N66958, '$class'})):addListenerInterface(Target_N66958, This) end)('DisplayChangeEventHandler':getInstance()),
        Size = array:size(erlang:get({This, 'IMAGE'})),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'IMAGE'}, array:set(Index, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), erlang:get({This, 'IMAGE'})))
        end, lists:seq(0, Size - 1)).

init(This) ->
        try
            case (erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background)) =/= 0) of
                true ->
                (fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):addResource(Target_N67277, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE')), erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background))) end)('ResourceUtil':getInstance()),
                'GameFeatureImageCacheFactory':init(),
                erlang:put({This, image}, (fun(Target_N67390) -> (erlang:get({Target_N67390, '$class'})):getWithKey(Target_N67390, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('ImageCacheFactory':getInstance()));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):put(Target_N67453, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

initActivity(This, Activity) ->
        try
            case (erlang:get({This, midletActivity}) =/= Activity) of
                true ->
                erlang:put({This, midletActivity}, Activity),
                erlang:put({This, showTitleProgressBarRunnable}, 'ShowTitleProgressBarRunnable':new(erlang:get({This, midletActivity}), This)),
                erlang:put({This, dismissTitleProgressBarRunnable}, 'DismissTitleProgressBarRunnable':new(erlang:get({This, midletActivity}), This)),
                erlang:put({This, titleProgressDialogSetProgressRunnable}, 'TitleProgressBarSetProgressRunnable':new(erlang:get({This, midletActivity}), This)),
                erlang:put({This, titleProgressDialogPortionSetProgressRunnable}, 'TitleProgressBarPortionSetProgressRunnable':new(erlang:get({This, midletActivity}), This)),
                (erlang:get({This, '$class'})):loadProgressImages(This);
                false -> ok
            end,
            (erlang:get({This, '$class'})):updateCurrent(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67884) -> (erlang:get({Target_N67884, '$class'})):put(Target_N67884, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

updateCurrent(This) ->
        try
            case (not (erlang:get({This, '$class'})):isBackground(This)) of
                true ->
                erlang:put({This, animation}, (fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):getInstance(Target_N68427, 0) end)('NullAnimationFactory':getFactoryInstance()));
                false ->
                case (erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background)) =/= 0) of
                true ->
                DisplayInfo = 'DisplayInfoSingleton':getInstance(),
                erlang:put({local, ?MODULE, 'N68015', currentImage}, undefined),
                case (erlang:get({DisplayInfo, '$class'})):isPortrait(DisplayInfo) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68015', currentImage}, (erlang:get({This, '$class'})):getImage(This, 0));
                    false ->
                    erlang:put({local, ?MODULE, 'N68015', currentImage}, (erlang:get({This, '$class'})):getImage(This, 2))
                end,
                case (erlang:get({local, ?MODULE, 'N68015', currentImage}) =:= undefined) of
                    true ->
                    erlang:put({This, animation}, (fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):getInstance(Target_N68365, 0) end)('NullAnimationFactory':getFactoryInstance()));
                    false ->
                    erlang:put({This, animation}, 'ImageAnimation':new(erlang:get({local, ?MODULE, 'N68015', currentImage}), 'AnimationBehavior':getInstance()))
                end;
                false -> ok
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68478) -> (erlang:get({Target_N68478, '$class'})):put(Target_N68478, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (erlang:get({This, '$class'})):loadProgressImages(This),
            (erlang:get({This, '$class'})):updateCurrent(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68756) -> (erlang:get({Target_N68756, '$class'})):putF(Target_N68756, (erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}) + (fun(Target_N68799) -> (erlang:get({Target_N68799, '$class'})):getStackTrace(Target_N68799, E) end)('ExceptionUtil':getInstance())), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, animation}, (fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):getInstance(Target_N68878, 0) end)('NullAnimationFactory':getFactoryInstance()))
        end.

loadProgressImages(This) ->
        try
            DisplayInfo = 'DisplayInfoSingleton':getInstance(),
            LastWidth = (erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo),
            LastHeight = (erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo),
            case (erlang:get({DisplayInfo, '$class'})):isPortraitWH(DisplayInfo, LastWidth, LastHeight) of
                true ->
                (erlang:get({This, '$class'})):setImages(This, 0, LastWidth, LastHeight);
                false ->
                (erlang:get({This, '$class'})):setImages(This, 2, LastWidth, LastHeight)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69262) -> (erlang:get({Target_N69262, '$class'})):putF(Target_N69262, allbinary_java:string_concat(["IllegalArgumentException ", (fun(Target_N69290) -> (erlang:get({Target_N69290, '$class'})):getStackTrace(Target_N69290, E) end)('ExceptionUtil':getInstance())]), This, "loadProgressImages") end)(erlang:get({This, logUtil})),
            erlang:put({This, animation}, (fun(Target_N69354) -> (erlang:get({Target_N69354, '$class'})):getInstance(Target_N69354, 0) end)('NullAnimationFactory':getFactoryInstance()))
        end.

isInitialized(This) ->
        try
        case (erlang:get({This, midletActivity}) =/= erlang:get(allbinary_java:static_key('AndroidUtil', 'NULL_ACTIVITY'))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

start(This) ->
        try
            (fun(Target_N69712) -> (erlang:get({Target_N69712, '$class'})):putF(Target_N69712, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            'ProgressCanvas':start(This),
            (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):runOnUiThread(Target_N69794, erlang:get({This, showTitleProgressBarRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69843) -> (erlang:get({Target_N69843, '$class'})):put(Target_N69843, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

'end'(This) ->
        try
            (fun(Target_N69984) -> (erlang:get({Target_N69984, '$class'})):putF(Target_N69984, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N70051) -> (erlang:get({Target_N70051, '$class'})):runOnUiThread(Target_N70051, erlang:get({This, dismissTitleProgressBarRunnable})) end)(erlang:get({This, midletActivity})),
            'ProgressCanvas':'end'(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70115) -> (erlang:get({Target_N70115, '$class'})):put(Target_N70115, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

addEarlyPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addEarlyPortion(This, Value, Text, Index),
            case (erlang:get({This, midletActivity}) =/= erlang:get(allbinary_java:static_key('AndroidUtil', 'NULL_ACTIVITY'))) of
                true ->
                (fun(Target_N70370) -> (erlang:get({Target_N70370, '$class'})):runOnUiThread(Target_N70370, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70422) -> (erlang:get({Target_N70422, '$class'})):put(Target_N70422, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addEarlyPortion(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':addEarlyPortion(This, Argument1, Argument2, Argument3).

addPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addPortion(This, Value, Text, Index),
            (fun(Target_N70675) -> (erlang:get({Target_N70675, '$class'})):runOnUiThread(Target_N70675, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70724) -> (erlang:get({Target_N70724, '$class'})):put(Target_N70724, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addPortion(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':addPortion(This, Argument1, Argument2, Argument3).

addNormalPortion(This, Value, Text) when is_integer(Value), (is_list(Text) orelse Text =:= undefined) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addNormalPortion(This, Value, Text),
            (fun(Target_N70969) -> (erlang:get({Target_N70969, '$class'})):runOnUiThread(Target_N70969, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71018) -> (erlang:get({Target_N71018, '$class'})):put(Target_N71018, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addNormalPortion(This, Argument1, Argument2) ->
    'ProgressCanvas':addNormalPortion(This, Argument1, Argument2).

setValue(This, Value) when is_integer(Value) ->
        try
            'ProgressCanvas':setValue(This, Value),
            (fun(Target_N71210) -> (erlang:get({Target_N71210, '$class'})):runOnUiThread(Target_N71210, erlang:get({This, titleProgressDialogSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71259) -> (erlang:get({Target_N71259, '$class'})):put(Target_N71259, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setValue", E) end)(erlang:get({This, logUtil}))
        end;
setValue(This, Argument1) ->
    'ProgressCanvas':setValue(This, Argument1).

waitUntilDisplayed(This) ->
        ok.

% throws Exception
setImages(This, Index, LastWidth, LastHeight) when is_integer(Index), is_integer(LastWidth), is_integer(LastHeight) ->
        Image = erlang:get({This, image}),
        case (Image =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
            true ->
            case (fun(Target_N71496) -> (erlang:get({Target_N71496, '$class'})):isFeature(Target_N71496, erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) end)('Features':getInstance()) of
                true ->
                case (array:get(Index, erlang:get({This, 'IMAGE'})) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                    true ->
                    erlang:put({This, 'IMAGE'}, array:set(Index, (fun(Target_N71912) -> (erlang:get({Target_N71912, '$class'})):createImage2(Target_N71912, 'ImageCacheFactory':getInstance(), Image, float(LastWidth), float((erlang:get({Image, '$class'})):getWidth(Image)), (float(LastHeight) - 20.0), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()), erlang:get({This, 'IMAGE'})));
                    false -> ok
                end;
                false ->
                NextIndex = (Index + 1),
                case (array:get(NextIndex, erlang:get({This, 'IMAGE'})) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                    true ->
                    erlang:put({This, 'IMAGE'}, array:set(NextIndex, (fun(Target_N71674) -> (erlang:get({Target_N71674, '$class'})):createImage2(Target_N71674, 'ImageCacheFactory':getInstance(), Image, float(LastWidth), float((erlang:get({Image, '$class'})):getWidth(Image)), (float(LastHeight) - 28.0), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()), erlang:get({This, 'IMAGE'})));
                    false -> ok
                end
            end;
            false -> ok
        end;
setImages(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':setImages(This, Argument1, Argument2, Argument3).

% throws Exception
initOpenGL(This, Graphics) ->
        (fun(Target_N72152) -> (erlang:get({Target_N72152, '$class'})):putF(Target_N72152, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, image}, (fun(Target_N72234) -> (erlang:get({Target_N72234, '$class'})):getWithKey(Target_N72234, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('GameFeatureImageCacheFactory':getInstance())),
        PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
        Size = array:size(erlang:get({This, 'IMAGE'})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'IMAGE'})) =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                true ->
                erlang:put({This, 'IMAGE'}, array:set(Index, (erlang:get({PreResourceImageUtil, '$class'})):encapsulate(PreResourceImageUtil, array:get(Index, erlang:get({This, 'IMAGE'}))), erlang:get({This, 'IMAGE'})));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):updateCurrent(This).

% throws Exception
update(This, Graphics) ->
        (fun(Target_N72641) -> (erlang:get({Target_N72641, '$class'})):putF(Target_N72641, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initOpenGL(This, Graphics),
        erlang:put({This, image}, (fun(Target_N72749) -> (erlang:get({Target_N72749, '$class'})):getWithKey(Target_N72749, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('GameFeatureImageCacheFactory':getInstance())),
        PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
        Size = array:size(erlang:get({This, 'IMAGE'})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'IMAGE'})) =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                true ->
                (erlang:get({PreResourceImageUtil, '$class'})):update(PreResourceImageUtil, Graphics, array:get(Index, erlang:get({This, 'IMAGE'})));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
getImage(This, Index) when is_integer(Index) ->
        erlang:put({local, ?MODULE, 'N73121', image}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
        case (fun(Target_N73175) -> (erlang:get({Target_N73175, '$class'})):isFeature(Target_N73175, erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) end)('Features':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N73121', image}, array:get(Index, erlang:get({This, 'IMAGE'})));
            false ->
            erlang:put({local, ?MODULE, 'N73121', image}, array:get((Index + 1), erlang:get({This, 'IMAGE'})))
        end,
        erlang:get({local, ?MODULE, 'N73121', image});
getImage(This, Argument1) ->
    'ProgressCanvas':getImage(This, Argument1).

paint2(This, Graphics) ->
        try
            (fun(Target_N73410) -> (erlang:get({Target_N73410, '$class'})):paintXY(Target_N73410, Graphics, 0, 20) end)(erlang:get({This, animation})),
            'ProgressCanvas':paint2(This, Graphics)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73494) -> (erlang:get({Target_N73494, '$class'})):put(Target_N73494, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}), E) end)(erlang:get({This, logUtil}))
        end.

setBackgroundResource(Background) when is_integer(Background) ->
        erlang:put(allbinary_java:static_key('AndroidBasicTitleProgressBar', background), Background);
setBackgroundResource(Argument1) ->
    'ProgressCanvas':setBackgroundResource(Argument1).

setBackground(This, Background) when is_boolean(Background) ->
        'ProgressCanvas':setBackground(This, Background),
        (erlang:get({This, '$class'})):updateCurrent(This);
setBackground(This, Argument1) ->
    'ProgressCanvas':setBackground(This, Argument1).

setPortion(This, Portion) when is_integer(Portion) ->
        erlang:put({This, portion}, Portion);
setPortion(This, Argument1) ->
    'ProgressCanvas':setPortion(This, Argument1).

getPortion(This) ->
        erlang:get({This, portion}).

