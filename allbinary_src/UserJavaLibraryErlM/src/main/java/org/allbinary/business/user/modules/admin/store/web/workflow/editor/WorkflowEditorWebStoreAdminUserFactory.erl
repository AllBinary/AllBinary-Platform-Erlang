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
% package org.allbinary.business.user.modules.admin.store.web.workflow.editor
% import java.util.HashMap
% import org.allbinary.business.user.UserFactoryInterface
% import org.allbinary.business.user.UserInterface

-module('WorkflowEditorWebStoreAdminUserFactory').
-allbinary_package('org.allbinary.business.user.modules.admin.store.web.workflow.editor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserFactoryInterface
-allbinary_implements(['UserFactoryInterface']).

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
getInstance(This) ->
        'WorkflowEditorWebStoreAdminUser':new().

% throws Exception
getInstance(This, HashMap) ->
        'WorkflowEditorWebStoreAdminUser':new(HashMap).

