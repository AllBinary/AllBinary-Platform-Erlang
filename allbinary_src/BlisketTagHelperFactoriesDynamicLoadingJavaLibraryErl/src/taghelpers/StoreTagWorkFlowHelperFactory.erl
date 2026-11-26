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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import admin.taghelpers.HelperFactory
% import org.allbinary.logic.system.security.licensing.LicensingException
% import admin.taghelpers.TagHelperFactoryInterface

-module('StoreTagWorkFlowHelperFactory').
-allbinary_package('taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperFactoryInterface
-allbinary_implements(['TagHelperFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "taghelpers.StoreTagWorkFlowHelper"),
    erlang:put({?MODULE, 'FACTORYNAME'}, "taghelpers.StoreTagWorkFlowHelperFactory"),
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

% throws Exception, LicensingException
getInstance(This, PropertiesHashMap, PageContext) ->
        'HelperFactory':getInstance(erlang:get(allbinary_java:static_key('StoreTagWorkFlowHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('StoreTagWorkFlowHelperFactory', 'CLASSNAME')), PropertiesHashMap, PageContext).

