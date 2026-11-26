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
% package org.allbinary.graphics.displayable
% import javax.microedition.lcdui.Displayable
% import org.allbinary.AndroidUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.threed.SWTJOGLProcessor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DisplayInfoSingleton').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'DisplayInfoSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonLabels}, 'CommonLabels':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'ORIENTATION'}, "ORIENTATION"),
    erlang:put({This, 'ADJUSTING_FOR_SCALING_IN_PORTRAIT'}, "Adjusting for Scaling in portrait display ratio: "),
    erlang:put({This, 'ADJUSTING_FOR_SCALING_IN_LANDSCAPE'}, "Adjusting for Scaling in landscape display ratio: "),
    erlang:put({This, last}, array:new(4, {default, 0})),
    erlang:put({This, lastHalf}, array:new(4, {default, 0})),
    erlang:put({This, full}, array:new(4, {default, 0})),
    allbinary_java:init_field(This, top, 0),
    allbinary_java:init_field(This, left, 0),
    allbinary_java:init_field(This, xOffset, 0),
    allbinary_java:init_field(This, yOffset, 0),
    allbinary_java:init_field(This, scaleLargestTo, 0.0),
    erlang:put({This, 'WIDTH'}, 0),
    erlang:put({This, 'HEIGHT'}, 1),
    erlang:put({This, 'CUSTOM_WIDTH'}, 2),
    erlang:put({This, 'CUSTOM_HEIGHT'}, 3),
    erlang:put({This, scalableListener}, 'BaseScalable':new()),
    allbinary_java:init_field(This, displayRatio, 0.0),
    erlang:put({This, ratio}, 1.0),
    erlang:put({This, 'SET_LAST_SIZE_METHOD_NAME'}, "setLastSize"),
    erlang:put({This, 'FULL_WIDTH'}, " FullWidth: "),
    erlang:put({This, 'FULL_HEIGHT'}, " FullHeight: "),
    erlang:put({This, 'LAST_WIDTH'}, "LastWidth: "),
    erlang:put({This, 'LAST_HEIGHT'}, " LastHeight: "),
    erlang:put({This, 'PORTRAIT'}, "Portrait"),
    erlang:put({This, 'LANDSCAPE'}, "Landscape"),
    erlang:put({This, displayChangeEvent}, 'DisplayChangeEvent':new(This)),
    erlang:put({This, 'FIRE_METHOD_NAME'}, "fire"),
    erlang:put({This, 'REASON'}, "reason: "),
    erlang:put({This, 'UPDATE_FROM_ORIENTATION_CHANGE'}, "Updating from Orientation Change "),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, 'DISPLAY_INFO'}, "Display Info: "),
    erlang:put({This, 'FULL'}, "full"),
    erlang:put({This, 'LAST'}, "last"),
    erlang:put({This, 'LAST_HALF'}, "lastHalf"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DisplayInfoSingleton', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        Size = array:size(erlang:get({This, last})),
        lists:foreach(fun(Index) ->
            erlang:put({This, last}, array:set(Index, 0, erlang:get({This, last}))),
            erlang:put({This, lastHalf}, array:set(Index, 0, erlang:get({This, lastHalf}))),
            erlang:put({This, full}, array:set(Index, 0, erlang:get({This, full})))
        end, lists:seq(0, Size - 1)),
        case 'AndroidUtil':isAndroid() of
            true ->
            erlang:put({This, scaleLargestTo}, 640.0);
            false ->
            erlang:put({This, scaleLargestTo}, 1080.0)
        end.

getLastHalf(This) ->
        erlang:get({This, lastHalf}).

getLast(This) ->
        erlang:get({This, last}).

getFull(This) ->
        erlang:get({This, full}).

getScaleLargestTo(This) ->
        erlang:get({This, scaleLargestTo}).

setScaleLargestTo(This, ScaleLargestTo) when is_integer(ScaleLargestTo) ->
        erlang:put({This, scaleLargestTo}, float(ScaleLargestTo)).

setLastSize(This, ALastWidth, ALastHeight, Reason) when is_integer(ALastWidth), is_integer(ALastHeight), (is_list(Reason) orelse Reason =:= undefined) ->
        case ((array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, full})) =/= ALastWidth) orelse (array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, full})) =/= ALastHeight)) of
            true ->
            (erlang:get({This, '$class'})):setLastSizeForce(This, ALastWidth, ALastHeight, Reason);
            false -> ok
        end.

