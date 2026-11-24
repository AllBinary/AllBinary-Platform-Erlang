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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, special}, false),
    ok.


new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
        'RequestParams':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):processMultipartRequest(This, Request)
% unreachable Java constructor overload with the same guards as an earlier clause
.


setSpecial(This) ->
        put({This, special}, true).

processMultipartRequest(This, Request) ->
        try
            SpecialRequest = (fun(Target_N66322) -> (get({Target_N66322, '$class'})):createHashMap(Target_N66322) end)('StdUtil':getInstance()),
            MultipartRequestList = (fun(Target_N66373) -> (get({Target_N66373, '$class'})):getFileItemStreamList(Target_N66373, Request) end)('AbFileUploadFactory':getInstance()),
            case (MultipartRequestList =/= undefined) of
                true ->
                case (fun(Target_N66451) -> (get({Target_N66451, '$class'})):contains(Target_N66451, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["FileItem List Size: ", (get({MultipartRequestList, '$class'})):size(MultipartRequestList)]), This, "processMultipartRequest()");
                    false -> ok
                end,
                FileItemArray = (get({MultipartRequestList, '$class'})):toArray(MultipartRequestList),
                Size = array:size(FileItemArray),
                lists:foreach(fun(Index) ->
                    FileItem = array:get(Index, FileItemArray),
                    Name = (get({FileItem, '$class'})):getName(FileItem),
                    case (fun(Target_N66786) -> (get({Target_N66786, '$class'})):isEmpty(Target_N66786, Name) end)('StringValidationUtil':getInstance()) of
                        true ->
                        (get({SpecialRequest, '$class'})):put(SpecialRequest, (get({FileItem, '$class'})):getFieldName(FileItem), (get({FileItem, '$class'})):getString(FileItem));
                        false ->
                        (get({SpecialRequest, '$class'})):put(SpecialRequest, (get({FileItem, '$class'})):getFieldName(FileItem), FileItem)
                    end
                end, lists:seq(0, Size - 1)),
                case (fun(Target_N67007) -> (get({Target_N67007, '$class'})):contains(Target_N67007, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Special Request Data: ", (get({SpecialRequest, '$class'})):toString(SpecialRequest)]), This, "processMultipartRequest()");
                    false -> ok
                end,
                (get({This, '$class'})):setSpecial(This),
                (get({This, '$class'})):setMap(This, SpecialRequest);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67187) -> (get({Target_N67187, '$class'})):contains(Target_N67187, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Using Normal RequestParams", This, "processMultipartRequest()");
                false -> ok
            end,
            'RequestParams':setMap(This, (get({Request, '$class'})):getParameterMap(Request))
        end.

% throws Exception
toHashMap(This) ->
        try
        case get({This, special}) of
            true ->
            throw({'$return', (get({This, '$class'})):getMap(This)});
            false ->
            throw({'$return', 'RequestParams':toHashMap(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

