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
% package org.allbinary.logic.system.os
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('OperatingSystemFactory').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OperatingSystemFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, genericOperatingSystem}, erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OperatingSystemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getOperatingSystemInstance(This) ->
        CommonStrings = 'CommonStrings':getInstance(),
        try
            OsString = (fun(Target_N65984) -> (erlang:get({Target_N65984, '$class'})):toString(Target_N65984) end)((fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):append(Target_N65991, (fun(Target_N66027) -> (erlang:get({Target_N66027, '$class'})):toString(Target_N66027) end)(erlang:get({This, genericOperatingSystem}))) end)((fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):append(Target_N65998, "OperatingSystem Info: ") end)('StringMaker':new()))),
            io:format("~ts~n", [allbinary_java:to_string(OsString)]),
            (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):putF(Target_N66111, OsString, This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):put(Target_N66176, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({This, genericOperatingSystem}).

