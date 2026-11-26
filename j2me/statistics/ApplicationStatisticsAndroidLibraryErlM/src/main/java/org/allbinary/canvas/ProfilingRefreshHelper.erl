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
% import org.allbinary.logic.string.StringMaker

-module('ProfilingRefreshHelper').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AndroidGameStatistics']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AndroidGameStatistics', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'ProfilingRefreshHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, firstTime}, true),
    allbinary_java:init_field(This, bestFrameProcessingTime, 0),
    allbinary_java:init_field(This, worstFrameProcessingTime, 0),
    allbinary_java:init_field(This, frameProcessingTimeElapsed, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ProfilingRefreshHelper', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AndroidGameStatistics':'$init'(This),
    init_fields(This),
        ok.

initView(This, View) ->
        'AndroidGameStatistics':initView(This, View),
        erlang:put({This, frameProcessingTimeElapsed}, (fun(Target_N65925) -> (erlang:get({Target_N65925, '$class'})):getStartTime(Target_N65925) end)((erlang:get({This, '$class'})):getTimeDelayHelper(This))),
        erlang:put({This, bestFrameProcessingTime}, 'Integer':'MAX_VALUE'()),
        erlang:put({This, worstFrameProcessingTime}, 0).

nextFrame(This) ->
        erlang:put({This, frameProcessingTimeElapsed}, (erlang:system_time(millisecond) - erlang:get({This, frameProcessingTimeElapsed}))),
        case (erlang:get({This, firstTime}) =/= true) of
            true ->
            case (erlang:get({This, frameProcessingTimeElapsed}) > erlang:get({This, worstFrameProcessingTime})) of
                true ->
                erlang:put({This, worstFrameProcessingTime}, erlang:get({This, frameProcessingTimeElapsed}));
                false -> ok
            end,
            case (erlang:get({This, frameProcessingTimeElapsed}) < erlang:get({This, bestFrameProcessingTime})) of
                true ->
                erlang:put({This, bestFrameProcessingTime}, erlang:get({This, frameProcessingTimeElapsed}));
                false -> ok
            end;
            false ->
            erlang:put({This, firstTime}, false)
        end,
        'AndroidGameStatistics':nextFrame(This).

toString(This) ->
        (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):toString(Target_N66378) end)((fun(Target_N66385) -> (erlang:get({Target_N66385, '$class'})):appendint(Target_N66385, erlang:get({This, bestFrameProcessingTime})) end)((fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):append(Target_N66392, " Best: ") end)((fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):appendint(Target_N66399, erlang:get({This, worstFrameProcessingTime})) end)((fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):append(Target_N66406, " Worst: ") end)((fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):append(Target_N66413, 'AndroidGameStatistics':toString(This)) end)('StringMaker':new())))))).

