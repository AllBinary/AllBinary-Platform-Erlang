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
% import javax.microedition.lcdui.MidpImage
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
    erlang:put({This, animation}, (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):getInstance(Target_N66828, 0) end)('NullAnimationFactory':getFactoryInstance())),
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
        (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):addListenerInterface(Target_N66962, This) end)('DisplayChangeEventHandler':getInstance()),
        Size = array:size(erlang:get({This, 'IMAGE'})),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'IMAGE'}, array:set(Index, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), erlang:get({This, 'IMAGE'})))
        end, lists:seq(0, Size - 1)).

init(This) ->
        try
            case (erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background)) =/= 0) of
                true ->
                (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):addResource(Target_N67281, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE')), erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background))) end)('ResourceUtil':getInstance()),
                'GameFeatureImageCacheFactory':init(),
                erlang:put({This, image}, (fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):getWithKey(Target_N67394, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('ImageCacheFactory':getInstance()));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):put(Target_N67457, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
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
            (fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):put(Target_N67888, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

updateCurrent(This) ->
        try
            case (not (erlang:get({This, '$class'})):isBackground(This)) of
                true ->
                erlang:put({This, animation}, (fun(Target_N68432) -> (erlang:get({Target_N68432, '$class'})):getInstance(Target_N68432, 0) end)('NullAnimationFactory':getFactoryInstance()));
                false ->
                case (erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', background)) =/= 0) of
                true ->
                DisplayInfo = 'DisplayInfoSingleton':getInstance(),
                erlang:put({local, ?MODULE, 'N68019', currentImage}, undefined),
                case (erlang:get({DisplayInfo, '$class'})):isPortrait(DisplayInfo) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68019', currentImage}, (erlang:get({This, '$class'})):getImage(This, 0));
                    false ->
                    erlang:put({local, ?MODULE, 'N68019', currentImage}, (erlang:get({This, '$class'})):getImage(This, 2))
                end,
                case (erlang:get({local, ?MODULE, 'N68019', currentImage}) =:= undefined) of
                    true ->
                    erlang:put({This, animation}, (fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):getInstance(Target_N68370, 0) end)('NullAnimationFactory':getFactoryInstance()));
                    false ->
                    erlang:put({This, animation}, 'ImageAnimation':new(erlang:get({local, ?MODULE, 'N68019', currentImage}), 'AnimationBehavior':getInstance()))
                end;
                false -> ok
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68483) -> (erlang:get({Target_N68483, '$class'})):put(Target_N68483, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (erlang:get({This, '$class'})):loadProgressImages(This),
            (erlang:get({This, '$class'})):updateCurrent(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68761) -> (erlang:get({Target_N68761, '$class'})):putF(Target_N68761, (erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}) + (fun(Target_N68804) -> (erlang:get({Target_N68804, '$class'})):getStackTrace(Target_N68804, E) end)('ExceptionUtil':getInstance())), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, animation}, (fun(Target_N68883) -> (erlang:get({Target_N68883, '$class'})):getInstance(Target_N68883, 0) end)('NullAnimationFactory':getFactoryInstance()))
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
            (fun(Target_N69267) -> (erlang:get({Target_N69267, '$class'})):putF(Target_N69267, allbinary_java:string_concat(["IllegalArgumentException ", (fun(Target_N69295) -> (erlang:get({Target_N69295, '$class'})):getStackTrace(Target_N69295, E) end)('ExceptionUtil':getInstance())]), This, "loadProgressImages") end)(erlang:get({This, logUtil})),
            erlang:put({This, animation}, (fun(Target_N69359) -> (erlang:get({Target_N69359, '$class'})):getInstance(Target_N69359, 0) end)('NullAnimationFactory':getFactoryInstance()))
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
            (fun(Target_N69717) -> (erlang:get({Target_N69717, '$class'})):putF(Target_N69717, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            'ProgressCanvas':start(This),
            (fun(Target_N69799) -> (erlang:get({Target_N69799, '$class'})):runOnUiThread(Target_N69799, erlang:get({This, showTitleProgressBarRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69848) -> (erlang:get({Target_N69848, '$class'})):put(Target_N69848, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

'end'(This) ->
        try
            (fun(Target_N69989) -> (erlang:get({Target_N69989, '$class'})):putF(Target_N69989, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N70056) -> (erlang:get({Target_N70056, '$class'})):runOnUiThread(Target_N70056, erlang:get({This, dismissTitleProgressBarRunnable})) end)(erlang:get({This, midletActivity})),
            'ProgressCanvas':'end'(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):put(Target_N70120, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

addEarlyPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addEarlyPortion(This, Value, Text, Index),
            case (erlang:get({This, midletActivity}) =/= erlang:get(allbinary_java:static_key('AndroidUtil', 'NULL_ACTIVITY'))) of
                true ->
                (fun(Target_N70375) -> (erlang:get({Target_N70375, '$class'})):runOnUiThread(Target_N70375, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70427) -> (erlang:get({Target_N70427, '$class'})):put(Target_N70427, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addEarlyPortion(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':addEarlyPortion(This, Argument1, Argument2, Argument3).

addPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addPortion(This, Value, Text, Index),
            (fun(Target_N70680) -> (erlang:get({Target_N70680, '$class'})):runOnUiThread(Target_N70680, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70729) -> (erlang:get({Target_N70729, '$class'})):put(Target_N70729, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addPortion(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':addPortion(This, Argument1, Argument2, Argument3).

addNormalPortion(This, Value, Text) when is_integer(Value), (is_list(Text) orelse Text =:= undefined) ->
        try
            erlang:put({This, portion}, Value),
            'ProgressCanvas':addNormalPortion(This, Value, Text),
            (fun(Target_N70974) -> (erlang:get({Target_N70974, '$class'})):runOnUiThread(Target_N70974, erlang:get({This, titleProgressDialogPortionSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71023) -> (erlang:get({Target_N71023, '$class'})):put(Target_N71023, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addNormalPortion(This, Argument1, Argument2) ->
    'ProgressCanvas':addNormalPortion(This, Argument1, Argument2).

setValue(This, Value) when is_integer(Value) ->
        try
            'ProgressCanvas':setValue(This, Value),
            (fun(Target_N71215) -> (erlang:get({Target_N71215, '$class'})):runOnUiThread(Target_N71215, erlang:get({This, titleProgressDialogSetProgressRunnable})) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71264) -> (erlang:get({Target_N71264, '$class'})):put(Target_N71264, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setValue", E) end)(erlang:get({This, logUtil}))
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
            case (fun(Target_N71502) -> (erlang:get({Target_N71502, '$class'})):isFeature(Target_N71502, erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) end)('Features':getInstance()) of
                true ->
                case (array:get(Index, erlang:get({This, 'IMAGE'})) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                    true ->
                    erlang:put({This, 'IMAGE'}, array:set(Index, (fun(Target_N71918) -> (erlang:get({Target_N71918, '$class'})):createImage2(Target_N71918, 'ImageCacheFactory':getInstance(), Image, float(LastWidth), float((erlang:get({Image, '$class'})):getWidth(Image)), (float(LastHeight) - 20.0), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()), erlang:get({This, 'IMAGE'})));
                    false -> ok
                end;
                false ->
                NextIndex = (Index + 1),
                case (array:get(NextIndex, erlang:get({This, 'IMAGE'})) =:= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                    true ->
                    erlang:put({This, 'IMAGE'}, array:set(NextIndex, (fun(Target_N71680) -> (erlang:get({Target_N71680, '$class'})):createImage2(Target_N71680, 'ImageCacheFactory':getInstance(), Image, float(LastWidth), float((erlang:get({Image, '$class'})):getWidth(Image)), (float(LastHeight) - 28.0), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()), erlang:get({This, 'IMAGE'})));
                    false -> ok
                end
            end;
            false -> ok
        end;
setImages(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':setImages(This, Argument1, Argument2, Argument3).

% throws Exception
initOpenGL(This, Graphics) ->
        (fun(Target_N72158) -> (erlang:get({Target_N72158, '$class'})):putF(Target_N72158, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, image}, (fun(Target_N72240) -> (erlang:get({Target_N72240, '$class'})):getWithKey(Target_N72240, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('GameFeatureImageCacheFactory':getInstance())),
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
        (fun(Target_N72647) -> (erlang:get({Target_N72647, '$class'})):putF(Target_N72647, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initOpenGL(This, Graphics),
        erlang:put({This, image}, (fun(Target_N72755) -> (erlang:get({Target_N72755, '$class'})):getWithKey(Target_N72755, erlang:get(allbinary_java:static_key('AndroidBasicTitleProgressBar', 'RESOURCE'))) end)('GameFeatureImageCacheFactory':getInstance())),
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
        erlang:put({local, ?MODULE, 'N73127', image}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
        case (fun(Target_N73182) -> (erlang:get({Target_N73182, '$class'})):isFeature(Target_N73182, erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) end)('Features':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N73127', image}, array:get(Index, erlang:get({This, 'IMAGE'})));
            false ->
            erlang:put({local, ?MODULE, 'N73127', image}, array:get((Index + 1), erlang:get({This, 'IMAGE'})))
        end,
        erlang:get({local, ?MODULE, 'N73127', image});
getImage(This, Argument1) ->
    'ProgressCanvas':getImage(This, Argument1).

paint2(This, Graphics) ->
        try
            (fun(Target_N73418) -> (erlang:get({Target_N73418, '$class'})):paintXY(Target_N73418, Graphics, 0, 20) end)(erlang:get({This, animation})),
            'ProgressCanvas':paint2(This, Graphics)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73502) -> (erlang:get({Target_N73502, '$class'})):put(Target_N73502, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}), E) end)(erlang:get({This, logUtil}))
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

