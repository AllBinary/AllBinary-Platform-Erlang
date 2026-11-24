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
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.quoterequest.QuoteRequest
% import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('QuoteRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, quoteRequest, undefined),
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
        Request = (get({PageContext, '$class'})):getRequest(PageContext),
        put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        put({This, quoteRequest}, 'QuoteRequest':new((get({get({This, weblisketSession}), '$class'})):getUserName(get({This, weblisketSession})), Request)),
        StoreName = (get({HashMap, '$class'})):get(HashMap, get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false -> ok
        end.

isValid(This) ->
        (get({get({This, quoteRequest}), '$class'})):isValid(get({This, quoteRequest})).

validationInfo(This) ->
        (get({get({This, quoteRequest}), '$class'})):validationInfo(get({This, quoteRequest})).

insert(This) ->
        try
        try
            Values = (get({get({This, quoteRequest}), '$class'})):toVector(get({This, quoteRequest})),
            (fun(Target_N66782) -> (get({Target_N66782, '$class'})):insert(Target_N66782, Values) end)((fun(Target_N66789) -> (get({Target_N66789, '$class'})):getQuoteRequestEntityInstance(Target_N66789) end)('QuoteRequestEntityFactory':getInstance())),
            Success = "New QuoteRequest Successfully added to the QuoteRequest Table",
            case (fun(Target_N66860) -> (get({Target_N66860, '$class'})):contains(Target_N66860, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "add()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add QuoteRequest",
            case (fun(Target_N67018) -> (get({Target_N67018, '$class'})):contains(Target_N67018, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Values = (get({get({This, quoteRequest}), '$class'})):toHashMap(get({This, quoteRequest})),
            (fun(Target_N67258) -> (get({Target_N67258, '$class'})):update(Target_N67258, (get({get({This, quoteRequest}), '$class'})):getUserName(get({This, quoteRequest})), Values) end)((fun(Target_N67265) -> (get({Target_N67265, '$class'})):getQuoteRequestEntityInstance(Target_N67265) end)('QuoteRequestEntityFactory':getInstance())),
            Success = "New QuoteRequest Successfully updated",
            case (fun(Target_N67355) -> (get({Target_N67355, '$class'})):contains(Target_N67355, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update QuoteRequest",
            case (fun(Target_N67513) -> (get({Target_N67513, '$class'})):contains(Target_N67513, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        get({get({This, commonStrings}), 'NOT_IMPLEMENTED'}).