setLastSizeForce(This, ALastWidth, ALastHeight, Reason) when is_integer(ALastWidth), is_integer(ALastHeight), (is_list(Reason) orelse Reason =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68187', aLastWidth}, ALastWidth),
        erlang:put({local, ?MODULE, 'N68187', aLastHeight}, ALastHeight),
        StringMaker = 'StringMaker':new(),
        (fun(Target_N68244) -> (erlang:get({Target_N68244, '$class'})):putF(Target_N68244, (fun(Target_N68264) -> (erlang:get({Target_N68264, '$class'})):toString(Target_N68264) end)((fun(Target_N68271) -> (erlang:get({Target_N68271, '$class'})):append(Target_N68271, Reason) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})))), This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        AFullWidth = erlang:get({local, ?MODULE, 'N68187', aLastWidth}),
        AFullHeight = erlang:get({local, ?MODULE, 'N68187', aLastHeight}),
        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
        (fun(Target_N68473) -> (erlang:get({Target_N68473, '$class'})):putF(Target_N68473, (fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):toString(Target_N68493) end)((fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):append(Target_N68500, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):appendint(Target_N68507, AFullHeight) end)((fun(Target_N68514) -> (erlang:get({Target_N68514, '$class'})):append(Target_N68514, erlang:get({This, 'FULL_HEIGHT'})) end)((fun(Target_N68521) -> (erlang:get({Target_N68521, '$class'})):appendint(Target_N68521, AFullWidth) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'FULL_WIDTH'}))))))), This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        OperatingSystemInterface = (fun(Target_N68648) -> (erlang:get({Target_N68648, '$class'})):getOperatingSystemInstance(Target_N68648) end)('OperatingSystemFactory':getInstance()),
        case (erlang:get({OperatingSystemInterface, '$class'})):isOverScan(OperatingSystemInterface) of
            true ->
            erlang:put({local, ?MODULE, 'N68187', aLastWidth}, allbinary_java:divide((erlang:get({local, ?MODULE, 'N68187', aLastWidth}) * (erlang:get({OperatingSystemInterface, '$class'})):getOverScanXPercent(OperatingSystemInterface)), 100)),
            erlang:put({local, ?MODULE, 'N68187', aLastHeight}, allbinary_java:divide((erlang:get({local, ?MODULE, 'N68187', aLastHeight}) * (erlang:get({OperatingSystemInterface, '$class'})):getOverScanYPercent(OperatingSystemInterface)), 100));
            false -> ok
        end,
        case (erlang:get({OperatingSystemInterface, '$class'})):isScalable(OperatingSystemInterface) of
            true ->
            case (erlang:get({This, '$class'})):isPortraitWH(This, erlang:get({local, ?MODULE, 'N68187', aLastWidth}), erlang:get({local, ?MODULE, 'N68187', aLastHeight})) of
                true ->
                case (float(erlang:get({local, ?MODULE, 'N68187', aLastHeight})) > erlang:get({This, scaleLargestTo})) of
                    true ->
                    erlang:put({This, displayRatio}, (erlang:get({This, scaleLargestTo}) / float(erlang:get({local, ?MODULE, 'N68187', aLastHeight})))),
                    erlang:put({This, ratio}, (float(erlang:get({local, ?MODULE, 'N68187', aLastHeight})) / erlang:get({This, scaleLargestTo}))),
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (fun(Target_N69641) -> (erlang:get({Target_N69641, '$class'})):putF(Target_N69641, (fun(Target_N69661) -> (erlang:get({Target_N69661, '$class'})):toString(Target_N69661) end)((fun(Target_N69668) -> (erlang:get({Target_N69668, '$class'})):appendfloat(Target_N69668, erlang:get({This, displayRatio})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'ADJUSTING_FOR_SCALING_IN_PORTRAIT'})))), This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N68187', aLastWidth}, trunc(((float(erlang:get({local, ?MODULE, 'N68187', aLastWidth})) * erlang:get({This, displayRatio}))))),
                    erlang:put({local, ?MODULE, 'N68187', aLastHeight}, trunc(((float(erlang:get({local, ?MODULE, 'N68187', aLastHeight})) * erlang:get({This, displayRatio}))))),
                    (fun(Target_N69847) -> (erlang:get({Target_N69847, '$class'})):scale(Target_N69847, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}));
                    false ->
                    erlang:put({This, ratio}, 1.0),
                    (fun(Target_N69458) -> (erlang:get({Target_N69458, '$class'})):scale(Target_N69458, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}))
                end;
                false ->
                case (float(erlang:get({local, ?MODULE, 'N68187', aLastWidth})) > erlang:get({This, scaleLargestTo})) of
                    true ->
                    erlang:put({This, displayRatio}, (erlang:get({This, scaleLargestTo}) / float(erlang:get({local, ?MODULE, 'N68187', aLastWidth})))),
                    erlang:put({This, ratio}, (float(erlang:get({local, ?MODULE, 'N68187', aLastWidth})) / erlang:get({This, scaleLargestTo}))),
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):putF(Target_N69137, (fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):toString(Target_N69157) end)((fun(Target_N69164) -> (erlang:get({Target_N69164, '$class'})):appendfloat(Target_N69164, erlang:get({This, displayRatio})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'ADJUSTING_FOR_SCALING_IN_LANDSCAPE'})))), This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N68187', aLastWidth}, trunc(((float(erlang:get({local, ?MODULE, 'N68187', aLastWidth})) * erlang:get({This, displayRatio}))))),
                    erlang:put({local, ?MODULE, 'N68187', aLastHeight}, trunc(((float(erlang:get({local, ?MODULE, 'N68187', aLastHeight})) * erlang:get({This, displayRatio}))))),
                    (fun(Target_N69343) -> (erlang:get({Target_N69343, '$class'})):scale(Target_N69343, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}));
                    false ->
                    erlang:put({This, ratio}, 1.0),
                    (fun(Target_N68954) -> (erlang:get({Target_N68954, '$class'})):scale(Target_N68954, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}))
                end
            end;
            false -> ok
        end,
        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
        (fun(Target_N69944) -> (erlang:get({Target_N69944, '$class'})):putF(Target_N69944, (fun(Target_N69964) -> (erlang:get({Target_N69964, '$class'})):toString(Target_N69964) end)((fun(Target_N69971) -> (erlang:get({Target_N69971, '$class'})):appendint(Target_N69971, erlang:get({local, ?MODULE, 'N68187', aLastHeight})) end)((fun(Target_N69978) -> (erlang:get({Target_N69978, '$class'})):append(Target_N69978, erlang:get({This, 'LAST_HEIGHT'})) end)((fun(Target_N69985) -> (erlang:get({Target_N69985, '$class'})):appendint(Target_N69985, erlang:get({local, ?MODULE, 'N68187', aLastWidth})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'LAST_WIDTH'})))))), This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, xOffset}, (AFullWidth - erlang:get({local, ?MODULE, 'N68187', aLastWidth}))),
        erlang:put({This, yOffset}, (AFullHeight - erlang:get({local, ?MODULE, 'N68187', aLastHeight}))),
        erlang:put({This, left}, (fun(Target_N70179) -> (erlang:get({Target_N70179, '$class'})):getLeft(Target_N70179, erlang:get({This, xOffset})) end)(erlang:get({This, scalableListener}))),
        erlang:put({This, top}, (fun(Target_N70236) -> (erlang:get({Target_N70236, '$class'})):getTop(Target_N70236, erlang:get({This, yOffset})) end)(erlang:get({This, scalableListener}))),
        erlang:put({This, full}, array:set(erlang:get({This, 'WIDTH'}), AFullWidth, erlang:get({This, full}))),
        erlang:put({This, full}, array:set(erlang:get({This, 'HEIGHT'}), AFullHeight, erlang:get({This, full}))),
        erlang:put({This, last}, array:set(erlang:get({This, 'WIDTH'}), erlang:get({local, ?MODULE, 'N68187', aLastWidth}), erlang:get({This, last}))),
        erlang:put({This, lastHalf}, array:set(erlang:get({This, 'WIDTH'}), ((array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))),
        erlang:put({This, last}, array:set(erlang:get({This, 'HEIGHT'}), erlang:get({local, ?MODULE, 'N68187', aLastHeight}), erlang:get({This, last}))),
        erlang:put({This, lastHalf}, array:set(erlang:get({This, 'HEIGHT'}), ((array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))),
        (fun(Target_N70598) -> (erlang:get({Target_N70598, '$class'})):setCustom(Target_N70598, erlang:get({local, ?MODULE, 'N68187', aLastWidth}), erlang:get({local, ?MODULE, 'N68187', aLastHeight}), erlang:get({This, ratio})) end)('SWTJOGLProcessor':getInstance()),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, 'SET_LAST_SIZE_METHOD_NAME'})).

