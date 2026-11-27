% Generated Code Do Not Modify
% package org.allbinary.android.ToastUtil
% import android.content.Context
% import android.view.View
% import android.widget.Toast
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.android.ToastUtil

-module('MakeToast').
-allbinary_package('org.allbinary.android.ToastUtil').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, context, undefined),
    allbinary_java:init_field(This, string, undefined),
    allbinary_java:init_field(This, time, 0),
    ok.


new(Context, String, Time) when (is_list(String) orelse String =:= undefined), is_integer(Time) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Context, String, Time),
    This.

'$init'(This, Context, String, Time) when (is_list(String) orelse String =:= undefined), is_integer(Time) ->
    init_fields(This),
        erlang:put({This, context}, Context),
        erlang:put({This, string}, String),
        erlang:put({This, time}, Time).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            (fun(Target_N66067) -> (erlang:get({Target_N66067, '$class'})):show(Target_N66067) end)('Toast':makeText(erlang:get({This, context}), erlang:get({This, string}), erlang:get({This, time})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

