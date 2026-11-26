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
% import org.allbinary.util.BasicArrayList

-module('BasicArrayListPool').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractArrayListPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractArrayListPool', Function, Arguments).

init_fields(This) ->
    ok.


new(CacheableInterfaceFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CacheableInterfaceFactoryInterface),
    This.

'$init'(This, CacheableInterfaceFactoryInterface) ->
        'AbstractArrayListPool':'$init'(This, CacheableInterfaceFactoryInterface),
        init_fields(This).

clear(This) ->
        (fun(Target_N65693) -> (erlang:get({Target_N65693, '$class'})):clear(Target_N65693) end)(erlang:get({This, buffers})).

% throws Exception
remove(This, Key) ->
        try
        Size = (fun(Target_N65760) -> (erlang:get({Target_N65760, '$class'})):size(Target_N65760) end)(erlang:get({This, buffers})),
        case (Size > 0) of
            true ->
            throw({'$return', (fun(Target_N65863) -> (erlang:get({Target_N65863, '$class'})):removeAt(Target_N65863, (Size - 1)) end)(erlang:get({This, buffers}))});
            false ->
            throw({'$return', (fun(Target_N65819) -> (erlang:get({Target_N65819, '$class'})):getInstance(Target_N65819, Key) end)(erlang:get({This, cacheableInterfaceFactoryInterface}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addAll(This, UsedList) ->
        erlang:put({local, ?MODULE, 'N65979', index}, (erlang:get({UsedList, '$class'})):size(UsedList)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65979', index}, erlang:get({local, ?MODULE, 'N65979', index}) - 1), erlang:get({local, ?MODULE, 'N65979', index}) end >= 0) of true ->
            AnyType = array:get(erlang:get({local, ?MODULE, 'N65979', index}), erlang:get({UsedList, objectArray})),
            (erlang:get({This, '$class'})):add(This, AnyType),
            Loop();
        false -> ok end end)(),
        (erlang:get({UsedList, '$class'})):clear(UsedList).

% throws Exception
releaseUsedBackToPool(This, UsedList) ->
        erlang:put({local, ?MODULE, 'N66219', index}, (erlang:get({UsedList, '$class'})):size(UsedList)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66219', index}, erlang:get({local, ?MODULE, 'N66219', index}) - 1), erlang:get({local, ?MODULE, 'N66219', index}) end >= 0) of true ->
            List = array:get(erlang:get({local, ?MODULE, 'N66219', index}), erlang:get({UsedList, objectArray})),
            case ((erlang:get({List, '$class'})):size(List) =:= 0) of
                true ->
                (erlang:get({UsedList, '$class'})):removeAt(UsedList, erlang:get({local, ?MODULE, 'N66219', index})),
                (erlang:get({This, '$class'})):add(This, List);
                false -> ok
            end,
            Loop();
        false -> ok end end)().

