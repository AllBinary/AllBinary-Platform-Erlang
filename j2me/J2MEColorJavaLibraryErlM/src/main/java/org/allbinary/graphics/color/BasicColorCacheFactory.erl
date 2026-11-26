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
% package org.allbinary.graphics.color
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('BasicColorCacheFactory').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicColorCacheFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, hashtable}, (fun(Target_N65756) -> (erlang:get({Target_N65756, '$class'})):createHashtable(Target_N65756) end)('StdUtil':getInstance())),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicColorCacheFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

add(This, BasicDefaultColor) ->
        (fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):put(Target_N65843, (erlang:get({BasicDefaultColor, '$class'})):intValue(BasicDefaultColor), BasicDefaultColor) end)(erlang:get({This, hashtable})).

getAndOrCreate(This, Integer) ->
        erlang:put({local, ?MODULE, 'N65953', basicColor}, (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):get(Target_N65975, Integer) end)(erlang:get({This, hashtable}))),
        case (erlang:get({local, ?MODULE, 'N65953', basicColor}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65953', basicColor}, (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):createInstance(Target_N66069, (erlang:get({Integer, '$class'})):intValue(Integer)) end)('BasicColorFactory':getInstance())),
            (fun(Target_N66117) -> (erlang:get({Target_N66117, '$class'})):put(Target_N66117, Integer, erlang:get({local, ?MODULE, 'N65953', basicColor})) end)(erlang:get({This, hashtable}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65953', basicColor}).

