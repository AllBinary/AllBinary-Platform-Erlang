% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.logic.communication.log.config.type
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('LogConfigTypeFactory').
-allbinary_package('org.allbinary.logic.communication.log.config.type').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogConfigTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NO_DESCRIPTION'}, "No Description"),
    erlang:put({This, 'AUTHENTICATION'}, 'LogConfigType':new("Authentication", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'AUTHENTICATIONERROR'}, 'LogConfigType':new("Authentication Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'CATEGORY'}, 'LogConfigType':new("Category", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'CATEGORYERROR'}, 'LogConfigType':new("Category Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'CRYPT'}, 'LogConfigType':new("Crypt", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'CRYPTERROR'}, 'LogConfigType':new("Crypt Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'EMAILLOGGING'}, 'LogConfigType':new("Email", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'EMAILLOGGINGERROR'}, 'LogConfigType':new("Email Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'ENTITYFACTORYERROR'}, 'LogConfigType':new("Entity Factory Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'NETBEANS_MODULE'}, 'LogConfigType':new("NetBeans Module", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'NETBEANS_MODULE_ERROR'}, 'LogConfigType':new("NetBeans Module Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'FACTORYERROR'}, 'LogConfigType':new("General Factory Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'FILE'}, 'LogConfigType':new("File", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'FILEERROR'}, 'LogConfigType':new("File Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'HTTP'}, 'LogConfigType':new("HTTP", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'HTTPERROR'}, 'LogConfigType':new("HTTP Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'HTTPREQUEST'}, 'LogConfigType':new("Http Request", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'HTTPREQUESTERROR'}, 'LogConfigType':new("Http Request Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'IDLOGGING'}, 'LogConfigType':new("ID Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'JSPEXTRAOUTPUT'}, 'LogConfigType':new("JSP Extra Output", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'JSPTAGEXTRAOUTPUT'}, 'LogConfigType':new("JSP Tag Extra Output", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'JSPTAG'}, 'LogConfigType':new("JSP Tag", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'JSPTAGERROR'}, 'LogConfigType':new("JSP Tag Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'LICENSING'}, 'LogConfigType':new("Licensing", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'LICENSINGERROR'}, 'LogConfigType':new("Licensing Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'LOADER'}, 'LogConfigType':new("Loader", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'LOADERERROR'}, 'LogConfigType':new("Loader Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'OS'}, 'LogConfigType':new("OS", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'OSERROR'}, 'LogConfigType':new("OS Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PAYMENT'}, 'LogConfigType':new("Payment", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PAYMENTERROR'}, 'LogConfigType':new("Payment Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PRELOADER'}, 'LogConfigType':new("PreLoader", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PRELOADERERROR'}, 'LogConfigType':new("PreLoader Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PRODUCTSEARCHLOGGING'}, 'LogConfigType':new("Product Search Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'PRODUCTSEARCHLOGGINGERROR'}, 'LogConfigType':new("Product Search Logging Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SERVLET'}, 'LogConfigType':new("Servlet", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SERVLETERROR'}, 'LogConfigType':new("Servlet Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SHIPPINGERROR'}, 'LogConfigType':new("Shipping Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLLOGGINGERROR'}, 'LogConfigType':new("SQL Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLLOGGING'}, 'LogConfigType':new("SQL Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLTAGS'}, 'LogConfigType':new("SQL Tag Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLTAGSERROR'}, 'LogConfigType':new("SQL Tag Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'STYLE'}, 'LogConfigType':new("Style", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'STYLEERROR'}, 'LogConfigType':new("Style Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAGHELPER'}, 'LogConfigType':new("Tag Helper", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAGHELPERERROR'}, 'LogConfigType':new("Tag Helper Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAGHELPERFACTORY'}, 'LogConfigType':new("Tag Helper Factory", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAGHELPERFACTORYERROR'}, 'LogConfigType':new("Tag Helper Factory Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAX'}, 'LogConfigType':new("Tax", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'TAXERROR'}, 'LogConfigType':new("Tax Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'VALIDATION'}, 'LogConfigType':new("Validation", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'VALIDATIONERROR'}, 'LogConfigType':new("Validation Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'VIEW'}, 'LogConfigType':new("View", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'VIEWERROR'}, 'LogConfigType':new("View Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'VIEWFACTORYERROR'}, 'LogConfigType':new("View Factory Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'WORKFLOW'}, 'LogConfigType':new("Workflow", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'WORKFLOWERROR'}, 'LogConfigType':new("Workflow Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'XMLLOGGING'}, 'LogConfigType':new("XML Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'XMLLOGGINGERROR'}, 'LogConfigType':new("XML Logging Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'XSLLOGGING'}, 'LogConfigType':new("XSL Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'XSLLOGGINGERROR'}, 'LogConfigType':new("XSL Logging Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'REPLACE'}, 'LogConfigType':new("Replace", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'REPLACE_INFO'}, 'LogConfigType':new("Replace Info", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'REPLACEERROR'}, 'LogConfigType':new("Replace Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLLOGGINGPOOL'}, 'LogConfigType':new("SQL Pool", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'SQLLOGGINGPOOLERROR'}, 'LogConfigType':new("SQL Pool Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'STATICPAGEGENERATIONLOGGING'}, 'LogConfigType':new("Static Page Generation Logging", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'STATICPAGEGENERATIONLOGGINGERROR'}, 'LogConfigType':new("Static Page Generation Logging Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LogConfigTypeFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        'PreLogUtil':put("FreeBlisket", This, erlang:get({'CommonStrings':getInstance(), 'CONSTRUCTOR'})).

