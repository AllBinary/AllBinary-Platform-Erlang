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

-module('SystemProperties').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SystemProperties':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'OS_NAME'}, "os.name"),
    erlang:put({This, 'OS_ARCH'}, "os.arch"),
    erlang:put({This, 'OS_VERSION'}, "os.version"),
    erlang:put({This, 'USER_HOME'}, "user.home"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SystemProperties', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getName(This) ->
        'System':getProperty(erlang:get({This, 'OS_NAME'})).

getArch(This) ->
        'System':getProperty(erlang:get({This, 'OS_ARCH'})).

getVersion(This) ->
        'System':getProperty(erlang:get({This, 'OS_VERSION'})).

getUserHomePath(This) ->
        'System':getProperty(erlang:get({This, 'USER_HOME'})).

