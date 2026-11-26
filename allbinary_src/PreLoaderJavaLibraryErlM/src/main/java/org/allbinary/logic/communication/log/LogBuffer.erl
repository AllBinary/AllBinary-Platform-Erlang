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
% package org.allbinary.logic.communication.log
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('LogBuffer').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, logEntryVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, logEntryVector}, 'BasicArrayListD':new()).

add(This, Log) ->
        (fun(Target_N65801) -> (erlang:get({Target_N65801, '$class'})):add(Target_N65801, Log) end)(erlang:get({This, logEntryVector})).

logAll(This) ->
        Size = (fun(Target_N65895) -> (erlang:get({Target_N65895, '$class'})):size(Target_N65895) end)(erlang:get({This, logEntryVector})),
        lists:foreach(fun(Index) ->
            Log = (fun(Target_N65948) -> (erlang:get({Target_N65948, '$class'})):get(Target_N65948, Index) end)(erlang:get({This, logEntryVector})),
            (fun(Target_N66006) -> (erlang:get({Target_N66006, '$class'})):putL(Target_N66006, Log) end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)).

