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
% package org.allbinary.canvas
% import org.allbinary.logic.math.PrimitiveLongSingleton
% import org.allbinary.logic.math.ScaleFactorFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('BaseGameStatistics').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new('Integer':'MAX_VALUE'())),
    erlang:put({This, updateDelayHelper}, 'TimeDelayHelper':new(2000)),
    allbinary_java:init_field(This, totalRefreshes, 0),
    allbinary_java:init_field(This, totalFrames, 0),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'DEFAULT_SCALE_FACTOR'}, erlang:get({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_FACTOR'})),
    erlang:put({This, 'NOT'}, "Not enough Time to Calculate"),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'STRING_ARRAY'}, array:from_list([" Total Time: ", erlang:get({This, 'EMPTY_STRING'}), " Total Frames: ", erlang:get({This, 'EMPTY_STRING'}), " Frames/10 Sec: ", erlang:get({This, 'EMPTY_STRING'}), " Total Paints: ", erlang:get({This, 'EMPTY_STRING'}), " Paints/10 Sec: ", erlang:get({This, 'EMPTY_STRING'})])),
    erlang:put({This, 'SPACE_CHAR'}, $\s),
    erlang:put({This, 'PLUS_CHAR'}, $+),
    erlang:put({This, 'X_CHAR'}, $X),
    erlang:put({This, 'CHAR_ARRAY'}, array:from_list([array:from_list([$F, $r, $a, $m, $e, $s, $/, $1, $0, $\s, $S, $e, $c, $:]), array:from_list([$X, $X]), array:from_list([$P, $a, $i, $n, $t, $s, $/, $1, $0, $\s, $S, $e, $c, $:]), array:from_list([$X, $X])])),
    erlang:put({This, primitiveLongSingleton}, 'PrimitiveLongSingleton':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        (fun(Target_N66055) -> (erlang:get({Target_N66055, '$class'})):setStartTimeTNT(Target_N66055) end)(erlang:get({This, timeDelayHelper})),
        erlang:put({This, totalRefreshes}, 0),
        erlang:put({This, totalFrames}, 0).

add(This, String) when (is_list(String) orelse String =:= undefined) ->
        ok.

process(This) ->
        ok.

nextFrame(This) ->
        erlang:put({This, totalFrames}, erlang:get({This, totalFrames}) + 1).

nextRefresh(This) ->
        erlang:put({This, totalRefreshes}, erlang:get({This, totalRefreshes}) + 1).

getRefreshRate(This) ->
        try
        Elapsed = (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):getElapsed(Target_N66369, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})),
        case (Elapsed > 1) of
            true ->
            Time = ((erlang:get({This, totalRefreshes}) div ((Elapsed bsr erlang:get({This, 'DEFAULT_SCALE_FACTOR'}))))),
            throw({'$return', Time});
            false ->
            throw({'$return', 0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTimeDelayHelper(This) ->
        erlang:get({This, timeDelayHelper}).

to2DCharArray(This) ->
        erlang:put({local, ?MODULE, 'N67202', totalTime}, (fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):getElapsed(Target_N67221, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper}))),
        erlang:put({local, ?MODULE, 'N67202', totalTime}, ((erlang:get({local, ?MODULE, 'N67202', totalTime}) bsr erlang:get({This, 'DEFAULT_SCALE_FACTOR'})))),
        case ((erlang:get({local, ?MODULE, 'N67202', totalTime}) > 0) andalso (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):isTime(Target_N67343, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, updateDelayHelper}))) of
            true ->
            FramesPerSec = ((erlang:get({This, totalFrames}) div erlang:get({local, ?MODULE, 'N67202', totalTime}))),
            case (FramesPerSec < 10) of
                true ->
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(0, erlang:get({This, 'SPACE_CHAR'}), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(1, array:get(FramesPerSec, erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})));
                false ->
                case (FramesPerSec < 100) of
                true ->
                erlang:put({local, ?MODULE, 'N67202', tens}, (FramesPerSec div 10)),
                erlang:put({local, ?MODULE, 'N67202', removeTens}, (erlang:get({local, ?MODULE, 'N67202', tens}) * 10)),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(0, array:get(erlang:get({local, ?MODULE, 'N67202', tens}), erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(1, array:get((FramesPerSec - erlang:get({local, ?MODULE, 'N67202', removeTens})), erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})));
                false ->
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(0, erlang:get({This, 'PLUS_CHAR'}), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(1, array:set(1, erlang:get({This, 'PLUS_CHAR'}), array:get(1, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})))
            end
            end,
            RefreshesPerSec = ((erlang:get({This, totalRefreshes}) div erlang:get({local, ?MODULE, 'N67202', totalTime}))),
            case (RefreshesPerSec < 10) of
                true ->
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(0, erlang:get({This, 'X_CHAR'}), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(1, array:get(RefreshesPerSec, erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})));
                false ->
                case (RefreshesPerSec < 100) of
                true ->
                erlang:put({local, ?MODULE, 'N67202', tens}, (RefreshesPerSec div 10)),
                erlang:put({local, ?MODULE, 'N67202', removeTens}, (erlang:get({local, ?MODULE, 'N67202', tens}) * 10)),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(0, array:get((RefreshesPerSec div 10), erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(1, array:get((RefreshesPerSec - erlang:get({local, ?MODULE, 'N67202', removeTens})), erlang:get({erlang:get({This, primitiveLongSingleton}), 'NUMBER_CHAR_ARRAY'})), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})));
                false ->
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(0, erlang:get({This, 'PLUS_CHAR'}), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'}))),
                erlang:put({This, 'CHAR_ARRAY'}, array:set(3, array:set(1, erlang:get({This, 'PLUS_CHAR'}), array:get(3, erlang:get({This, 'CHAR_ARRAY'}))), erlang:get({This, 'CHAR_ARRAY'})))
            end
            end;
            false -> ok
        end,
        erlang:get({This, 'CHAR_ARRAY'}).

toStringArray(This) ->
        erlang:put({local, ?MODULE, 'N68559', totalTime}, (fun(Target_N68578) -> (erlang:get({Target_N68578, '$class'})):getElapsed(Target_N68578, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper}))),
        erlang:put({local, ?MODULE, 'N68559', totalTime}, ((erlang:get({local, ?MODULE, 'N68559', totalTime}) div 10000))),
        case (erlang:get({local, ?MODULE, 'N68559', totalTime}) > 0) of
            true ->
            erlang:put({This, 'STRING_ARRAY'}, array:set(1, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N68559', totalTime})), erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(3, allbinary_java:to_string(erlang:get({This, totalFrames})), erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(5, allbinary_java:to_string((erlang:get({This, totalFrames}) div erlang:get({local, ?MODULE, 'N68559', totalTime}))), erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(7, allbinary_java:to_string(erlang:get({This, totalRefreshes})), erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(9, allbinary_java:to_string((erlang:get({This, totalRefreshes}) div erlang:get({local, ?MODULE, 'N68559', totalTime}))), erlang:get({This, 'STRING_ARRAY'})));
            false ->
            String = erlang:get({This, 'EMPTY_STRING'}),
            erlang:put({This, 'STRING_ARRAY'}, array:set(1, String, erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(3, String, erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(5, String, erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(7, String, erlang:get({This, 'STRING_ARRAY'}))),
            erlang:put({This, 'STRING_ARRAY'}, array:set(9, String, erlang:get({This, 'STRING_ARRAY'})))
        end,
        erlang:get({This, 'STRING_ARRAY'}).

toStringAt(This, TotalTime) when is_integer(TotalTime) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(0, erlang:get({This, 'STRING_ARRAY'}))),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, TotalTime),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(2, erlang:get({This, 'STRING_ARRAY'}))),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({This, totalFrames})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(4, erlang:get({This, 'STRING_ARRAY'}))),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, totalFrames}) div TotalTime)),
        case (erlang:get({This, totalRefreshes}) > 0) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(6, erlang:get({This, 'STRING_ARRAY'}))),
            (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({This, totalRefreshes})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(8, erlang:get({This, 'STRING_ARRAY'}))),
            (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, totalRefreshes}) div TotalTime)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toString(This) ->
        try
        erlang:put({local, ?MODULE, 'N69863', totalTime}, (fun(Target_N69882) -> (erlang:get({Target_N69882, '$class'})):getElapsed(Target_N69882, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper}))),
        erlang:put({local, ?MODULE, 'N69863', totalTime}, ((erlang:get({local, ?MODULE, 'N69863', totalTime}) div 1000))),
        case (erlang:get({local, ?MODULE, 'N69863', totalTime}) > 0) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):toStringAt(This, erlang:get({local, ?MODULE, 'N69863', totalTime}))});
            false ->
            throw({'$return', erlang:get({This, 'NOT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

