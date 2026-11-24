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
% package org.allbinary.logic.communication.smtp.event
% import java.util.HashMap
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.logic.StdUtil

-module('UserEmailEventNameData').
-allbinary_package('org.allbinary.logic.communication.smtp.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, userNameEvenNameHashMap}, (fun(Target_N65702) -> (get({Target_N65702, '$class'})):createHashMap(Target_N65702) end)('StdUtil':getInstance())),
    put({?MODULE, nextId}, 0),
    put({?MODULE, 'INSTALLER'}, 'UserEmailEventNameData':new("Installer")),
    put({?MODULE, 'EXCEPTION'}, 'UserEmailEventNameData':new("Exception")),
    put({?MODULE, 'LOGGEDEXCEPTION'}, 'UserEmailEventNameData':new("Logged Exception")),
    put({?MODULE, 'ERROR'}, 'UserEmailEventNameData':new("Error")),
    put({?MODULE, 'OUTOFMEMORY'}, 'UserEmailEventNameData':new("Out Of Memory Error")),
    put({?MODULE, 'ADMINGENERATINGSTATICPAGES'}, 'UserEmailEventNameData':new("Admin Generating Static Pages")),
    put({?MODULE, 'STOREERROROCCURRED'}, 'UserEmailEventNameData':new("Store Error Occurred")),
    put({?MODULE, 'STOREOUTOFMEMORY'}, 'UserEmailEventNameData':new("Store Out Of Memory Error")),
    put({?MODULE, 'STORECREATED'}, 'UserEmailEventNameData':new("Store Created")),
    put({?MODULE, 'STOREOPENED'}, 'UserEmailEventNameData':new("Store Opened")),
    put({?MODULE, 'STORECLOSED'}, 'UserEmailEventNameData':new("Store Closed")),
    put({?MODULE, 'STOREGENERATINGSTATICPAGES'}, 'UserEmailEventNameData':new("Store Generating Static Pages")),
    put({?MODULE, 'PRODUCTISOUT'}, 'UserEmailEventNameData':new("Product Is Out")),
    put({?MODULE, 'PRODUCTISAVAILABLE'}, 'UserEmailEventNameData':new("Product Is Available")),
    put({?MODULE, 'PRODUCTISOLD'}, 'UserEmailEventNameData':new("Product Is Old")),
    put({?MODULE, 'PRODUCTISONSALE'}, 'UserEmailEventNameData':new("Product Is On Sale")),
    put({?MODULE, 'PRODUCTSALEISOVER'}, 'UserEmailEventNameData':new("Product Sale Is Over")),
    put({?MODULE, 'ORDERPREPROCESSING'}, 'UserEmailEventNameData':new(get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')))),
    put({?MODULE, 'ORDERPROCESSING'}, 'UserEmailEventNameData':new(get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')))),
    put({?MODULE, 'ORDERCANCELLED'}, 'UserEmailEventNameData':new(get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')))),
    put({?MODULE, 'ORDERPARTIALLYSHIPPED'}, 'UserEmailEventNameData':new(get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))),
    put({?MODULE, 'ORDERSHIPPED'}, 'UserEmailEventNameData':new(get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')))),
    put({?MODULE, 'QUOTEREQUEST'}, 'UserEmailEventNameData':new("Quote Request")),
    put({?MODULE, 'NEWPASSWORD'}, 'UserEmailEventNameData':new("New Password")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, eventNameId, 0),
    allbinary_java:init_field(This, eventHandlerName, undefined),
    ok.


new(EventHandlerName) when (is_list(EventHandlerName) orelse EventHandlerName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, EventHandlerName),
    This.

'$init'(This, EventHandlerName) when (is_list(EventHandlerName) orelse EventHandlerName =:= undefined) ->
    init_fields(This),
        put({This, eventHandlerName}, EventHandlerName),
        (get({This, '$class'})):initNextId(This),
        (fun(Target_N65885) -> (get({Target_N65885, '$class'})):put(Target_N65885, get({This, eventHandlerName}), This) end)(get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))).

initNextId(This) ->
        put({This, eventNameId}, get(allbinary_java:static_key('UserEmailEventNameData', nextId))),
        put(allbinary_java:static_key('UserEmailEventNameData', nextId), get(allbinary_java:static_key('UserEmailEventNameData', nextId)) + 1).

isEvent(This, UserEmailEventNameString) when (is_list(UserEmailEventNameString) orelse UserEmailEventNameString =:= undefined) ->
        (fun(Target_N67514) -> (get({Target_N67514, '$class'})):containsKey(Target_N67514, UserEmailEventNameString) end)(get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))).

% throws Exception
getInstance(UserEmailEventNameString) when (is_list(UserEmailEventNameString) orelse UserEmailEventNameString =:= undefined) ->
        try
        UserEmailEventNameData = (fun(Target_N67610) -> (get({Target_N67610, '$class'})):get(Target_N67610, UserEmailEventNameString) end)(get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))),
        case (UserEmailEventNameData =:= undefined) of
            true ->
            erlang:error({'Exception'});
            false ->
            throw({'$return', UserEmailEventNameData})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        get({This, eventHandlerName}).

