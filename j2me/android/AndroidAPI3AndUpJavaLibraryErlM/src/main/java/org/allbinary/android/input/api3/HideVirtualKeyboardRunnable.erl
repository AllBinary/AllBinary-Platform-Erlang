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
% package org.allbinary.android.input.api3
% import android.app.Activity
% import android.content.Context
% import android.os.IBinder
% import android.view.View
% import android.view.inputmethod.InputMethodManager
% import org.allbinary.android.activity.ViewCompositeInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('HideVirtualKeyboardRunnable').
-allbinary_package('org.allbinary.android.input.api3').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, activity, undefined),
    ok.


new(Activity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Activity),
    This.

'$init'(This, Activity) ->
    init_fields(This),
        erlang:put({This, activity}, Activity).

run(This) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            InputMethodManager = (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):getSystemService(Target_N66077, erlang:get(allbinary_java:static_key('Context', 'INPUT_METHOD_SERVICE'))) end)(erlang:get({This, activity})),
            ViewCompositeInterface = erlang:get({This, activity}),
            case (ViewCompositeInterface =:= undefined) of
                true ->
                'ForcedLogUtil':log("Activity Null", This);
                false -> ok
            end,
            View = (erlang:get({ViewCompositeInterface, '$class'})):getView(ViewCompositeInterface),
            case ((erlang:get({View, '$class'})):getWindowToken(View) =:= undefined) of
                true ->
                (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):putF(Target_N66347, "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", This, erlang:get({CommonStrings, 'RUN'})) end)(erlang:get({This, logUtil})),
                throw({'$return', ok});
                false -> ok
            end,
            Token = (erlang:get({View, '$class'})):getWindowToken(View),
            (erlang:get({InputMethodManager, '$class'})):hideSoftInputFromWindow(InputMethodManager, Token, 0)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):put(Target_N66503, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

