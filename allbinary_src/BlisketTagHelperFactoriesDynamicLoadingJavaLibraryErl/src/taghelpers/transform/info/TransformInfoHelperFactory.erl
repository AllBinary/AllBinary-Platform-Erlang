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
% package taghelpers.transform.info
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.system.security.licensing.LicensingException
% import admin.taghelpers.TagHelperFactoryInterface
% import admin.taghelpers.HelperFactory

-module('TransformInfoHelperFactory').
-allbinary_package('taghelpers.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperFactoryInterface
-allbinary_implements(['TagHelperFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "taghelpers.transform.info.TransformInfoHelper"),
    erlang:put({?MODULE, 'FACTORYNAME'}, "TransformInfoHelperFactory"),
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
        'HelperFactory':getInstance(erlang:get(allbinary_java:static_key('TransformInfoHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('TransformInfoHelperFactory', 'CLASSNAME')), HashMap, PageContext).

