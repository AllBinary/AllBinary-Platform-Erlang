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
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.http.request.RequestMapInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import tags.HelperTag
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('MultipartRequestParamForwardHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, requestMapInterface, undefined),
    allbinary_java:init_field(This, page, undefined),
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, paramVector, undefined),
    ok.


new(ParentHelperTag, Page, Command, ParamVector, PageContext) when (is_list(Page) orelse Page =:= undefined), (is_list(Command) orelse Command =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ParentHelperTag, Page, Command, ParamVector, PageContext),
    This.

'$init'(This, ParentHelperTag, Page, Command, ParamVector, PageContext) when (is_list(Page) orelse Page =:= undefined), (is_list(Command) orelse Command =:= undefined) ->
    init_fields(This),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, page}, Page),
        erlang:put({This, command}, Command),
        erlang:put({This, paramVector}, ParamVector),
        erlang:put({This, requestMapInterface}, (fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):getRequestMapInterface(Target_N66341, ParentHelperTag) end)('InventoryItemViewParentTagHelper':getInstance())).

% throws Exception
forward(This) ->
        try
            case (erlang:get({This, '$class'})):shouldForward(This) of
                true ->
                Params = (erlang:get({This, '$class'})):getParams(This),
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, page})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Params),
                (fun(Target_N66671) -> (erlang:get({Target_N66671, '$class'})):forward(Target_N66671, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)) end)(erlang:get({This, pageContext}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66778) -> (erlang:get({Target_N66778, '$class'})):contains(Target_N66778, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66837) -> (erlang:get({Target_N66837, '$class'})):put(Target_N66837, erlang:get({CommonStrings, 'EXCEPTION'}), This, "forward()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getParams(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        AMP = erlang:get({CommonSeps, 'AMPERSAND'}),
        QUESTION = erlang:get({CommonSeps, 'QUESTION'}),
        EQUALS = erlang:get({CommonSeps, 'EQUALS'}),
        HashMap = (fun(Target_N67170) -> (erlang:get({Target_N67170, '$class'})):getRequestHashMap(Target_N67170) end)(erlang:get({This, requestMapInterface})),
        StringBuffer = 'StringMaker':new(),
        Size = (fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):size(Target_N67255) end)(erlang:get({This, paramVector})),
        lists:foreach(fun(Index) ->
            Key = (fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):get(Target_N67308, Index) end)(erlang:get({This, paramVector})),
            Value = (erlang:get({HashMap, '$class'})):get(HashMap, Key),
            case (Index =/= 0) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, AMP);
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, QUESTION)
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, EQUALS),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value)
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

shouldForward(This) ->
        try
        HashMap = (fun(Target_N67757) -> (erlang:get({Target_N67757, '$class'})):getRequestHashMap(Target_N67757) end)(erlang:get({This, requestMapInterface})),
        RequestCommand = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))),
        case ((fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):isEmpty(Target_N67873, erlang:get({This, command})) end)('StringValidationUtil':getInstance()) orelse (((not (fun(Target_N67922) -> (erlang:get({Target_N67922, '$class'})):isEmpty(Target_N67922, RequestCommand) end)('StringValidationUtil':getInstance())) andalso ((fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):compareTo(Target_N67962, RequestCommand) end)(erlang:get({This, command})) =:= 0)))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

