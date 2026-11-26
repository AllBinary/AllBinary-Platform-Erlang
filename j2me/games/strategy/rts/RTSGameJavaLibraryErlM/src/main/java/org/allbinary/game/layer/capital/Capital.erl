% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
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
% package org.allbinary.game.layer.capital

-module('Capital').
-allbinary_package('org.allbinary.game.layer.capital').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, value, 0),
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

getTotalMoney(This) ->
        erlang:get({This, value}).

removeMoney(This, Points) when is_integer(Points) ->
        erlang:put({This, value}, (erlang:get({This, value}) - Points)).

addMoney(This, Points) when is_integer(Points) ->
        erlang:put({This, value}, (erlang:get({This, value}) + Points)).

