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
% package org.allbinary.logic.java.bool

-module('BooleanFactory').
-allbinary_package('org.allbinary.logic.java.bool').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BooleanFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TRUE'}, true),
    erlang:put({This, 'FALSE'}, false),
    erlang:put({This, 'TRUE_STRING'}, (fun(Target_N65826) -> (erlang:get({Target_N65826, '$class'})):toString(Target_N65826) end)(erlang:get({This, 'TRUE'}))),
    erlang:put({This, 'FALSE_STRING'}, (fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):toString(Target_N65879) end)(erlang:get({This, 'FALSE'}))),
    erlang:put({This, 'YES'}, "yes"),
    erlang:put({This, 'NO'}, "no"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BooleanFactory', instance)).

toStringb(This, Bool) when is_boolean(Bool) ->
        try
        case Bool of
            true ->
            throw({'$return', erlang:get({This, 'TRUE_STRING'})});
            false ->
            throw({'$return', erlang:get({This, 'FALSE_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

