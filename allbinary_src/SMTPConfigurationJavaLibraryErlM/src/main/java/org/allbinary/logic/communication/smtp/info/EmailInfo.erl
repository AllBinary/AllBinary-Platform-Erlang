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
% package org.allbinary.logic.communication.smtp.info
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EmailInfo').
-allbinary_package('org.allbinary.logic.communication.smtp.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, basicEmailInfo, undefined),
    allbinary_java:init_field(This, htmlAttachment, undefined),
    allbinary_java:init_field(This, contentBase, undefined),
    ok.


new(BasicEmailInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicEmailInfo),
    This.

'$init'(This, BasicEmailInfo) ->
    init_fields(This),
        case (fun(Target_N65894) -> (erlang:get({Target_N65894, '$class'})):contains(Target_N65894, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):putF(Target_N66003, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):init(This, BasicEmailInfo, undefined, undefined).

new(BasicEmailInfo, HtmlAttachment, ContentBase) when (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicEmailInfo, HtmlAttachment, ContentBase),
    This.

'$init'(This, BasicEmailInfo, HtmlAttachment, ContentBase) when (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    init_fields(This),
        case (fun(Target_N66152) -> (erlang:get({Target_N66152, '$class'})):contains(Target_N66152, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66261) -> (erlang:get({Target_N66261, '$class'})):putF(Target_N66261, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):init(This, BasicEmailInfo, undefined, undefined).

init(This, BasicEmailInfo, HtmlAttachment, ContentBase) when (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
        erlang:put({This, basicEmailInfo}, BasicEmailInfo),
        erlang:put({This, htmlAttachment}, HtmlAttachment),
        erlang:put({This, contentBase}, ContentBase).

getBasicEmailInfo(This) ->
        erlang:get({This, basicEmailInfo}).

getHtmlAttachment(This) ->
        erlang:get({This, htmlAttachment}).

getContentBase(This) ->
        erlang:get({This, contentBase}).

toString(This) ->
        allbinary_java:string_concat(["Email Info: \n ", (fun(Target_N66750) -> (erlang:get({Target_N66750, '$class'})):toString(Target_N66750) end)((erlang:get({This, '$class'})):getBasicEmailInfo(This))]).

