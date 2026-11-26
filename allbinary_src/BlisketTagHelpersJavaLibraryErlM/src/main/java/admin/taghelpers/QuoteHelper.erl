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
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.installer.Portion
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.quoterequest.QuoteRequest
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity
% import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.communication.smtp.info.StoreEmailInfo
% import org.allbinary.logic.communication.sql.AbSqlTableUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('QuoteHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, portion, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'BasicTable':'$init'(This),
    init_fields(This),
        StoreName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false ->
            erlang:put({This, storeFrontInterface}, 'StoreFront':new())
        end,
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        erlang:put({This, portion}, 'Portion':new(HashMap)).

% throws Exception
emailUser(This, QuoteRequest) ->
        User = (fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):getUser(Target_N67288, (erlang:get({QuoteRequest, '$class'})):getUserName(QuoteRequest)) end)('UserEntityFactory':getInstance()),
        UserEmailSubject = "Quote Request Receipt",
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "This is just a verification email. "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "We usually respond to quote request within 24 hours."),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\n\nThank You For Your Business."),
        UserEmailTextBody = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        BasicEmailInfo = 'StoreEmailInfo':new(erlang:get({This, storeFrontInterface}), UserEmailSubject, UserEmailTextBody),
        EmailInfo = 'EmailInfo':new(BasicEmailInfo),
        UserEmailEventHandler = (fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):getInstance(Target_N67683, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST')), User) end)('UserEmailEventHandlerSingletons':getInstance()),
        (erlang:get({UserEmailEventHandler, '$class'})):receiveEmailInfo(UserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST')), EmailInfo).

% throws Exception
emailAdmins(This, QuoteRequest) ->
        AdminEmailSubject = "Quote Request",
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nUserName: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getUserName(QuoteRequest)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nProject Info: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getProjectInfo(QuoteRequest)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nUser Comments: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getUserComments(QuoteRequest)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nBudget: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getBudget(QuoteRequest)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nTime Frame: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getTimeFrame(QuoteRequest)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nComments: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({QuoteRequest, '$class'})):getComments(QuoteRequest)),
        AdminEmailTextBody = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        BasicEmailInfo = 'StoreEmailInfo':new(erlang:get({This, storeFrontInterface}), AdminEmailSubject, AdminEmailTextBody),
        EmailInfo = 'EmailInfo':new(BasicEmailInfo),
        StoreAdminUserEmailEventHandler = (fun(Target_N68519) -> (erlang:get({Target_N68519, '$class'})):getInstance(Target_N68519, erlang:get({This, abeClientInformation}), erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
        AdminUserEmailEventHandler = (fun(Target_N68604) -> (erlang:get({Target_N68604, '$class'})):getInstance(Target_N68604, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST')), erlang:get({This, abeClientInformation}), erlang:get({This, storeFrontInterface})) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
        (erlang:get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST')), EmailInfo),
        (erlang:get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, erlang:get(allbinary_java:static_key('UserEmailEventNameData', 'QUOTEREQUEST')), EmailInfo).

% throws Exception
email(This) ->
        try
        try
            QuoteRequestEntity = (fun(Target_N68861) -> (erlang:get({Target_N68861, '$class'})):getQuoteRequestEntityInstance(Target_N68861) end)('QuoteRequestEntityFactory':getInstance()),
            UserName = (fun(Target_N68919) -> (erlang:get({Target_N68919, '$class'})):getUserName(Target_N68919) end)(erlang:get({This, weblisketSession})),
            Vector = (erlang:get({QuoteRequestEntity, '$class'})):getIds(QuoteRequestEntity, UserName),
            erlang:put({local, ?MODULE, 'N68827', id}, 0),
            Size = (erlang:get({Vector, '$class'})):size(Vector),
            lists:foreach(fun(Index) ->
                NextId = (fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):intValue(Target_N69111) end)(((erlang:get({Vector, '$class'})):get(Vector, Index))),
                case (erlang:get({local, ?MODULE, 'N68827', id}) < NextId) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68827', id}, NextId);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            QuoteRequest = (erlang:get({QuoteRequestEntity, '$class'})):get(QuoteRequestEntity, UserName, erlang:get({local, ?MODULE, 'N68827', id})),
            case (QuoteRequest =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):emailUser(This, QuoteRequest),
                (erlang:get({This, '$class'})):emailAdmins(This, QuoteRequest),
                throw({'$return', "Thank You For Your Business.<p/>"});
                false ->
                erlang:error({'Exception', "No Quote Request"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69491) -> (erlang:get({Target_N69491, '$class'})):contains(Target_N69491, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69550) -> (erlang:get({Target_N69550, '$class'})):put(Target_N69550, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "email", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Thank You For Your Business.<p>"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

drop(This) ->
        try
        try
            Success = (fun(Target_N69700) -> (erlang:get({Target_N69700, '$class'})):dropTable(Target_N69700) end)((fun(Target_N69707) -> (erlang:get({Target_N69707, '$class'})):getQuoteRequestEntityInstance(Target_N69707) end)('QuoteRequestEntityFactory':getInstance())),
            case (fun(Target_N69751) -> (erlang:get({Target_N69751, '$class'})):contains(Target_N69751, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69810) -> (erlang:get({Target_N69810, '$class'})):putF(Target_N69810, Success, This, erlang:get({erlang:get({This, commonStrings}), 'DROP'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to drop QuoteRequest table",
            case (fun(Target_N69924) -> (erlang:get({Target_N69924, '$class'})):contains(Target_N69924, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):put(Target_N69983, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'DROP'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This) ->
        try
        try
            Success = (fun(Target_N70141) -> (erlang:get({Target_N70141, '$class'})):createTable(Target_N70141) end)((fun(Target_N70148) -> (erlang:get({Target_N70148, '$class'})):getQuoteRequestEntityInstance(Target_N70148) end)('QuoteRequestEntityFactory':getInstance())),
            case (fun(Target_N70192) -> (erlang:get({Target_N70192, '$class'})):contains(Target_N70192, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70251) -> (erlang:get({Target_N70251, '$class'})):putF(Target_N70251, Success, This, "create()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to create new QuoteRequest table",
            case (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):contains(Target_N70350, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70409) -> (erlang:get({Target_N70409, '$class'})):put(Target_N70409, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "create()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restore(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):restoreTable(Target_N70597, (fun(Target_N70622) -> (erlang:get({Target_N70622, '$class'})):getQuoteRequestEntityInstance(Target_N70622) end)('QuoteRequestEntityFactory':getInstance()), erlang:get({This, portion})) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N70675) -> (erlang:get({Target_N70675, '$class'})):contains(Target_N70675, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70734) -> (erlang:get({Target_N70734, '$class'})):putF(Target_N70734, Success, This, "restore()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to restore backup",
            case (fun(Target_N70833) -> (erlang:get({Target_N70833, '$class'})):contains(Target_N70833, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70892) -> (erlang:get({Target_N70892, '$class'})):put(Target_N70892, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "restore()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backup(This) ->
        try
        try
            Success = "Restore Successful",
            Result = (fun(Target_N71080) -> (erlang:get({Target_N71080, '$class'})):backupTable(Target_N71080, (fun(Target_N71105) -> (erlang:get({Target_N71105, '$class'})):getQuoteRequestEntityInstance(Target_N71105) end)('QuoteRequestEntityFactory':getInstance())) end)('AbSqlTableUtil':getInstance()),
            case (fun(Target_N71150) -> (erlang:get({Target_N71150, '$class'})):contains(Target_N71150, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71209) -> (erlang:get({Target_N71209, '$class'})):putF(Target_N71209, Success, This, "backup()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to make backup",
            case (fun(Target_N71308) -> (erlang:get({Target_N71308, '$class'})):contains(Target_N71308, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71367) -> (erlang:get({Target_N71367, '$class'})):put(Target_N71367, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

