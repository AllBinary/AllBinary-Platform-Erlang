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
% import org.allbinary.business.user.modules.admin.configuration.AdminConfiguration
% import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdminConfigurationRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, request, undefined),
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
        case (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):contains(Target_N65960, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66019) -> (erlang:get({Target_N66019, '$class'})):putF(Target_N66019, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)).

insert(This) ->
        try
        try
            case (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):contains(Target_N66204, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):putF(Target_N66263, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Success = "Successfully inserted AdminConfiguration",
            AdminConfigurationInterface = 'AdminConfiguration':new(erlang:get({This, request})),
            (erlang:get({AdminConfigurationInterface, '$class'})):write(AdminConfigurationInterface),
            case (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):contains(Target_N66434, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):putF(Target_N66493, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to created AdminConfiguration",
            case (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):contains(Target_N66592, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66651) -> (erlang:get({Target_N66651, '$class'})):put(Target_N66651, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Successfully deleted AdminConfiguration",
            case (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):contains(Target_N66817, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):putF(Target_N66876, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete",
            case (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):contains(Target_N66975, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):put(Target_N67034, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Updated AdminConfiguration Successful",
            AdminConfigurationInterface = 'AdminConfiguration':new(erlang:get({This, request})),
            case (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):contains(Target_N67265, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67324) -> (erlang:get({Target_N67324, '$class'})):putF(Target_N67324, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update",
            case (fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):contains(Target_N67423, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67482) -> (erlang:get({Target_N67482, '$class'})):put(Target_N67482, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

