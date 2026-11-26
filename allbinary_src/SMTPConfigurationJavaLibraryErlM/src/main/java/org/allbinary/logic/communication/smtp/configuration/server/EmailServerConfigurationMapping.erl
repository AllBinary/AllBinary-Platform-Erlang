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
% package org.allbinary.logic.communication.smtp.configuration.server
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.StdUtil

-module('EmailServerConfigurationMapping').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.server').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, emailServerConfigurationInterface, undefined),
    ok.


new(EmailServerConfigurationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, EmailServerConfigurationInterface),
    This.

'$init'(This, EmailServerConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, emailServerConfigurationInterface}, EmailServerConfigurationInterface).

toHashMap(This) ->
        HashMap = (fun(Target_N65853) -> (erlang:get({Target_N65853, '$class'})):createHashMap(Target_N65853) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'SERVER')), (fun(Target_N65929) -> (erlang:get({Target_N65929, '$class'})):getSmtpServer(Target_N65929) end)(erlang:get({This, emailServerConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'ACCOUNT')), (fun(Target_N65987) -> (erlang:get({Target_N65987, '$class'})):getAccountName(Target_N65987) end)(erlang:get({This, emailServerConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'PASSWORD')), (fun(Target_N66045) -> (erlang:get({Target_N66045, '$class'})):getPassword(Target_N66045) end)(erlang:get({This, emailServerConfigurationInterface}))),
        HashMap.

% throws Exception
getKey(This) ->
        erlang:get(allbinary_java:static_key('EmailServerConfigurationData', 'NAME')).

% throws Exception
toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):getSmtpServer(Target_N66229) end)(erlang:get({This, emailServerConfigurationInterface}))),
        Vector.

