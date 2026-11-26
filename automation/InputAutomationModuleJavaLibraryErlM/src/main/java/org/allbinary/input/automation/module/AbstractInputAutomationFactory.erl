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
% package org.allbinary.input.automation.module
% import java.net.URL
% import javax.help.HelpSet
% import javax.swing.JPanel
% import org.allbinary.logic.java.help.JavaHelpUtil

-module('AbstractInputAutomationFactory').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputAutomationModuleFactoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputAutomationModuleFactoryInterface', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, jPanel, undefined),
    allbinary_java:init_field(This, helpSet, undefined),
    ok.


new(Name, JPanel, HelpSet) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, JPanel, HelpSet),
    This.

'$init'(This, Name, JPanel, HelpSet) when (is_list(Name) orelse Name =:= undefined) ->
    'InputAutomationModuleFactoryInterface':'$init'(This),
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, jPanel}, JPanel),
        erlang:put({This, helpSet}, HelpSet).

new(Name, JPanel) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, JPanel),
    This.

'$init'(This, Name, JPanel) when (is_list(Name) orelse Name =:= undefined) ->
    'InputAutomationModuleFactoryInterface':'$init'(This),
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, jPanel}, JPanel),
        Url = (fun(Target_N66015) -> (erlang:get({Target_N66015, '$class'})):getResource(Target_N66015, "/help/Help.hs") end)(erlang:get({This, '$class'})),
        erlang:put({This, helpSet}, (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):getHelpSet(Target_N66075, Url) end)('JavaHelpUtil':getInstance())).

getName(This) ->
        erlang:get({This, name}).

getConfigurationJPanel(This) ->
        erlang:get({This, jPanel}).

getHelpSet(This) ->
        erlang:get({This, helpSet}).

