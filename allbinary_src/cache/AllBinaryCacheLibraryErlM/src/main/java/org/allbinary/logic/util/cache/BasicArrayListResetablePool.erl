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

-module('BasicArrayListResetablePool').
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
        ok.

% throws Exception
remove(This, Key) ->
        try
        Size = (fun(Target_N65705) -> (erlang:get({Target_N65705, '$class'})):size(Target_N65705) end)(erlang:get({This, buffers})),
        case (Size > 0) of
            true ->
            throw({'$return', (fun(Target_N65808) -> (erlang:get({Target_N65808, '$class'})):removeAt(Target_N65808, (Size - 1)) end)(erlang:get({This, buffers}))});
            false ->
            throw({'$return', (fun(Target_N65764) -> (erlang:get({Target_N65764, '$class'})):getInstance(Target_N65764, Key) end)(erlang:get({This, cacheableInterfaceFactoryInterface}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

