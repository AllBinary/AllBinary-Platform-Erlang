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
% package org.allbinary.content
% import javax.microedition.lcdui.Command
% import android.content.Intent
% import android.net.Uri
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('CommandUriAction').
-allbinary_package('org.allbinary.content').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommandUriAction':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N65952) -> (erlang:get({Target_N65952, '$class'})):createHashtable(Target_N65952) end)('StdUtil':getInstance())),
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
        erlang:get(allbinary_java:static_key('CommandUriAction', instance)).

add(This, Command, Url) when (is_list(Url) orelse Url =:= undefined) ->
        (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):put(Target_N66021, Command, Url) end)(erlang:get({This, hashtable})).

process(This, Command) ->
        try
            Intent = (erlang:get({This, '$class'})):getIntent(This, Command),
            (fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):startActivity(Target_N66186, Intent) end)((fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):getContext(Target_N66193) end)('ResourceUtil':getInstance()))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66295) -> (erlang:get({Target_N66295, '$class'})):put(Target_N66295, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

getIntent(This, Command) ->
        Url = (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):get(Target_N66442, Command) end)(erlang:get({This, hashtable})),
        Uri = 'Uri':parse(Url),
        Intent = 'Intent':new(erlang:get(allbinary_java:static_key('Intent', 'ACTION_VIEW')), Uri),
        Intent.

