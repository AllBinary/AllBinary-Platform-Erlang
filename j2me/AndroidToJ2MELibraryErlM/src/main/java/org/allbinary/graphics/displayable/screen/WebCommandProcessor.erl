%
% AllBinary Open License Version 1
% Copyright (c) 2022 AllBinary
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
% package org.allbinary.graphics.displayable.screen
% import android.content.Context
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import android.content.Intent
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('WebCommandProcessor').
-allbinary_package('org.allbinary.graphics.displayable.screen').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'WebCommandProcessor':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, aboutCommandProcessor}, 'AboutCommandProcessor':getInstance()),
    erlang:put({This, 'WEB_VIEW_ACTIVITY'}, "org.allbinary.android.activity.WebViewActivity"),
    erlang:put({This, list}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('WebCommandProcessor', instance)).

process(This, MidletCommandListener, Command, Canvas) ->
        try
            Context = (fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):getContext(Target_N66171) end)(erlang:get({This, aboutCommandProcessor})),
            Intent = 'Intent':new(Context, (fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):loadClass(Target_N66258, erlang:get({This, 'WEB_VIEW_ACTIVITY'})) end)((fun(Target_N66265) -> (erlang:get({Target_N66265, '$class'})):getClassClassLoader(Target_N66265, This) end)('TsUtil':getInstance()))),
            (erlang:get({Intent, '$class'})):putExtra(Intent, erlang:get({erlang:get({This, aboutCommandProcessor}), 'URL'}), (fun(Target_N66370) -> (erlang:get({Target_N66370, '$class'})):removeAt(Target_N66370, 0) end)(erlang:get({This, list}))),
            (erlang:get({Intent, '$class'})):setFlags(Intent, erlang:get(allbinary_java:static_key('Intent', 'FLAG_ACTIVITY_NEW_TASK'))),
            (erlang:get({Context, '$class'})):startActivity(Context, Intent)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):put(Target_N66543, erlang:get({CommonStrings, 'EXCEPTION'}), This, "process", E) end)(erlang:get({This, logUtil}))
        end.

