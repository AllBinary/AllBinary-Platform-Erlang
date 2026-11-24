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
% package org.allbinary.graphics.j2me
% import org.allbinary.logic.communication.log.LogUtil

-module('StatusFactory').
-allbinary_package('org.allbinary.graphics.j2me').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'StatusFactory':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'SETSTATUS'}, "setStatus"),
    put({This, 'STATUS_LABEL'}, "Status: "),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('StatusFactory', instance)).

setStatusNoLog(This, Status) when (is_list(Status) orelse Status =:= undefined) ->
        (fun(Target_N65867) -> (get({Target_N65867, '$class'})):setText(Target_N65867, Status) end)(get(allbinary_java:static_key('MyFrame', statusJLabel))).

setStatus(This, Status) when (is_list(Status) orelse Status =:= undefined) ->
        (get({This, '$class'})):setStatusNoLog(This, Status),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'STATUS_LABEL'}), Status]), This, get({This, 'SETSTATUS'})).

