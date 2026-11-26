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
% package org.allbinary.logic.java.exception
% import java.io.ByteArrayOutputStream

-module('ExceptionUtil').
-allbinary_package('org.allbinary.logic.java.exception').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ExceptionUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PRETEND_EXCEPTION'}, {'Exception', "Not Really An Exception"}),
    erlang:put({This, 'NONE'}, "No Stack Trace"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ExceptionUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getStackTrace(This, E) ->
        try
        Bs = 'ByteArrayOutputStream':new(),
        io:format("~p~n", [E]),
        Output = (erlang:get({Bs, '$class'})):toString(Bs),
        case (Output =/= undefined) of
            true ->
            throw({'$return', allbinary_java:to_string(Output)});
            false -> ok
        end,
        erlang:get({This, 'NONE'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

