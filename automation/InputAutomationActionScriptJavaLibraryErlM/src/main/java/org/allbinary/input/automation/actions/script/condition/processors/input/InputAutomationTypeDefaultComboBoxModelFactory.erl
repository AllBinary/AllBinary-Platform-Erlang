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
% package org.allbinary.input.automation.actions.script.condition.processors.input
% import java.util.Set
% import javax.swing.DefaultComboBoxModel
% import org.allbinary.input.automation.robot.InputRobotFactory

-module('InputAutomationTypeDefaultComboBoxModelFactory').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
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

% throws Exception
getInstance() ->
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        Set = (fun(Target_N65755) -> (erlang:get({Target_N65755, '$class'})):keySet(Target_N65755) end)((fun(Target_N65762) -> (erlang:get({Target_N65762, '$class'})):get(Target_N65762) end)('InputRobotFactory':getInstance())),
        NameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, array:get(Index, NameArray))
        end, lists:seq(0, Size - 1)),
        DefaultComboBoxModel.

