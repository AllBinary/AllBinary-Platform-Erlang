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
% package org.allbinary.logic.communication.http.request

-module('AbeHttpRequestInfoData').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbeHttpRequestInfoData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'HTTP_USER_AGENT'}, "HTTP_USER_AGENT"),
    erlang:put({This, 'REMOTE_ADDRESS'}, "REMOTE_ADDRESS"),
    erlang:put({This, 'REMOTE_HOST'}, "REMOTE_HOST"),
    erlang:put({This, 'REMOTE_HOST_BY_ADDRESS'}, "REMOTE_HOST_BY_ADDRESS"),
    erlang:put({This, 'REMOTE_PORT'}, "REMOTE_PORT"),
    erlang:put({This, 'REQUEST_FILE_PATH'}, "REQUEST_FILE_PATH"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbeHttpRequestInfoData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

