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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, quoteRequest, undefined),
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
        Request = (erlang:get({PageContext, '$class'})):getRequest(PageContext),
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)),
        erlang:put({This, quoteRequest}, 'QuoteRequest':new((fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):getUserName(Target_N66358) end)(erlang:get({This, weblisketSession})), Request)),
        StoreName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false -> ok
        end.

isValid(This) ->
        (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):isValid(Target_N66622) end)(erlang:get({This, quoteRequest})).

validationInfo(This) ->
        (fun(Target_N66675) -> (erlang:get({Target_N66675, '$class'})):validationInfo(Target_N66675) end)(erlang:get({This, quoteRequest})).

insert(This) ->
        try
        try
            Values = (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):toVector(Target_N66744) end)(erlang:get({This, quoteRequest})),
            (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):insert(Target_N66782, Values) end)((fun(Target_N66789) -> (erlang:get({Target_N66789, '$class'})):getQuoteRequestEntityInstance(Target_N66789) end)('QuoteRequestEntityFactory':getInstance())),
            Success = "New QuoteRequest Successfully added to the QuoteRequest Table",
            case (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):contains(Target_N66860, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):putF(Target_N66919, Success, This, "add()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add QuoteRequest",
            case (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):contains(Target_N67018, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):put(Target_N67077, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Values = (fun(Target_N67220) -> (erlang:get({Target_N67220, '$class'})):toHashMap(Target_N67220) end)(erlang:get({This, quoteRequest})),
            (fun(Target_N67258) -> (erlang:get({Target_N67258, '$class'})):update(Target_N67258, (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):getUserName(Target_N67291) end)(erlang:get({This, quoteRequest})), Values) end)((fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):getQuoteRequestEntityInstance(Target_N67265) end)('QuoteRequestEntityFactory':getInstance())),
            Success = "New QuoteRequest Successfully updated",
            case (fun(Target_N67355) -> (erlang:get({Target_N67355, '$class'})):contains(Target_N67355, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):putF(Target_N67414, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update QuoteRequest",
            case (fun(Target_N67513) -> (erlang:get({Target_N67513, '$class'})):contains(Target_N67513, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):put(Target_N67572, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}).

