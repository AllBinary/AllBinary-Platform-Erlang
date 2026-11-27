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
% package org.allbinary.logic.communication.http.request
% import java.util.HashMap
% import java.util.List
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.apache.commons.fileupload.FileItem
% import org.apache.commons.fileupload.FileUploadBase.InvalidContentTypeException
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('MultipartRequestParams').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RequestParams']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RequestParams', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, special}, false),
    ok.


new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'PageContext')), '$ctor_N66145'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66064} -> apply(?MODULE, AllBinaryCtor_N66064, [This, Request]);
        false ->
        'RequestParams':'$init'(This),
        init_fields(This),
        (erlang:get({This, '$class'})):processMultipartRequest(This, Request)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66145'(This, PageContext) ->
        'RequestParams':'$init'(This),
        init_fields(This),
        (erlang:get({This, '$class'})):processMultipartRequest(This, (erlang:get({PageContext, '$class'})):getRequest(PageContext)).


setSpecial(This) ->
        erlang:put({This, special}, true).

processMultipartRequest(This, Request) ->
        try
            SpecialRequest = (fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):createHashMap(Target_N66322) end)('StdUtil':getInstance()),
            MultipartRequestList = (fun(Target_N66373) -> (erlang:get({Target_N66373, '$class'})):getFileItemStreamList(Target_N66373, Request) end)('AbFileUploadFactory':getInstance()),
            case (MultipartRequestList =/= undefined) of
                true ->
                case (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):contains(Target_N66451, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66510) -> (erlang:get({Target_N66510, '$class'})):putF(Target_N66510, allbinary_java:string_concat(["FileItem List Size: ", (erlang:get({MultipartRequestList, '$class'})):size(MultipartRequestList)]), This, "processMultipartRequest()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                FileItemArray = (erlang:get({MultipartRequestList, '$class'})):toArray(MultipartRequestList),
                Size = array:size(FileItemArray),
                lists:foreach(fun(Index) ->
                    FileItem = array:get(Index, FileItemArray),
                    Name = (erlang:get({FileItem, '$class'})):getName(FileItem),
                    case (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):isEmpty(Target_N66786, Name) end)('StringValidationUtil':getInstance()) of
                        true ->
                        (erlang:get({SpecialRequest, '$class'})):put(SpecialRequest, (erlang:get({FileItem, '$class'})):getFieldName(FileItem), (erlang:get({FileItem, '$class'})):getString(FileItem));
                        false ->
                        (erlang:get({SpecialRequest, '$class'})):put(SpecialRequest, (erlang:get({FileItem, '$class'})):getFieldName(FileItem), FileItem)
                    end
                end, lists:seq(0, Size - 1)),
                case (fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):contains(Target_N67007, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):putF(Target_N67066, allbinary_java:string_concat(["Special Request Data: ", (erlang:get({SpecialRequest, '$class'})):toString(SpecialRequest)]), This, "processMultipartRequest()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):setSpecial(This),
                (erlang:get({This, '$class'})):setMap(This, SpecialRequest);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67187) -> (erlang:get({Target_N67187, '$class'})):contains(Target_N67187, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67246) -> (erlang:get({Target_N67246, '$class'})):putF(Target_N67246, "Using Normal RequestParams", This, "processMultipartRequest()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            'RequestParams':setMap(This, (erlang:get({Request, '$class'})):getParameterMap(Request))
        end.

% throws Exception
toHashMap(This) ->
        try
        case erlang:get({This, special}) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):getMap(This)});
            false ->
            throw({'$return', 'RequestParams':toHashMap(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