isPortraitWH(This, LastWidth, LastHeight) when is_integer(LastWidth), is_integer(LastHeight) ->
        try
        case (LastHeight > LastWidth) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isPortrait(This) ->
        (erlang:get({This, '$class'})):isPortraitWH(This, array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})), array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last}))).

add(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        StringMaker = 'StringMaker':new(),
        (fun(Target_N71245) -> (erlang:get({Target_N71245, '$class'})):putF(Target_N71245, (fun(Target_N71265) -> (erlang:get({Target_N71265, '$class'})):toString(Target_N71265) end)((fun(Target_N71272) -> (erlang:get({Target_N71272, '$class'})):append(Target_N71272, Reason) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'REASON'})))), This, erlang:get({This, 'FIRE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
        (fun(Target_N71385) -> (erlang:get({Target_N71385, '$class'})):putF(Target_N71385, (erlang:get({This, '$class'})):toStringAppend(This, StringMaker), This, erlang:get({This, 'FIRE_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N71447) -> (erlang:get({Target_N71447, '$class'})):add(Target_N71447, Reason) end)(erlang:get({This, list})).

process(This) ->
        try
            case ((fun(Target_N71545) -> (erlang:get({Target_N71545, '$class'})):size(Target_N71545) end)(erlang:get({This, list})) > 0) of
                true ->
                (erlang:get({This, '$class'})):processForced(This);
                false -> ok
            end,
            (fun(Target_N71595) -> (erlang:get({Target_N71595, '$class'})):clear(Target_N71595) end)(erlang:get({This, list}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'FIRE_METHOD_NAME'}), E)
        end.

processForced(This) ->
        try
            SwtJOGLProcessor = 'SWTJOGLProcessor':getInstance(),
            (erlang:get({SwtJOGLProcessor, '$class'})):clear(SwtJOGLProcessor),
            (fun(Target_N71819) -> (erlang:get({Target_N71819, '$class'})):fireEvent(Target_N71819, erlang:get({This, displayChangeEvent})) end)('DisplayChangeEventHandler':getInstance()),
            (fun(Target_N71861) -> (erlang:get({Target_N71861, '$class'})):fireEvent(Target_N71861, erlang:get({This, displayChangeEvent})) end)('LastDisplayChangeEventHandler':getInstance()),
            (erlang:get({SwtJOGLProcessor, '$class'})):onSurfaceChanged(SwtJOGLProcessor)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'FIRE_METHOD_NAME'}), E)
        end.

update(This, Displayable, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        erlang:put({local, ?MODULE, 'N72035', aLastWidth}, (erlang:get({Displayable, '$class'})):getWidth(Displayable)),
        erlang:put({local, ?MODULE, 'N72035', aLastHeight}, (erlang:get({Displayable, '$class'})):getHeight(Displayable)),
        AFullWidth = erlang:get({local, ?MODULE, 'N72035', aLastWidth}),
        AFullHeight = erlang:get({local, ?MODULE, 'N72035', aLastHeight}),
        StringMaker = 'StringMaker':new(),
        (fun(Target_N72246) -> (erlang:get({Target_N72246, '$class'})):putF(Target_N72246, (fun(Target_N72266) -> (erlang:get({Target_N72266, '$class'})):toString(Target_N72266) end)((fun(Target_N72273) -> (erlang:get({Target_N72273, '$class'})):append(Target_N72273, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N72280) -> (erlang:get({Target_N72280, '$class'})):append(Target_N72280, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N72287) -> (erlang:get({Target_N72287, '$class'})):appendint(Target_N72287, erlang:get({local, ?MODULE, 'N72035', aLastHeight})) end)((fun(Target_N72294) -> (erlang:get({Target_N72294, '$class'})):append(Target_N72294, erlang:get({This, 'LAST_HEIGHT'})) end)((fun(Target_N72301) -> (erlang:get({Target_N72301, '$class'})):appendint(Target_N72301, erlang:get({local, ?MODULE, 'N72035', aLastWidth})) end)((fun(Target_N72308) -> (erlang:get({Target_N72308, '$class'})):append(Target_N72308, erlang:get({This, 'LAST_WIDTH'})) end)((fun(Target_N72315) -> (erlang:get({Target_N72315, '$class'})):append(Target_N72315, Reason) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})))))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        case ((erlang:get({local, ?MODULE, 'N72035', aLastWidth}) > 0) andalso (erlang:get({local, ?MODULE, 'N72035', aLastHeight}) > 0)) of
            true ->
            Features = 'Features':getInstance(),
            OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
            case (((not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'}))) orelse (array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})) =/= erlang:get({local, ?MODULE, 'N72035', aLastWidth}))) orelse (array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last})) =/= erlang:get({local, ?MODULE, 'N72035', aLastHeight}))) of
                true ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (fun(Target_N72824) -> (erlang:get({Target_N72824, '$class'})):putF(Target_N72824, (fun(Target_N72844) -> (erlang:get({Target_N72844, '$class'})):toString(Target_N72844) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'UPDATE_FROM_ORIENTATION_CHANGE'}))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                OperatingSystemInterface = (fun(Target_N72925) -> (erlang:get({Target_N72925, '$class'})):getOperatingSystemInstance(Target_N72925) end)('OperatingSystemFactory':getInstance()),
                case (erlang:get({OperatingSystemInterface, '$class'})):isOverScan(OperatingSystemInterface) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72035', aLastWidth}, allbinary_java:divide((erlang:get({local, ?MODULE, 'N72035', aLastWidth}) * (erlang:get({OperatingSystemInterface, '$class'})):getOverScanXPercent(OperatingSystemInterface)), 100)),
                    erlang:put({local, ?MODULE, 'N72035', aLastHeight}, allbinary_java:divide((erlang:get({local, ?MODULE, 'N72035', aLastHeight}) * (erlang:get({OperatingSystemInterface, '$class'})):getOverScanYPercent(OperatingSystemInterface)), 100));
                    false -> ok
                end,
                case (erlang:get({OperatingSystemInterface, '$class'})):isScalable(OperatingSystemInterface) of
                    true ->
                    case (erlang:get({This, '$class'})):isPortraitWH(This, erlang:get({local, ?MODULE, 'N72035', aLastWidth}), erlang:get({local, ?MODULE, 'N72035', aLastHeight})) of
                        true ->
                        case (float(erlang:get({local, ?MODULE, 'N72035', aLastHeight})) > erlang:get({This, scaleLargestTo})) of
                            true ->
                            erlang:put({This, displayRatio}, (erlang:get({This, scaleLargestTo}) / float(erlang:get({local, ?MODULE, 'N72035', aLastHeight})))),
                            erlang:put({This, ratio}, (float(erlang:get({local, ?MODULE, 'N72035', aLastHeight})) / erlang:get({This, scaleLargestTo}))),
                            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                            (fun(Target_N73926) -> (erlang:get({Target_N73926, '$class'})):putF(Target_N73926, (fun(Target_N73946) -> (erlang:get({Target_N73946, '$class'})):toString(Target_N73946) end)((fun(Target_N73953) -> (erlang:get({Target_N73953, '$class'})):appendfloat(Target_N73953, erlang:get({This, displayRatio})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'ADJUSTING_FOR_SCALING_IN_PORTRAIT'})))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                            erlang:put({local, ?MODULE, 'N72035', aLastWidth}, trunc(((float(erlang:get({local, ?MODULE, 'N72035', aLastWidth})) * erlang:get({This, displayRatio}))))),
                            erlang:put({local, ?MODULE, 'N72035', aLastHeight}, trunc(((float(erlang:get({local, ?MODULE, 'N72035', aLastHeight})) * erlang:get({This, displayRatio}))))),
                            (fun(Target_N74140) -> (erlang:get({Target_N74140, '$class'})):scale(Target_N74140, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}));
                            false ->
                            erlang:put({This, ratio}, 1.0),
                            (fun(Target_N73743) -> (erlang:get({Target_N73743, '$class'})):scale(Target_N73743, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}))
                        end;
                        false ->
                        case (float(erlang:get({local, ?MODULE, 'N72035', aLastWidth})) > erlang:get({This, scaleLargestTo})) of
                            true ->
                            erlang:put({This, displayRatio}, (erlang:get({This, scaleLargestTo}) / float(erlang:get({local, ?MODULE, 'N72035', aLastWidth})))),
                            erlang:put({This, ratio}, (float(erlang:get({local, ?MODULE, 'N72035', aLastWidth})) / erlang:get({This, scaleLargestTo}))),
                            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                            (fun(Target_N73410) -> (erlang:get({Target_N73410, '$class'})):putF(Target_N73410, (fun(Target_N73430) -> (erlang:get({Target_N73430, '$class'})):toString(Target_N73430) end)((fun(Target_N73437) -> (erlang:get({Target_N73437, '$class'})):appendfloat(Target_N73437, erlang:get({This, displayRatio})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'ADJUSTING_FOR_SCALING_IN_LANDSCAPE'})))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                            erlang:put({local, ?MODULE, 'N72035', aLastWidth}, trunc(((float(erlang:get({local, ?MODULE, 'N72035', aLastWidth})) * erlang:get({This, displayRatio}))))),
                            erlang:put({local, ?MODULE, 'N72035', aLastHeight}, trunc(((float(erlang:get({local, ?MODULE, 'N72035', aLastHeight})) * erlang:get({This, displayRatio}))))),
                            (fun(Target_N73624) -> (erlang:get({Target_N73624, '$class'})):scale(Target_N73624, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}));
                            false ->
                            erlang:put({This, ratio}, 1.0),
                            (fun(Target_N73227) -> (erlang:get({Target_N73227, '$class'})):scale(Target_N73227, erlang:get({This, ratio})) end)(erlang:get({This, scalableListener}))
                        end
                    end;
                    false -> ok
                end,
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                (fun(Target_N74245) -> (erlang:get({Target_N74245, '$class'})):putF(Target_N74245, (fun(Target_N74265) -> (erlang:get({Target_N74265, '$class'})):toString(Target_N74265) end)((fun(Target_N74272) -> (erlang:get({Target_N74272, '$class'})):appendint(Target_N74272, erlang:get({local, ?MODULE, 'N72035', aLastHeight})) end)((fun(Target_N74279) -> (erlang:get({Target_N74279, '$class'})):append(Target_N74279, erlang:get({This, 'LAST_HEIGHT'})) end)((fun(Target_N74286) -> (erlang:get({Target_N74286, '$class'})):appendint(Target_N74286, erlang:get({local, ?MODULE, 'N72035', aLastWidth})) end)((fun(Target_N74293) -> (erlang:get({Target_N74293, '$class'})):append(Target_N74293, erlang:get({This, 'LAST_WIDTH'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'UPDATE_FROM_ORIENTATION_CHANGE'}))))))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
                erlang:put({This, xOffset}, (AFullWidth - erlang:get({local, ?MODULE, 'N72035', aLastWidth}))),
                erlang:put({This, yOffset}, (AFullHeight - erlang:get({local, ?MODULE, 'N72035', aLastHeight}))),
                erlang:put({This, left}, (fun(Target_N74510) -> (erlang:get({Target_N74510, '$class'})):getLeft(Target_N74510, erlang:get({This, xOffset})) end)(erlang:get({This, scalableListener}))),
                erlang:put({This, top}, (fun(Target_N74567) -> (erlang:get({Target_N74567, '$class'})):getTop(Target_N74567, erlang:get({This, yOffset})) end)(erlang:get({This, scalableListener}))),
                erlang:put({This, full}, array:set(erlang:get({This, 'WIDTH'}), AFullWidth, erlang:get({This, full}))),
                erlang:put({This, full}, array:set(erlang:get({This, 'HEIGHT'}), AFullHeight, erlang:get({This, full}))),
                erlang:put({This, last}, array:set(erlang:get({This, 'WIDTH'}), erlang:get({local, ?MODULE, 'N72035', aLastWidth}), erlang:get({This, last}))),
                erlang:put({This, lastHalf}, array:set(erlang:get({This, 'WIDTH'}), ((array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))),
                erlang:put({This, last}, array:set(erlang:get({This, 'HEIGHT'}), erlang:get({local, ?MODULE, 'N72035', aLastHeight}), erlang:get({This, last}))),
                erlang:put({This, lastHalf}, array:set(erlang:get({This, 'HEIGHT'}), ((array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))),
                (fun(Target_N74929) -> (erlang:get({Target_N74929, '$class'})):setCustom(Target_N74929, erlang:get({local, ?MODULE, 'N72035', aLastWidth}), erlang:get({local, ?MODULE, 'N72035', aLastHeight}), erlang:get({This, ratio})) end)('SWTJOGLProcessor':getInstance()),
                (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}));
                false -> ok
            end;
            false -> ok
        end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({This, '$class'})):toStringAppend(This, StringBuffer).

toStringAppend(This, StringBuffer) ->
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'DISPLAY_INFO'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, full}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, full}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAST'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAST'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAST_HALF'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, lastHalf}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAST_HALF'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonLabels}), 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, lastHalf}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, case (erlang:get({This, '$class'})):isPortrait(This) of true -> erlang:get({This, 'PORTRAIT'}); false -> erlang:get({This, 'LANDSCAPE'}) end),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getTop(This) ->
        erlang:get({This, top}).

getLeft(This) ->
        erlang:get({This, left}).

getLastWidth(This) ->
        array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})).

