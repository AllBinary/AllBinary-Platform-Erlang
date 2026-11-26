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
% package org.allbinary.logic.communication.ftp.configuration
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.StdUtil

-module('FtpConfigurationMapping').
-allbinary_package('org.allbinary.logic.communication.ftp.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, ftpConfigurationInterface, undefined),
    ok.


new(FtpConfigurationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FtpConfigurationInterface),
    This.

'$init'(This, FtpConfigurationInterface) ->
    init_fields(This),
        erlang:put({This, ftpConfigurationInterface}, FtpConfigurationInterface).

toHashMap(This) ->
        HashMap = (fun(Target_N65848) -> (erlang:get({Target_N65848, '$class'})):createHashMap(Target_N65848) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'SERVER')), (fun(Target_N65924) -> (erlang:get({Target_N65924, '$class'})):getServer(Target_N65924) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'USERNAME')), (fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):getUserName(Target_N65982) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PASSWORD')), (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):getPassword(Target_N66040) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PATH')), (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):getPath(Target_N66098) end)(erlang:get({This, ftpConfigurationInterface}))),
        HashMap.

% throws Exception
getKey(This) ->
        erlang:get(allbinary_java:static_key('FtpConfigurationData', 'NAME')).

% throws Exception
toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):getServer(Target_N66282) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):getUserName(Target_N66324) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):getPassword(Target_N66366) end)(erlang:get({This, ftpConfigurationInterface}))),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N66408) -> (erlang:get({Target_N66408, '$class'})):getPath(Target_N66408) end)(erlang:get({This, ftpConfigurationInterface}))),
        Vector.

