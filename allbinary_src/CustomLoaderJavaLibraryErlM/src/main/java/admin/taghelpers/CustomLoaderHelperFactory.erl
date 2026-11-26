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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory

-module('CustomLoaderHelperFactory').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperFactoryInterface
-allbinary_implements(['TagHelperFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "admin.taghelpers.CustomLoaderHelper"),
    erlang:put({?MODULE, 'FACTORYNAME'}, "CustomLoaderHelperFactory"),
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

% throws LicensingException
getInstance(This, HashMap, PageContext) ->
        AbeClientInformation = 'ServiceClientInformationInterfaceFactory':getInstance(),
        'HelperFactory':getInstance__LAbeClientInformationInterface_2LJString_2LJString_2LHashMap_2LPageContext_2(AbeClientInformation, erlang:get(allbinary_java:static_key('CustomLoaderHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('CustomLoaderHelperFactory', 'CLASSNAME')), HashMap, PageContext).

% throws LicensingException
getInstance(This, AbeClientInformation) ->
        'HelperFactory':getInstance(AbeClientInformation, erlang:get(allbinary_java:static_key('CustomLoaderHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('CustomLoaderHelperFactory', 'CLASSNAME'))).

