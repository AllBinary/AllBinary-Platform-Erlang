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
% package org.allbinary.business.user.modules.configuration
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('UserConfigurationInterfaceFactory').
-allbinary_package('org.allbinary.business.user.modules.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, configurationName}, "DefaultUserConfiguration"),
    ok.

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
getInstance(Document) ->
        ConfigurationNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('UserConfigurationData', 'NAME')), (erlang:get({Document, '$class'})):getChildNodes(Document)),
        (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):getUserConfigurationInterface(Target_N66069) end)('UserConfigurationView':new(ConfigurationNode))
% unreachable Java overload getInstance(UserRole userRole) has the same guards as an earlier clause
.

% throws Exception
getInstance__LDocument_2(Document) ->
        ConfigurationNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('UserConfigurationData', 'NAME')), (erlang:get({Document, '$class'})):getChildNodes(Document)),
        (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):getUserConfigurationInterface(Target_N66069) end)('UserConfigurationView':new(ConfigurationNode)).

% throws Exception
getInstance__LUserRole_2(UserRole) ->
        AbPath = 'AbPath':new(('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'USERCONFIGURATIONPATH'})), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('UserConfigurationInterfaceFactory', configurationName)), (erlang:get({UserRole, '$class'})):toString(UserRole)]), erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})]), erlang:get(allbinary_java:static_key('UserConfigurationData', 'UNCRYPTED_EXTENSION'))])),
        DocumentString = (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):get(Target_N66364, AbPath) end)('CryptFileReader':new(erlang:get(allbinary_java:static_key('UserConfigurationData', 'UNCRYPTED_EXTENSION')), erlang:get(allbinary_java:static_key('UserConfigurationData', 'ENCRYPTED_EXTENSION')))),
        Document = 'DomDocumentHelper':create(DocumentString),
        'UserConfigurationInterfaceFactory':getInstance__LDocument_2(Document).


% throws Exception
getInstance() ->
        'UserConfiguration':new().

