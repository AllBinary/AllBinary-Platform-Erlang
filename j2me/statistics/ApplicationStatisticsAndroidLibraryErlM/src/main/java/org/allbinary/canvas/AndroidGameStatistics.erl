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
% import android.view.View
% import org.allbinary.android.view.BaseViewWrapper
% import org.allbinary.android.view.ViewWrapper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('AndroidGameStatistics').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseGameStatistics']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseGameStatistics', Function, Arguments).

init_fields(This) ->
    erlang:put({This, view}, erlang:get(allbinary_java:static_key('BaseViewWrapper', 'NULL_VIEW_WRAPPER'))),
    allbinary_java:init_field(This, totalOnDraws, 0),
    erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:new(14, {default, undefined})),
    erlang:put({This, 'TOTAL_ONDRAWS'}, " Total onDraws: "),
    erlang:put({This, 'ONDRAWS_RATE'}, " onDraws(/10) Sec: "),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseGameStatistics':'$init'(This),
    init_fields(This),
        StringUtil = 'StringUtil':getInstance(),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(Index, erlang:get({StringUtil, 'EMPTY_STRING'}), erlang:get({This, 'ANDROID_STRING_ARRAY'})))
        end, lists:seq(0, array:size(erlang:get({This, 'ANDROID_STRING_ARRAY'})) - 1)).

initView(This, View) ->
        'BaseGameStatistics':init(This),
        erlang:put({This, view}, 'ViewWrapper':new(View)),
        erlang:put({This, totalOnDraws}, 0).

process(This) ->
        (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):postInvalidate(Target_N66210) end)(erlang:get({This, view})).

nextOnDraw(This) ->
        erlang:put({This, totalOnDraws}, erlang:get({This, totalOnDraws}) + 1).

toStringArray(This) ->
        StringArray = 'BaseGameStatistics':toStringArray(This),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(Index, array:get(Index, StringArray), erlang:get({This, 'ANDROID_STRING_ARRAY'})))
        end, lists:seq(0, array:size(StringArray) - 1)),
        erlang:put({local, ?MODULE, 'N66383', totalTime}, (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):getElapsed(Target_N66586, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)((erlang:get({This, '$class'})):getTimeDelayHelper(This))),
        erlang:put({local, ?MODULE, 'N66383', totalTime}, ((erlang:get({local, ?MODULE, 'N66383', totalTime}) div 10000))),
        erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(10, erlang:get({This, 'TOTAL_ONDRAWS'}), erlang:get({This, 'ANDROID_STRING_ARRAY'}))),
        erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(11, allbinary_java:to_string(erlang:get({This, totalOnDraws})), erlang:get({This, 'ANDROID_STRING_ARRAY'}))),
        erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(12, erlang:get({This, 'ONDRAWS_RATE'}), erlang:get({This, 'ANDROID_STRING_ARRAY'}))),
        erlang:put({This, 'ANDROID_STRING_ARRAY'}, array:set(13, allbinary_java:to_string((erlang:get({This, totalOnDraws}) div erlang:get({local, ?MODULE, 'N66383', totalTime}))), erlang:get({This, 'ANDROID_STRING_ARRAY'}))),
        erlang:get({This, 'ANDROID_STRING_ARRAY'}).

toString(This) ->
        try
        erlang:put({local, ?MODULE, 'N66937', totalTime}, (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):getElapsed(Target_N66956, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)((erlang:get({This, '$class'})):getTimeDelayHelper(This))),
        erlang:put({local, ?MODULE, 'N66937', totalTime}, ((erlang:get({local, ?MODULE, 'N66937', totalTime}) div 1000))),
        case (erlang:get({local, ?MODULE, 'N66937', totalTime}) > 0) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BaseGameStatistics':toStringAt(This, erlang:get({local, ?MODULE, 'N66937', totalTime}))),
            case (erlang:get({This, totalOnDraws}) > 0) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TOTAL_ONDRAWS'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:to_string(erlang:get({This, totalOnDraws}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ONDRAWS_RATE'})),
                DrawsOverTime = allbinary_java:to_string((erlang:get({This, totalOnDraws}) div erlang:get({local, ?MODULE, 'N66937', totalTime}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, DrawsOverTime);
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false ->
            throw({'$return', erlang:get({This, 'NOT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

