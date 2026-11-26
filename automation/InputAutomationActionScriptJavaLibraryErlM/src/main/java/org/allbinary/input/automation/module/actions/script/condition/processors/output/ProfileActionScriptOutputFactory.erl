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
% package org.allbinary.input.automation.module.actions.script.condition.processors.output
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.w3c.dom.Node

-module('ProfileActionScriptOutputFactory').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output').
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
getInstance(Node) ->
        erlang:put({local, ?MODULE, 'N65691', profileActionScriptOutputInterface}, undefined),
        case ('DomSearchHelper':getNodeNoThrow(erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)) =/= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65691', profileActionScriptOutputInterface}, 'ImageActionScriptOutput':new(Node));
            false ->
            erlang:error({'Exception', "No Such ActionScript Output"})
        end,
        erlang:get({local, ?MODULE, 'N65691', profileActionScriptOutputInterface}).

