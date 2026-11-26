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
% package org.allbinary.input.automation.module.game.test
% import javax.swing.JPanel
% import org.allbinary.input.automation.module.AbstractInputAutomationFactory
% import org.allbinary.input.automation.module.InputAutomationModuleData
% import org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel
% import org.allbinary.thread.RunnableInterface

-module('TestModuleFactory').
-allbinary_package('org.allbinary.input.automation.module.game.test').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractInputAutomationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractInputAutomationFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, allbinary_java:string_concat(["Test New Game", erlang:get(allbinary_java:static_key('InputAutomationModuleData', 'MODULE_NAME_END'))])),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, blankModuleConfigurationJPanel, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbstractInputAutomationFactory':'$init'(This, erlang:get(allbinary_java:static_key('TestModuleFactory', 'NAME')), 'BlankModuleConfigurationJPanel':new()),
        init_fields(This).

getName(This) ->
        erlang:get(allbinary_java:static_key('TestModuleFactory', 'NAME')).

getConfigurationJPanel(This) ->
        erlang:get({This, blankModuleConfigurationJPanel}).

% throws Exception
getInstance(This) ->
        undefined.

