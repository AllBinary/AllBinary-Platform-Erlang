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
% package org.allbinary.logic.util.cache
% import jsinterop.annotations.JsType
% import org.allbinary.string.CommonStrings
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('IndexedBasicArrayListCache').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheInterface
-allbinary_super(['BaseBasicArrayListCache']).
-allbinary_implements(['CacheInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseBasicArrayListCache', Function, Arguments).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, size}, 0),
    erlang:put({This, index}, 0),
    ok.


% throws Exception
createCache(Size) when is_integer(Size) ->
        IndexedBasicArrayListCache = 'IndexedBasicArrayListCache':new(),
        (erlang:get({IndexedBasicArrayListCache, '$class'})):init(IndexedBasicArrayListCache, Size),
        IndexedBasicArrayListCache;
createCache(Argument1) ->
    'BaseBasicArrayListCache':createCache(Argument1).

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

% throws Exception
init(This, Size) when is_integer(Size) ->
        case (erlang:get({This, size}) < Size) of
            true ->
            (fun(Target_N66084) -> (erlang:get({Target_N66084, '$class'})):ensureCapacity(Target_N66084, Size) end)(erlang:get({This, list})),
            lists:foreach(fun(Index) ->
                (erlang:get({This, '$class'})):addDefault(This)
            end, lists:seq((Size - 1), erlang:get({This, size}), -1)),
            erlang:put({This, size}, Size);
            false -> ok
        end;
init(This, Argument1) ->
    'BaseBasicArrayListCache':init(This, Argument1).

getAt(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({erlang:get({This, list}), objectArray}));
getAt(This, Argument1) ->
    'BaseBasicArrayListCache':getAt(This, Argument1).

% throws Exception
addDefault(This) ->
        ok.

% throws Exception
addObject(This, AnyType) ->
        (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):add(Target_N66456, AnyType) end)(erlang:get({This, list})).

% throws Exception
add(This, CacheableInterface) ->
        (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):add(Target_N66557, CacheableInterface) end)(erlang:get({This, list})).

% throws Exception
addArray(This, CacheableInterfaces) when (is_tuple(CacheableInterfaces) orelse CacheableInterfaces =:= undefined) ->
        erlang:error({'Exception', "No Imple"});
addArray(This, Argument1) ->
    'BaseBasicArrayListCache':addArray(This, Argument1).

clear(This) ->
        erlang:put({This, index}, 0).

