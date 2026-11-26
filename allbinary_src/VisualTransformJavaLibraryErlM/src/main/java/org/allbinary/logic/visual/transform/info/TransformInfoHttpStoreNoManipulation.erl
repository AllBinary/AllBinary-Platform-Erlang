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
% package org.allbinary.logic.visual.transform.info
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory

-module('TransformInfoHttpStoreNoManipulation').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoHttpStore']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoHttpStore', Function, Arguments).

init_fields(This) ->
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
        'TransformInfoHttpStore':'$init'(This, PropertiesHashMap, PageContext),
        init_fields(This).

% throws Exception
setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (erlang:get({This, '$class'})):setObjectConfigFileName(This, Value),
        (erlang:get({This, '$class'})):setObjectConfigInterface(This, (fun(Target_N65845) -> (erlang:get({Target_N65845, '$class'})):getInstance(Target_N65845, This, (erlang:get({This, '$class'})):getObjectConfigFilePath(This)) end)('TransformInfoObjectConfigNoManipulationFactory':getInstance()));
setObjectConfigFile(This, Argument1) ->
    'TransformInfoHttpStore':setObjectConfigFile(This, Argument1).

% throws Exception
setObjectConfig(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:error({'Exception', "Should not set from config"});
setObjectConfig(This, Argument1) ->
    'TransformInfoHttpStore':setObjectConfig(This, Argument1).

