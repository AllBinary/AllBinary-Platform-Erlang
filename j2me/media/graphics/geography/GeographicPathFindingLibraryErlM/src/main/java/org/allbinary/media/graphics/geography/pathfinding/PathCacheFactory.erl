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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('PathCacheFactory').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, pathFactory}, 'PathCacheFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'basicArrayListUtil_pPathCacheFactory'}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, 'hashtable_pPathCacheFactory'}, (fun(Target_N65808) -> (erlang:get({Target_N65808, '$class'})):createHashtable(Target_N65808) end)('StdUtil':getInstance())),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('PathCacheFactory', pathFactory)).

getSize(This) ->
        (fun(Target_N65949) -> (erlang:get({Target_N65949, '$class'})):size(Target_N65949) end)(erlang:get({This, 'hashtable_pPathCacheFactory'})).

add(This, PathId, List) ->
        (fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):put(Target_N65998, PathId, List) end)(erlang:get({This, 'hashtable_pPathCacheFactory'})).

remove(This, PathId) ->
        (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):remove(Target_N66116, PathId) end)(erlang:get({This, 'hashtable_pPathCacheFactory'})).

% throws Exception
removeAll(This) ->
        (fun(Target_N66202) -> (erlang:get({Target_N66202, '$class'})):clear(Target_N66202) end)(erlang:get({This, 'hashtable_pPathCacheFactory'})),
        case ((fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):size(Target_N66229) end)(erlang:get({This, 'hashtable_pPathCacheFactory'})) > 0) of
            true ->
            erlang:error({'Exception', "Did not clear"});
            false -> ok
        end.

% throws Exception
getOrCreate(This, PathIdInteger) ->
        erlang:put({local, ?MODULE, 'N66312', listCanBeNull}, (fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):get(Target_N66331, PathIdInteger) end)(erlang:get({This, 'hashtable_pPathCacheFactory'}))),
        case (erlang:get({local, ?MODULE, 'N66312', listCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66312', listCanBeNull}, (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):getImmutableInstance(Target_N66416) end)(erlang:get({This, 'basicArrayListUtil_pPathCacheFactory'})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66312', listCanBeNull}).

