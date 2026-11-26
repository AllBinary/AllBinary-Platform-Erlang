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
    erlang:put({?MODULE, userNameEvenNameHashMap}, (fun(Target_N65702) -> (erlang:get({Target_N65702, '$class'})):createHashMap(Target_N65702) end)('StdUtil':getInstance())),
    erlang:put({?MODULE, nextId}, 0),
    erlang:put({?MODULE, 'INSTALLER'}, 'UserEmailEventNameData':new("Installer")),
    erlang:put({?MODULE, 'EXCEPTION'}, 'UserEmailEventNameData':new("Exception")),
    erlang:put({?MODULE, 'LOGGEDEXCEPTION'}, 'UserEmailEventNameData':new("Logged Exception")),
    erlang:put({?MODULE, 'ERROR'}, 'UserEmailEventNameData':new("Error")),
    erlang:put({?MODULE, 'OUTOFMEMORY'}, 'UserEmailEventNameData':new("Out Of Memory Error")),
    erlang:put({?MODULE, 'ADMINGENERATINGSTATICPAGES'}, 'UserEmailEventNameData':new("Admin Generating Static Pages")),
    erlang:put({?MODULE, 'STOREERROROCCURRED'}, 'UserEmailEventNameData':new("Store Error Occurred")),
    erlang:put({?MODULE, 'STOREOUTOFMEMORY'}, 'UserEmailEventNameData':new("Store Out Of Memory Error")),
    erlang:put({?MODULE, 'STORECREATED'}, 'UserEmailEventNameData':new("Store Created")),
    erlang:put({?MODULE, 'STOREOPENED'}, 'UserEmailEventNameData':new("Store Opened")),
    erlang:put({?MODULE, 'STORECLOSED'}, 'UserEmailEventNameData':new("Store Closed")),
    erlang:put({?MODULE, 'STOREGENERATINGSTATICPAGES'}, 'UserEmailEventNameData':new("Store Generating Static Pages")),
    erlang:put({?MODULE, 'PRODUCTISOUT'}, 'UserEmailEventNameData':new("Product Is Out")),
    erlang:put({?MODULE, 'PRODUCTISAVAILABLE'}, 'UserEmailEventNameData':new("Product Is Available")),
    erlang:put({?MODULE, 'PRODUCTISOLD'}, 'UserEmailEventNameData':new("Product Is Old")),
    erlang:put({?MODULE, 'PRODUCTISONSALE'}, 'UserEmailEventNameData':new("Product Is On Sale")),
    erlang:put({?MODULE, 'PRODUCTSALEISOVER'}, 'UserEmailEventNameData':new("Product Sale Is Over")),
    erlang:put({?MODULE, 'ORDERPREPROCESSING'}, 'UserEmailEventNameData':new(erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')))),
    erlang:put({?MODULE, 'ORDERPROCESSING'}, 'UserEmailEventNameData':new(erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')))),
    erlang:put({?MODULE, 'ORDERCANCELLED'}, 'UserEmailEventNameData':new(erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')))),
    erlang:put({?MODULE, 'ORDERPARTIALLYSHIPPED'}, 'UserEmailEventNameData':new(erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))),
    erlang:put({?MODULE, 'ORDERSHIPPED'}, 'UserEmailEventNameData':new(erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')))),
    erlang:put({?MODULE, 'QUOTEREQUEST'}, 'UserEmailEventNameData':new("Quote Request")),
    erlang:put({?MODULE, 'NEWPASSWORD'}, 'UserEmailEventNameData':new("New Password")),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, eventNameId, 0),
    allbinary_java:init_field(This, eventHandlerName, undefined),
    ok.


new(EventHandlerName) when (is_list(EventHandlerName) orelse EventHandlerName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, EventHandlerName),
    This.

'$init'(This, EventHandlerName) when (is_list(EventHandlerName) orelse EventHandlerName =:= undefined) ->
    init_fields(This),
        erlang:put({This, eventHandlerName}, EventHandlerName),
        (erlang:get({This, '$class'})):initNextId(This),
        (fun(Target_N65885) -> (erlang:get({Target_N65885, '$class'})):put(Target_N65885, erlang:get({This, eventHandlerName}), This) end)(erlang:get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))).

initNextId(This) ->
        erlang:put({This, eventNameId}, erlang:get(allbinary_java:static_key('UserEmailEventNameData', nextId))),
        erlang:put(allbinary_java:static_key('UserEmailEventNameData', nextId), erlang:get(allbinary_java:static_key('UserEmailEventNameData', nextId)) + 1).

isEvent(This, UserEmailEventNameString) when (is_list(UserEmailEventNameString) orelse UserEmailEventNameString =:= undefined) ->
        (fun(Target_N67514) -> (erlang:get({Target_N67514, '$class'})):containsKey(Target_N67514, UserEmailEventNameString) end)(erlang:get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))).

% throws Exception
getInstance(UserEmailEventNameString) when (is_list(UserEmailEventNameString) orelse UserEmailEventNameString =:= undefined) ->
        try
        UserEmailEventNameData = (fun(Target_N67610) -> (erlang:get({Target_N67610, '$class'})):get(Target_N67610, UserEmailEventNameString) end)(erlang:get(allbinary_java:static_key('UserEmailEventNameData', userNameEvenNameHashMap))),
        case (UserEmailEventNameData =:= undefined) of
            true ->
            erlang:error({'Exception'});
            false ->
            throw({'$return', UserEmailEventNameData})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        erlang:get({This, eventHandlerName}).

