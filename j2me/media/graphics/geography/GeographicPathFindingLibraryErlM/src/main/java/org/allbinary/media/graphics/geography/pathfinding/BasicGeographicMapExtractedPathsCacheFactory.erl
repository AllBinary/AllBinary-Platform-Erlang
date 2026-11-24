% Generated Code Do Not Modify
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.util.cache.BaseBasicArrayListCache
% import org.allbinary.util.BasicArrayListS

-module('BasicGeographicMapExtractedPathsCacheFactory').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseBasicArrayListCache']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseBasicArrayListCache', Function, Arguments).

static_init() ->
    put({?MODULE, instance}, 'BasicGeographicMapExtractedPathsCacheFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, maxConcurrentPaths, 0),
    allbinary_java:init_field(This, maxPaths, 0),
    ok.


getInstance() ->
        get(allbinary_java:static_key('BasicGeographicMapExtractedPathsCacheFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseBasicArrayListCache':'$init'(This),
    init_fields(This),
        ok.

init(This, MaxConcurrentPaths, MaxPaths) when is_integer(MaxConcurrentPaths), is_integer(MaxPaths) ->
        case (MaxConcurrentPaths =/= get({This, maxConcurrentPaths})) of
            true ->
            lists:foreach(fun(Index) ->
                (get({get({This, list}), '$class'})):add(get({This, list}), 'BasicArrayListS':new(MaxPaths))
            end, lists:seq(MaxConcurrentPaths, get({This, maxConcurrentPaths}), -1)),
            put({This, maxConcurrentPaths}, MaxConcurrentPaths);
            false -> ok
        end,
        put({This, maxPaths}, MaxPaths);
init(This, Argument1, Argument2) ->
    'BaseBasicArrayListCache':init(This, Argument1, Argument2).

getPaths(This) ->
        try
        case ((get({get({This, list}), '$class'})):size(get({This, list})) > 0) of
            true ->
            throw({'$return', (get({get({This, list}), '$class'})):removeAt(get({This, list}), 0)});
            false ->
            throw({'$return', 'BasicArrayListS':new(get({This, maxPaths}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

release(This, List) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N66313) -> (get({Target_N66313, '$class'})):release(Target_N66313, (get({List, '$class'})):get(List, Index)) end)('BasicGeographicMapExtractedPathCacheFactory':getInstance())
        end, lists:seq(((get({List, '$class'})):size(List) - 1), 0, -1)),
        (get({List, '$class'})):clear(List),
        (get({get({This, list}), '$class'})):add(get({This, list}), List).

