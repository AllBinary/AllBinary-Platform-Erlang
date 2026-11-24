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
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.AbContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.AcceptableResponseGenerator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData
% import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler
% import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons
% import org.allbinary.logic.communication.smtp.info.AdminEmailInfo
% import org.allbinary.logic.communication.smtp.info.BasicEmailInfo
% import org.allbinary.logic.communication.smtp.info.EmailInfo
% import org.allbinary.logic.communication.smtp.info.StoreEmailInfo
% import org.allbinary.logic.control.search.SearchParams
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import views.admin.inventory.listings.ProductListingFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StaticPagesRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperInterface
-allbinary_super(['AbContext']).
-allbinary_implements(['TagHelperInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbContext', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, searchParams, undefined),
    allbinary_java:init_field(This, xslFile, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
        'AbContext':'$init'(This, PropertiesHashMap, PageContext),
        init_fields(This),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        put({This, xslFile}, (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}))),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, storeName}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({'StoreFrontData':getInstance(), 'NAME'}))),
        put({This, searchParams}, 'SearchParams':new(get({This, request}))).

% throws Exception
email(This) ->
        try
            case (fun(Target_N67301) -> (get({Target_N67301, '$class'})):contains(Target_N67301, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Generated Static Pages Notification Email", This, "email");
                false -> ok
            end,
            StoreFrontInterface = 'StoreFrontFactory':getInstance(get({This, storeName})),
            AdminEmailSubject = "Generated Static Pages Email Notification",
            AdminEmailTextBody = allbinary_java:string_concat(["Generated static pages for store: ", get({This, storeName})]),
            AdminBasicEmailInfo = 'AdminEmailInfo':new(AdminEmailSubject, AdminEmailTextBody),
            StoreAdminBasicEmailInfo = 'StoreEmailInfo':new(StoreFrontInterface, AdminEmailSubject, AdminEmailTextBody),
            StoreAdminEmailInfo = 'EmailInfo':new(StoreAdminBasicEmailInfo),
            AdminEmailInfo = 'EmailInfo':new(AdminBasicEmailInfo),
            AdminUserEmailEventHandler = (fun(Target_N67791) -> (get({Target_N67791, '$class'})):getInstance(Target_N67791, get({This, abeClientInformation}), get(allbinary_java:static_key('UserEmailEventNameData', 'STOREGENERATINGSTATICPAGES'))) end)('AdminUserEmailEventHandlerSingletons':getInstance()),
            StoreAdminUserEmailEventHandler = (fun(Target_N67876) -> (get({Target_N67876, '$class'})):getInstance(Target_N67876, get(allbinary_java:static_key('UserEmailEventNameData', 'STOREGENERATINGSTATICPAGES')), get({This, abeClientInformation}), StoreFrontInterface) end)('StoreAdminUserEmailEventHandlerSingletons':getInstance()),
            (get({StoreAdminUserEmailEventHandler, '$class'})):receiveEmailInfo(StoreAdminUserEmailEventHandler, get(allbinary_java:static_key('UserEmailEventNameData', 'STOREGENERATINGSTATICPAGES')), StoreAdminEmailInfo),
            (get({AdminUserEmailEventHandler, '$class'})):receiveEmailInfo(AdminUserEmailEventHandler, get(allbinary_java:static_key('UserEmailEventNameData', 'STOREGENERATINGSTATICPAGES')), AdminEmailInfo)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68063) -> (get({Target_N68063, '$class'})):contains(Target_N68063, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "email", E);
                false -> ok
            end
        end.

generateStaticPages(This) ->
        try
        try
            ContentType = (fun(Target_N68259) -> (get({Target_N68259, '$class'})):get(Target_N68259, get({This, request})) end)('AcceptableResponseGenerator':getInstance()),
            SearchRequest = 'SearchRequest':new(undefined, get({This, searchParams}), get({This, xslFile}), ContentType, (get({This, '$class'})):getPropertiesHashMap(This), (get({This, '$class'})):getPageContext(This)),
            Success = (fun(Target_N68425) -> (get({Target_N68425, '$class'})):generateAll(Target_N68425, get({This, storeName})) end)('ProductListingFactory':getInstance(SearchRequest)),
            (get({This, '$class'})):email(This),
            case (fun(Target_N68508) -> (get({Target_N68508, '$class'})):contains(Target_N68508, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "generateStaticPages()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to generate staticpages table",
            case (fun(Target_N68666) -> (get({Target_N68666, '$class'})):contains(Target_N68666, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateStaticPages()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

makePublic(This) ->
        try
        try
            StoreFrontInterface = 'StoreFrontFactory':getInstance(get({This, storeName})),
            FromAbPath = 'AbPath':new(((get({StoreFrontInterface, '$class'})):getTestHtmlPath(StoreFrontInterface) + (get({StoreFrontInterface, '$class'})):getStaticPath(StoreFrontInterface)), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            ToAbPath = 'AbPath':new(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)]), get({'AbPathData':getInstance(), 'SEPARATOR'})]), (get({StoreFrontInterface, '$class'})):getStaticPath(StoreFrontInterface)]), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (fun(Target_N69173) -> (get({Target_N69173, '$class'})):copy(Target_N69173, FromAbPath, ToAbPath) end)('FileUtil':getInstance()),
            Success = "Made Public",
            case (fun(Target_N69251) -> (get({Target_N69251, '$class'})):contains(Target_N69251, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "makePublic()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to makePublic",
            case (fun(Target_N69409) -> (get({Target_N69409, '$class'})):contains(Target_N69409, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "makePublic()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

