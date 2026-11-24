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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.installer.Portion
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.AdminEmailInfo
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.communication.smtp.info.StoreEmailInfo
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontsRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, modifyingStoreFrontInterface, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        put({This, pageContext}, PageContext),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        put({This, portion}, 'Portion':new(HashMap)),
        (get({This, '$class'})):getFormData(This).

% throws Exception
getFormData(This) ->
        put({This, storeName}, (get({get({This, weblisketSession}), '$class'})):getStoreName(get({This, weblisketSession}))),
        put({This, modifyingStoreFrontInterface}, 'StoreFront':new(get({This, request}))).

update(This) ->
        try
        try
            Success = "Updated Successfully",
            HashMapData = (get({get({This, modifyingStoreFrontInterface}), '$class'})):toHashMap(get({This, modifyingStoreFrontInterface})),
            (fun(Target_N67272) -> (get({Target_N67272, '$class'})):update(Target_N67272, HashMapData) end)((fun(Target_N67279) -> (get({Target_N67279, '$class'})):getStoreFrontsEntityInstance(Target_N67279) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N67319) -> (get({Target_N67319, '$class'})):contains(Target_N67319, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update storefronts table",
            case (fun(Target_N67477) -> (get({Target_N67477, '$class'})):contains(Target_N67477, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
sendStoreCreatedEmails(This) ->
        StoreManagerEmailSubject = allbinary_java:string_concat(["Store Manager Nofification For Store: ", (get({get({This, modifyingStoreFrontInterface}), '$class'})):getName(get({This, modifyingStoreFrontInterface}))]),
        AdminEmailSubject = allbinary_java:string_concat(["Admin Notification For Store: ", (get({get({This, modifyingStoreFrontInterface}), '$class'})):getName(get({This, modifyingStoreFrontInterface}))]),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Store Created: "),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, modifyingStoreFrontInterface}), '$class'})):getName(get({This, modifyingStoreFrontInterface}))),
        (get({StringBuffer, '$class'})):append(StringBuffer, "\n\n"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Click here for the Admin Interface:\n"),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, modifyingStoreFrontInterface}), '$class'})):getCurrentHomeHostName(get({This, modifyingStoreFrontInterface}))),
        (get({StringBuffer, '$class'})):append(StringBuffer, "/admin/login.jsp\n\n"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Goto Your Store:\n"),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, modifyingStoreFrontInterface}), '$class'})):getCurrentHomeHostName(get({This, modifyingStoreFrontInterface}))),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, modifyingStoreFrontInterface}), '$class'})):getName(get({This, modifyingStoreFrontInterface}))),
        (get({StringBuffer, '$class'})):append(StringBuffer, "/index.jsp"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "\n\n"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "UserName: "),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession}))),
        AdminEmailTextBody = (get({StringBuffer, '$class'})):toString(StringBuffer),
        AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
        StoreAdminBasicEmailInfo = 'StoreEmailInfo':new(get({This, modifyingStoreFrontInterface}), StoreManagerEmailSubject, AdminEmailTextBody),
        StoreAdminEmailInfo = 'EmailInfo':new(StoreAdminBasicEmailInfo),
        AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
        AdminUserEmailEventHandler = (fun(Target_N68540) -> (get({Target_N68540, '$class'})):getInstance(Target_N68540, get({This, abeClientInformation}), get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
        StoreAdminUserEmailEventHandler = (fun(Target_N68625) -> (get({Target_N68625, '$class'})):getInstance(Target_N68625, get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), get({This, abeClientInformation}), get({This, modifyingStoreFrontInterface})) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
        (get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), StoreAdminEmailInfo),
        (get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), AdminEmailInfo).

install(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Intall StoreFront Successfully: "),
            (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N68930) -> (get({Target_N68930, '$class'})):intValue(Target_N68930) end)((get({get({This, portion}), '$class'})):getCurrent(get({This, portion}))))),
            (get({StringBuffer, '$class'})):append(StringBuffer, " of "),
            (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69007) -> (get({Target_N69007, '$class'})):intValue(Target_N69007) end)((get({get({This, portion}), '$class'})):getTotal(get({This, portion}))))),
            Success = (get({StringBuffer, '$class'})):toString(StringBuffer),
            (get({get({This, modifyingStoreFrontInterface}), '$class'})):install(get({This, modifyingStoreFrontInterface}), (fun(Target_N69103) -> (get({Target_N69103, '$class'})):intValue(Target_N69103) end)((get({get({This, portion}), '$class'})):getCurrent(get({This, portion}))), (fun(Target_N69130) -> (get({Target_N69130, '$class'})):intValue(Target_N69130) end)((get({get({This, portion}), '$class'})):getTotal(get({This, portion})))),
            case (fun(Target_N69163) -> (get({Target_N69163, '$class'})):contains(Target_N69163, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "install()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Install storefront",
            case (fun(Target_N69321) -> (get({Target_N69321, '$class'})):contains(Target_N69321, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "install()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Added Successfully",
            Values = (get({get({This, modifyingStoreFrontInterface}), '$class'})):toVector(get({This, modifyingStoreFrontInterface})),
            (fun(Target_N69596) -> (get({Target_N69596, '$class'})):insert(Target_N69596, Values) end)((fun(Target_N69603) -> (get({Target_N69603, '$class'})):getStoreFrontsEntityInstance(Target_N69603) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N69643) -> (get({Target_N69643, '$class'})):contains(Target_N69643, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add storefront",
            case (fun(Target_N69801) -> (get({Target_N69801, '$class'})):contains(Target_N69801, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Delete Successfully",
            (fun(Target_N70030) -> (get({Target_N70030, '$class'})):delete(Target_N70030, get({This, storeName})) end)((fun(Target_N70037) -> (get({Target_N70037, '$class'})):getStoreFrontsEntityInstance(Target_N70037) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N70080) -> (get({Target_N70080, '$class'})):contains(Target_N70080, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete storefronts table",
            case (fun(Target_N70238) -> (get({Target_N70238, '$class'})):contains(Target_N70238, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

