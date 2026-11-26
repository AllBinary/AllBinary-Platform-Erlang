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
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHud

-module('HudCapital').
-allbinary_package('org.allbinary.game.layer.capital').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Capital']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Capital', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, capitalGraphic, undefined),
    ok.


new(MoneyGraphic) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MoneyGraphic),
    This.

'$init'(This, MoneyGraphic) ->
    'Capital':'$init'(This),
    init_fields(This),
        erlang:put({This, capitalGraphic}, MoneyGraphic).

removeMoney(This, Points) when is_integer(Points) ->
        'Capital':removeMoney(This, Points),
        (fun(Target_N65781) -> (erlang:get({Target_N65781, '$class'})):reduce(Target_N65781, Points) end)(erlang:get({This, capitalGraphic}));
removeMoney(This, Argument1) ->
    'Capital':removeMoney(This, Argument1).

getTotalMoney(This) ->
        (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):get(Target_N65867) end)(erlang:get({This, capitalGraphic})).

addMoney(This, Points) when is_integer(Points) ->
        'Capital':addMoney(This, Points),
        (fun(Target_N65953) -> (erlang:get({Target_N65953, '$class'})):add(Target_N65953, Points) end)(erlang:get({This, capitalGraphic}));
addMoney(This, Argument1) ->
    'Capital':addMoney(This, Argument1).

