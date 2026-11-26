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
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('CategoryRequestHelperFactory').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperFactoryInterface
-allbinary_implements(['TagHelperFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "admin.taghelpers.CategoryRequestHelper"),
    erlang:put({?MODULE, 'FACTORYNAME'}, "CategoryRequestHelperFactory"),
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
        'HelperFactory':getInstance(erlang:get(allbinary_java:static_key('CategoryRequestHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('CategoryRequestHelperFactory', 'CLASSNAME')), HashMap, PageContext).

