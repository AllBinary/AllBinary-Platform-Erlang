% 
% To change this license header, choose License Headers in Project Properties. 
% To change this template file, choose Tools | Templates 
% and open the template in the editor.  
% Generated Code Do Not Modify
% package org.allbinary.input.automation.actions.script

-module('JTreeInterfaceFactory').
-allbinary_package('org.allbinary.input.automation.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'JTreeInterfaceFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, jTreeInterface, undefined),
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
        erlang:get(allbinary_java:static_key('JTreeInterfaceFactory', instance)).

set(This, JTreeInterface) ->
        erlang:put({This, jTreeInterface}, JTreeInterface).

getJTreeInterface(This) ->
        erlang:get({This, jTreeInterface}).

