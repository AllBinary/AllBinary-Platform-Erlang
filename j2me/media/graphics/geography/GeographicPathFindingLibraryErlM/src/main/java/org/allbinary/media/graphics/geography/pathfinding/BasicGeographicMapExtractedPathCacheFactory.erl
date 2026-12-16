% Generated Code Do Not Modify
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.logic.util.cache.BaseBasicArrayListCache
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListS

-module('BasicGeographicMapExtractedPathCacheFactory').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseBasicArrayListCache']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseBasicArrayListCache', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicGeographicMapExtractedPathCacheFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory', 0),
    allbinary_java:init_field(This, 'maxPaths_pBasicGeographicMapExtractedPathCacheFactory', 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicGeographicMapExtractedPathCacheFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseBasicArrayListCache':'$init'(This),
    init_fields(This),
        ok.

init(This, MaxConcurrentPaths, MaxPaths) when is_integer(MaxConcurrentPaths), is_integer(MaxPaths) ->
        case (MaxConcurrentPaths =/= erlang:get({This, 'maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory'})) of
            true ->
            lists:foreach(fun(Index) ->
                (fun(Target_N65918) -> (erlang:get({Target_N65918, '$class'})):add(Target_N65918, 'BasicArrayListS':new(MaxPaths)) end)(erlang:get({This, list}))
            end, allbinary_java:seq(MaxConcurrentPaths, erlang:get({This, 'maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory'}), -1)),
            erlang:put({This, 'maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory'}, MaxConcurrentPaths);
            false -> ok
        end,
        erlang:put({This, 'maxPaths_pBasicGeographicMapExtractedPathCacheFactory'}, MaxPaths);
init(This, Argument1, Argument2) ->
    'BaseBasicArrayListCache':init(This, Argument1, Argument2).

getPath(This) ->
        try
        case ((fun(Target_N66161) -> (erlang:get({Target_N66161, '$class'})):size(Target_N66161) end)(erlang:get({This, list})) > 0) of
            true ->
            throw({'$return', (fun(Target_N66233) -> (erlang:get({Target_N66233, '$class'})):removeAt(Target_N66233, 0) end)(erlang:get({This, list}))});
            false ->
            throw({'$return', 'BasicArrayListS':new(erlang:get({This, 'maxPaths_pBasicGeographicMapExtractedPathCacheFactory'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

release(This, List) ->
        (erlang:get({List, '$class'})):clear(List),
        (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):add(Target_N66325, List) end)(erlang:get({This, list})).

