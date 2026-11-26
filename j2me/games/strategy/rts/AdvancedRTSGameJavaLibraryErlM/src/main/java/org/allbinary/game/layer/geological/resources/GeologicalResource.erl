% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.geological.resources

-module('GeologicalResource').
-allbinary_package('org.allbinary.game.layer.geological.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, total, 0),
    allbinary_java:init_field(This, initTotal, 0),
    ok.


new(InitTotal) when is_integer(InitTotal) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InitTotal),
    This.

'$init'(This, InitTotal) when is_integer(InitTotal) ->
    init_fields(This),
        erlang:put({This, initTotal}, InitTotal),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        (erlang:get({This, '$class'})):setTotal(This, erlang:get({This, initTotal})).

add(This, Value) when is_integer(Value) ->
        Max = 'Integer':'MAX_VALUE'(),
        case (((erlang:get({This, '$class'})):getTotal(This) + Value) > Max) of
            true ->
            (erlang:get({This, '$class'})):setTotal(This, Max);
            false ->
            (erlang:get({This, '$class'})):setTotal(This, ((erlang:get({This, '$class'})):getTotal(This) + Value))
        end.

remove(This, Value) when is_integer(Value) ->
        case (((erlang:get({This, '$class'})):getTotal(This) - Value) < 0) of
            true ->
            (erlang:get({This, '$class'})):setTotal(This, 0);
            false ->
            (erlang:get({This, '$class'})):setTotal(This, ((erlang:get({This, '$class'})):getTotal(This) - Value))
        end.

getTotal(This) ->
        erlang:get({This, total}).

setTotal(This, Total) when is_integer(Total) ->
        erlang:put({This, total}, Total).

