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
% package org.allbinary.input.automation.actions.script.condition
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.w3c.dom.Node

-module('ProfileActionScriptConditionFactory').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(Node) ->
        put({local, profileActionScriptConditionInterface}, undefined),
        case ('DomSearchHelper':getNodeNoThrow(get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'NAME')), (get({Node, '$class'})):getChildNodes(Node)) =/= undefined) of
            true ->
            put({local, profileActionScriptConditionInterface}, 'ColorAtActionScriptCondition':new(Node));
            false ->
            case ('DomSearchHelper':getNodeNoThrow(get(allbinary_java:static_key('TimeIntervalActionScriptConditionData', 'NAME')), (get({Node, '$class'})):getChildNodes(Node)) =/= undefined) of
            true ->
            put({local, profileActionScriptConditionInterface}, 'TimeIntervalActionScriptCondition':new(Node));
            false ->
            case ('DomSearchHelper':getNodeNoThrow(get(allbinary_java:static_key('AlwaysActionScriptConditionData', 'NAME')), (get({Node, '$class'})):getChildNodes(Node)) =/= undefined) of
            true ->
            put({local, profileActionScriptConditionInterface}, 'AlwaysActionScriptCondition':new(Node));
            false -> ok
        end
        end
        end,
        get({local, profileActionScriptConditionInterface}).