getLastHeight(This) ->
        array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last})).

getLastHalfWidth(This) ->
        array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, lastHalf})).

getLastHalfHeight(This) ->
        array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, lastHalf})).

getCustomLastWidth(This) ->
        array:get(erlang:get({This, 'CUSTOM_WIDTH'}), erlang:get({This, last})).

getCustomLastHeight(This) ->
        array:get(erlang:get({This, 'CUSTOM_HEIGHT'}), erlang:get({This, last})).

getRawLastWidth(This) ->
        array:get(erlang:get({This, 'WIDTH'}), erlang:get({This, last})).

getRawLastHeight(This) ->
        array:get(erlang:get({This, 'HEIGHT'}), erlang:get({This, last})).

setCustom(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({This, last}, array:set(erlang:get({This, 'CUSTOM_WIDTH'}), Width, erlang:get({This, last}))),
        erlang:put({This, lastHalf}, array:set(erlang:get({This, 'CUSTOM_WIDTH'}), ((array:get(erlang:get({This, 'CUSTOM_WIDTH'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))),
        erlang:put({This, last}, array:set(erlang:get({This, 'CUSTOM_HEIGHT'}), Height, erlang:get({This, last}))),
        erlang:put({This, lastHalf}, array:set(erlang:get({This, 'CUSTOM_HEIGHT'}), ((array:get(erlang:get({This, 'CUSTOM_HEIGHT'}), erlang:get({This, last})) bsr 1)), erlang:get({This, lastHalf}))).

setScalableListener(This, ScalableListener) ->
        erlang:put({This, scalableListener}, ScalableListener).

getScalableListener(This) ->
        erlang:get({This, scalableListener}).

getRatio(This) ->
        erlang:get({This, ratio}).

getDisplayRatio(This) ->
        erlang:get({This, displayRatio}).

setOffset(This, Left, Top) when is_integer(Left), is_integer(Top) ->
        erlang:put({This, left}, Left).

getxOffset(This) ->
        erlang:get({This, xOffset}).

getyOffset(This) ->
        erlang:get({This, yOffset}).

