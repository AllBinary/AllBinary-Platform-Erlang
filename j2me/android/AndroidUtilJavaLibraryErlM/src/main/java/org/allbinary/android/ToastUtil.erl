% Generated Code Do Not Modify
% package org.allbinary.android
% import android.content.Context
% import android.view.View
% import android.widget.Toast
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ToastUtil').
-allbinary_package('org.allbinary.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ToastUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ToastUtil', instance)).

makeToast(This, View, Context, Message, Time) when (is_list(Message) orelse Message =:= undefined), is_integer(Time) ->
        (erlang:get({View, '$class'})):post(View, 'MakeToast':new(Context, Message, Time)).
% Java nested class MakeToast: move it to its own module 'MakeToast'

