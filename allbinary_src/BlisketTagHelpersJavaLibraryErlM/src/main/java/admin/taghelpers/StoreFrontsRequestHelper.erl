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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        erlang:put({This, portion}, 'Portion':new(HashMap)),
        (erlang:get({This, '$class'})):getFormData(This).

% throws Exception
getFormData(This) ->
        erlang:put({This, storeName}, (fun(Target_N67065) -> (erlang:get({Target_N67065, '$class'})):getStoreName(Target_N67065) end)(erlang:get({This, weblisketSession}))),
        erlang:put({This, modifyingStoreFrontInterface}, 'StoreFront':new(erlang:get({This, request}))).

update(This) ->
        try
        try
            Success = "Updated Successfully",
            HashMapData = (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):toHashMap(Target_N67234) end)(erlang:get({This, modifyingStoreFrontInterface})),
            (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):update(Target_N67272, HashMapData) end)((fun(Target_N67279) -> (erlang:get({Target_N67279, '$class'})):getStoreFrontsEntityInstance(Target_N67279) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):contains(Target_N67319, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):putF(Target_N67378, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update storefronts table",
            case (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):contains(Target_N67477, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):put(Target_N67536, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
sendStoreCreatedEmails(This) ->
        StoreManagerEmailSubject = allbinary_java:string_concat(["Store Manager Nofification For Store: ", (fun(Target_N67679) -> (erlang:get({Target_N67679, '$class'})):getName(Target_N67679) end)(erlang:get({This, modifyingStoreFrontInterface}))]),
        AdminEmailSubject = allbinary_java:string_concat(["Admin Notification For Store: ", (fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):getName(Target_N67734) end)(erlang:get({This, modifyingStoreFrontInterface}))]),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Store Created: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67856) -> (erlang:get({Target_N67856, '$class'})):getName(Target_N67856) end)(erlang:get({This, modifyingStoreFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\n\n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Click here for the Admin Interface:\n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):getCurrentHomeHostName(Target_N67952) end)(erlang:get({This, modifyingStoreFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "/admin/login.jsp\n\n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Goto Your Store:\n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):getCurrentHomeHostName(Target_N68048) end)(erlang:get({This, modifyingStoreFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68090) -> (erlang:get({Target_N68090, '$class'})):getName(Target_N68090) end)(erlang:get({This, modifyingStoreFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "/index.jsp"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\n\n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "UserName: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):getUserName(Target_N68213) end)(erlang:get({This, weblisketSession}))),
        AdminEmailTextBody = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
        StoreAdminBasicEmailInfo = 'StoreEmailInfo':new(erlang:get({This, modifyingStoreFrontInterface}), StoreManagerEmailSubject, AdminEmailTextBody),
        StoreAdminEmailInfo = 'EmailInfo':new(StoreAdminBasicEmailInfo),
        AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
        AdminUserEmailEventHandler = (fun(Target_N68540) -> (erlang:get({Target_N68540, '$class'})):getInstance(Target_N68540, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
        StoreAdminUserEmailEventHandler = (fun(Target_N68625) -> (erlang:get({Target_N68625, '$class'})):getInstance(Target_N68625, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), erlang:get({This, abeClientInformation}), erlang:get({This, modifyingStoreFrontInterface})) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
        (erlang:get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), StoreAdminEmailInfo),
        (erlang:get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'STORECREATED')), AdminEmailInfo).

install(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Intall StoreFront Successfully: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N68930) -> (erlang:get({Target_N68930, '$class'})):intValue(Target_N68930) end)((fun(Target_N68937) -> (erlang:get({Target_N68937, '$class'})):getCurrent(Target_N68937) end)(erlang:get({This, portion}))))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " of "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N69007) -> (erlang:get({Target_N69007, '$class'})):intValue(Target_N69007) end)((fun(Target_N69014) -> (erlang:get({Target_N69014, '$class'})):getTotal(Target_N69014) end)(erlang:get({This, portion}))))),
            Success = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (fun(Target_N69083) -> (erlang:get({Target_N69083, '$class'})):install(Target_N69083, (fun(Target_N69103) -> (erlang:get({Target_N69103, '$class'})):intValue(Target_N69103) end)((fun(Target_N69110) -> (erlang:get({Target_N69110, '$class'})):getCurrent(Target_N69110) end)(erlang:get({This, portion}))), (fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):intValue(Target_N69130) end)((fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):getTotal(Target_N69137) end)(erlang:get({This, portion})))) end)(erlang:get({This, modifyingStoreFrontInterface})),
            case (fun(Target_N69163) -> (erlang:get({Target_N69163, '$class'})):contains(Target_N69163, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69222) -> (erlang:get({Target_N69222, '$class'})):putF(Target_N69222, Success, This, "install()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to Install storefront",
            case (fun(Target_N69321) -> (erlang:get({Target_N69321, '$class'})):contains(Target_N69321, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69380) -> (erlang:get({Target_N69380, '$class'})):put(Target_N69380, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "install()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Added Successfully",
            Values = (fun(Target_N69558) -> (erlang:get({Target_N69558, '$class'})):toVector(Target_N69558) end)(erlang:get({This, modifyingStoreFrontInterface})),
            (fun(Target_N69596) -> (erlang:get({Target_N69596, '$class'})):insert(Target_N69596, Values) end)((fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):getStoreFrontsEntityInstance(Target_N69603) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N69643) -> (erlang:get({Target_N69643, '$class'})):contains(Target_N69643, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):putF(Target_N69702, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add storefront",
            case (fun(Target_N69801) -> (erlang:get({Target_N69801, '$class'})):contains(Target_N69801, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69860) -> (erlang:get({Target_N69860, '$class'})):put(Target_N69860, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Delete Successfully",
            (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):delete(Target_N70030, erlang:get({This, storeName})) end)((fun(Target_N70037) -> (erlang:get({Target_N70037, '$class'})):getStoreFrontsEntityInstance(Target_N70037) end)('StoreFrontsEntityFactory':getInstance())),
            case (fun(Target_N70080) -> (erlang:get({Target_N70080, '$class'})):contains(Target_N70080, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70139) -> (erlang:get({Target_N70139, '$class'})):putF(Target_N70139, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete storefronts table",
            case (fun(Target_N70238) -> (erlang:get({Target_N70238, '$class'})):contains(Target_N70238, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70297) -> (erlang:get({Target_N70297, '$class'})):put(Target_N70297, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

