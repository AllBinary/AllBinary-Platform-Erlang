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
% package org.allbinary.business.installer
% import org.allbinary.logic.string.StringMaker

-module('InitializerData').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InitializerData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'DBUSER'}, "DBUSER"),
    erlang:put({This, 'DBPASSWORD'}, "DBPASSWORD"),
    erlang:put({This, 'ADMINJDBCDRIVER'}, "ADMIN_JDBCDRIVER"),
    erlang:put({This, 'ADMINSCHEMA'}, "ADMINSCHEMA"),
    erlang:put({This, 'ADMINSERVER'}, "ADMINSERVER"),
    erlang:put({This, 'ADMINPORT'}, "ADMINPORT"),
    erlang:put({This, 'CUSTOMERJDBCDRIVER'}, "CUSTOMER_JDBCDRIVER"),
    erlang:put({This, 'CUSTOMERNAME'}, "CUSTOMERNAME"),
    erlang:put({This, 'CUSTOMERUSERNAME'}, "CUSTOMERUSERNAME"),
    erlang:put({This, 'CUSTOMERPASSWORD'}, "CUSTOMERPASSWORD"),
    erlang:put({This, 'CUSTOMERSCHEMA'}, "CUSTOMERSCHEMA"),
    erlang:put({This, 'CUSTOMERSERVER'}, "CUSTOMERSERVER"),
    erlang:put({This, 'CUSTOMERPORT'}, "CUSTOMERPORT"),
    erlang:put({This, 'HISTORYJDBCDRIVER'}, "HISTORY_JDBCDRIVER"),
    erlang:put({This, 'HISTORYNAME'}, "HISTORYNAME"),
    erlang:put({This, 'HISTORYUSERNAME'}, "HISTORYUSERNAME"),
    erlang:put({This, 'HISTORYPASSWORD'}, "HISTORYPASSWORD"),
    erlang:put({This, 'HISTORYSCHEMA'}, "HISTORYSCHEMA"),
    erlang:put({This, 'HISTORYSERVER'}, "HISTORYSERVER"),
    erlang:put({This, 'HISTORYPORT'}, "HISTORYPORT"),
    erlang:put({This, 'LOGJDBCDRIVER'}, "LOG_JDBCDRIVER"),
    erlang:put({This, 'LOGNAME'}, "LOGNAME"),
    erlang:put({This, 'LOGUSERNAME'}, "LOGUSERNAME"),
    erlang:put({This, 'LOGPASSWORD'}, "LOGPASSWORD"),
    erlang:put({This, 'LOGSCHEMA'}, "LOGSCHEMA"),
    erlang:put({This, 'LOGSERVER'}, "LOGSERVER"),
    erlang:put({This, 'LOGPORT'}, "LOGPORT"),
    erlang:put({This, 'INVENTORYJDBCDRIVER'}, "INVENTORY_JDBCDRIVER"),
    erlang:put({This, 'INVENTORYNAME'}, "INVENTORYNAME"),
    erlang:put({This, 'INVENTORYUSERNAME'}, "INVENTORYUSERNAME"),
    erlang:put({This, 'INVENTORYPASSWORD'}, "INVENTORYPASSWORD"),
    erlang:put({This, 'INVENTORYSCHEMA'}, "INVENTORYSCHEMA"),
    erlang:put({This, 'INVENTORYSERVER'}, "INVENTORYSERVER"),
    erlang:put({This, 'INVENTORYPORT'}, "INVENTORYPORT"),
    erlang:put({This, 'STATICPAGESJDBCDRIVER'}, "STATICPAGES_JDBCDRIVER"),
    erlang:put({This, 'STATICPAGESNAME'}, "STATICPAGESNAME"),
    erlang:put({This, 'STATICPAGESUSERNAME'}, "STATICPAGESUSERNAME"),
    erlang:put({This, 'STATICPAGESPASSWORD'}, "STATICPAGESPASSWORD"),
    erlang:put({This, 'STATICPAGESSCHEMA'}, "STATICPAGESSCHEMA"),
    erlang:put({This, 'STATICPAGESSERVER'}, "STATICPAGESSERVER"),
    erlang:put({This, 'STATICPAGESPORT'}, "STATICPAGESPORT"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('InitializerData', instance)).

getJdbcDriverSolutionInfo(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "1. A JDBC driver you specified is not in your classpath.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "2. The JDBC driver you specified does not exit.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution: Get a JDBC driver. <br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "3. The JDBC driver you specified is not valid.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution: Use a valid JDBC driver.<p/>"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

