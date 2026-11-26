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
% import org.allbinary.android.activity.NullProgressActivity
% import org.allbinary.android.activity.ProgressActivityInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('AndroidTitleProgressBar').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProgressCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProgressCanvas', Function, Arguments).

init_fields(This) ->
    erlang:put({This, showTitleProgressBarRunnable}, 'ShowTitleProgressBarRunnable':new(This)),
    erlang:put({This, dismissTitleProgressBarRunnable}, 'DismissTitleProgressBarRunnable':new(This)),
    erlang:put({This, progressDialogPortionSetProgressRunnable}, 'TitleProgressBarPortionSetProgressRunnable':new(This)),
    erlang:put({This, progressDialogSetProgressRunnable}, 'TitleProgressBarSetProgressRunnable':new(This)),
    erlang:put({This, progressActivity}, erlang:get(allbinary_java:static_key('NullProgressActivity', 'NULL_PROGRESS_ACTIVITY'))),
    erlang:put({This, portion}, 0),
    ok.


new(Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'ProgressCanvas':'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This).

init(This, Activity) ->
        erlang:put({This, progressActivity}, Activity).

isInitialized(This) ->
        try
        case (erlang:get({This, progressActivity}) =/= erlang:get(allbinary_java:static_key('NullProgressActivity', 'NULL_PROGRESS_ACTIVITY'))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

start(This) ->
        try
            (fun(Target_N68240) -> (erlang:get({Target_N68240, '$class'})):putF(Target_N68240, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            'ProgressCanvas':start(This),
            (fun(Target_N68322) -> (erlang:get({Target_N68322, '$class'})):runOnUiThread(Target_N68322, erlang:get({This, showTitleProgressBarRunnable})) end)(erlang:get({This, progressActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68375) -> (erlang:get({Target_N68375, '$class'})):put(Target_N68375, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

'end'(This) ->
        try
            (fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):putF(Target_N68516, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N68583) -> (erlang:get({Target_N68583, '$class'})):runOnUiThread(Target_N68583, erlang:get({This, dismissTitleProgressBarRunnable})) end)(erlang:get({This, progressActivity})),
            'ProgressCanvas':'end'(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):put(Target_N68651, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

addPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        try
            'ProgressCanvas':addPortion(This, Value, Text, Index),
            erlang:put({This, portion}, Value),
            (fun(Target_N68866) -> (erlang:get({Target_N68866, '$class'})):runOnUiThread(Target_N68866, erlang:get({This, progressDialogPortionSetProgressRunnable})) end)(erlang:get({This, progressActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):put(Target_N68915, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addPortion(This, Argument1, Argument2, Argument3) ->
    'ProgressCanvas':addPortion(This, Argument1, Argument2, Argument3).

addNormalPortion(This, Value, Text) when is_integer(Value), (is_list(Text) orelse Text =:= undefined) ->
        try
            'ProgressCanvas':addNormalPortion(This, Value, Text),
            erlang:put({This, portion}, Value),
            (fun(Target_N69160) -> (erlang:get({Target_N69160, '$class'})):runOnUiThread(Target_N69160, erlang:get({This, progressDialogPortionSetProgressRunnable})) end)(erlang:get({This, progressActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69209) -> (erlang:get({Target_N69209, '$class'})):put(Target_N69209, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'ADD_PORTION'}), E) end)(erlang:get({This, logUtil}))
        end;
addNormalPortion(This, Argument1, Argument2) ->
    'ProgressCanvas':addNormalPortion(This, Argument1, Argument2).

setValue(This, Value) when is_integer(Value) ->
        try
            'ProgressCanvas':setValue(This, Value),
            (fun(Target_N69401) -> (erlang:get({Target_N69401, '$class'})):runOnUiThread(Target_N69401, erlang:get({This, progressDialogSetProgressRunnable})) end)(erlang:get({This, progressActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69450) -> (erlang:get({Target_N69450, '$class'})):put(Target_N69450, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setValue", E) end)(erlang:get({This, logUtil}))
        end;
setValue(This, Argument1) ->
    'ProgressCanvas':setValue(This, Argument1).

waitUntilDisplayed(This) ->
        ok.

paint(This, Graphics) ->
        ok.
% Java nested class TitleProgressBarSetProgressRunnable: move it to its own module 'TitleProgressBarSetProgressRunnable'
% Java nested class TitleProgressBarPortionSetProgressRunnable: move it to its own module 'TitleProgressBarPortionSetProgressRunnable'
% Java nested class ShowTitleProgressBarRunnable: move it to its own module 'ShowTitleProgressBarRunnable'
% Java nested class DismissTitleProgressBarRunnable: move it to its own module 'DismissTitleProgressBarRunnable'

