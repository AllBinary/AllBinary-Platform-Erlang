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
% package org.allbinary.logic.communication.smtp
% import java.io.ByteArrayOutputStream
% import java.io.PrintStream
% import java.util.HashMap
% import java.util.Properties
% import javax.mail.Address
% import javax.mail.Authenticator
% import javax.mail.Message
% import javax.mail.MessagingException
% import javax.mail.Session
% import javax.mail.internet.InternetAddress
% import javax.mail.internet.InternetHeaders
% import javax.mail.internet.MimeBodyPart
% import javax.mail.internet.MimeMessage
% import javax.mail.internet.MimeMultipart
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('Email').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements EmailInterface
-allbinary_implements(['EmailInterface']).

static_init() ->
    erlang:put({?MODULE, 'DEBUG'}, "mail.debug"),
    erlang:put({?MODULE, 'SMTP_HOST'}, "mail.smtp.host"),
    erlang:put({?MODULE, 'SMTP_PORT'}, "mail.smtp.port"),
    erlang:put({?MODULE, 'SMTP_USER'}, "mail.smtp.user"),
    erlang:put({?MODULE, 'SMTP_RETURN_ADDRESS'}, "mail.from"),
    erlang:put({?MODULE, 'SMTP_LOCAL_HOST'}, "mail.smtp.localhost"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, msg, undefined),
    allbinary_java:init_field(This, properties, undefined),
    allbinary_java:init_field(This, bs, undefined),
    allbinary_java:init_field(This, isDebug, false),
    ok.


new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase),
    This.

'$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    init_fields(This),
        erlang:put({This, isDebug}, false),
        (erlang:get({This, '$class'})):init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase).

new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined), is_boolean(IsDebug) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug),
    This.

'$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined), is_boolean(IsDebug) ->
    init_fields(This),
        erlang:put({This, isDebug}, IsDebug),
        (erlang:get({This, '$class'})):init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase).

% throws Exception
init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            erlang:put({local, ?MODULE, 'N67219', mimeBodyParts}, array:new(case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, HtmlAttachment)) of true -> 2; false -> 1 end, {default, undefined})),
            erlang:put({local, ?MODULE, 'N67219', mimeBodyParts}, array:set(0, 'MimeBodyPart':new(), erlang:get({local, ?MODULE, 'N67219', mimeBodyParts}))),
            (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):setText(Target_N67413, TextBody) end)(array:get(0, erlang:get({local, ?MODULE, 'N67219', mimeBodyParts}))),
            case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, HtmlAttachment)) of
                true ->
                InternetHeaders = 'InternetHeaders':new(),
                (erlang:get({InternetHeaders, '$class'})):addHeader(InternetHeaders, "Content-Type", "text/html"),
                case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ContentBase)) of
                    true ->
                    (erlang:get({InternetHeaders, '$class'})):addHeader(InternetHeaders, "Content-Base", ContentBase);
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67219', mimeBodyParts}, array:set(1, 'MimeBodyPart':new(InternetHeaders, (erlang:get({HtmlAttachment, '$class'})):getBytes(HtmlAttachment)), erlang:get({local, ?MODULE, 'N67219', mimeBodyParts})));
                false -> ok
            end,
            (erlang:get({This, '$class'})):init(This, Server, undefined, array:from_list(['InternetAddress':new(From)]), array:from_list(['InternetAddress':new(To)]), undefined, undefined, Subject, erlang:get({local, ?MODULE, 'N67219', mimeBodyParts}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):contains(Target_N67912, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N68021) -> (erlang:get({Target_N68021, '$class'})):put(Target_N68021, erlang:get({CommonStrings, 'EXCEPTION'}), This, "emailConstructor", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws MessagingException
init(This, Server, Authenticator, Addresses_from, Addresses_to, Addresses_cc, Addresses_bcc, Subject, MimeBodyParts) when (is_list(Server) orelse Server =:= undefined), (is_tuple(Addresses_from) orelse Addresses_from =:= undefined), (is_tuple(Addresses_to) orelse Addresses_to =:= undefined), (is_tuple(Addresses_cc) orelse Addresses_cc =:= undefined), (is_tuple(Addresses_bcc) orelse Addresses_bcc =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_tuple(MimeBodyParts) orelse MimeBodyParts =:= undefined) ->
        erlang:put({This, properties}, 'Properties':new()),
        (fun(Target_N68305) -> (erlang:get({Target_N68305, '$class'})):put(Target_N68305, erlang:get(allbinary_java:static_key('Email', 'SMTP_HOST')), Server) end)(erlang:get({This, properties})),
        try
            HostName = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            case (fun(Target_N68414) -> (erlang:get({Target_N68414, '$class'})):isEmpty(Target_N68414, HostName) end)('StringValidationUtil':getInstance()) of
                true ->
                case (fun(Target_N68457) -> (erlang:get({Target_N68457, '$class'})):contains(Target_N68457, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):putF(Target_N68516, "Unable to get HostName so using fake", This, "init()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (fun(Target_N68556) -> (erlang:get({Target_N68556, '$class'})):put(Target_N68556, erlang:get(allbinary_java:static_key('Email', 'SMTP_LOCAL_HOST')), "FakeHostName") end)(erlang:get({This, properties}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68621) -> (erlang:get({Target_N68621, '$class'})):contains(Target_N68621, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68680) -> (erlang:get({Target_N68680, '$class'})):put(Target_N68680, "Continuing on Exception: Unable to get HostName", This, "init()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):put(Target_N68728, erlang:get(allbinary_java:static_key('Email', 'SMTP_LOCAL_HOST')), "FakeHostName") end)(erlang:get({This, properties}))
        end,
        case erlang:get({This, isDebug}) of
            true ->
            (fun(Target_N68815) -> (erlang:get({Target_N68815, '$class'})):put(Target_N68815, erlang:get(allbinary_java:static_key('Email', 'DEBUG')), "true") end)(erlang:get({This, properties}));
            false -> ok
        end,
        Session = 'Session':getInstance(erlang:get({This, properties}), Authenticator),
        case erlang:get({This, isDebug}) of
            true ->
            (erlang:get({Session, '$class'})):setDebug(Session, true),
            erlang:put({This, bs}, 'ByteArrayOutputStream':new()),
            PrintStream = 'PrintStream':new(erlang:get({This, bs})),
            (erlang:get({Session, '$class'})):setDebugOut(Session, PrintStream);
            false -> ok
        end,
        erlang:put({This, msg}, 'MimeMessage':new(Session)),
        (fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):addFrom(Target_N69137, Addresses_from) end)(erlang:get({This, msg})),
        (fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):setRecipients(Target_N69171, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'TO'}), Addresses_to) end)(erlang:get({This, msg})),
        (fun(Target_N69229) -> (erlang:get({Target_N69229, '$class'})):setRecipients(Target_N69229, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'CC'}), Addresses_cc) end)(erlang:get({This, msg})),
        (fun(Target_N69287) -> (erlang:get({Target_N69287, '$class'})):setRecipients(Target_N69287, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'BCC'}), Addresses_bcc) end)(erlang:get({This, msg})),
        (fun(Target_N69345) -> (erlang:get({Target_N69345, '$class'})):setSubject(Target_N69345, Subject) end)(erlang:get({This, msg})),
        MimeMultipart = 'MimeMultipart':new(),
        lists:foreach(fun(I) ->
            (erlang:get({MimeMultipart, '$class'})):addBodyPart(MimeMultipart, array:get(I, MimeBodyParts))
        end, lists:seq(0, array:size(MimeBodyParts) - 1)),
        (fun(Target_N69543) -> (erlang:get({Target_N69543, '$class'})):setContent(Target_N69543, MimeMultipart) end)(erlang:get({This, msg})).

getMimeMessage(This) ->
        erlang:get({This, msg}).

getDebugInfo(This) ->
        try
        case erlang:get({This, isDebug}) of
            true ->
            throw({'$return', allbinary_java:string_concat(["More Logging Before This To Standard Out: ", allbinary_java:to_string((fun(Target_N69877) -> (erlang:get({Target_N69877, '$class'})):toString(Target_N69877) end)(erlang:get({This, bs})))])});
            false ->
            throw({'$return', "Debugging Is Off"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
log(This) ->
        allbinary_java:string_concat(["\nHashMap: ", (fun(Target_N69948) -> (erlang:get({Target_N69948, '$class'})):toString(Target_N69948) end)((erlang:get({This, '$class'})):toHashMap(This))]).

% throws Exception
toHashMap(This) ->
        try
        try
            HashMap = (fun(Target_N70029) -> (erlang:get({Target_N70029, '$class'})):createHashMap(Target_N70029) end)('StdUtil':getInstance()),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'SERVER')), (fun(Target_N70108) -> (erlang:get({Target_N70108, '$class'})):get(Target_N70108, erlang:get(allbinary_java:static_key('Email', 'SMTP_HOST'))) end)(erlang:get({This, properties}))),
            erlang:put({local, ?MODULE, 'N70002', addresses}, (fun(Target_N70169) -> (erlang:get({Target_N70169, '$class'})):getFrom(Target_N70169) end)(erlang:get({This, msg}))),
            case (erlang:get({local, ?MODULE, 'N70002', addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'FROM')), (fun(Target_N70277) -> (erlang:get({Target_N70277, '$class'})):toString(Target_N70277) end)(array:get(Index, erlang:get({local, ?MODULE, 'N70002', addresses}))))
                end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N70002', addresses})) - 1));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N70002', addresses}, (fun(Target_N70400) -> (erlang:get({Target_N70400, '$class'})):getRecipients(Target_N70400, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'TO'})) end)(erlang:get({This, msg}))),
            case (erlang:get({local, ?MODULE, 'N70002', addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'TO')), (fun(Target_N70516) -> (erlang:get({Target_N70516, '$class'})):toString(Target_N70516) end)(array:get(Index, erlang:get({local, ?MODULE, 'N70002', addresses}))))
                end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N70002', addresses})) - 1));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N70002', addresses}, (fun(Target_N70639) -> (erlang:get({Target_N70639, '$class'})):getRecipients(Target_N70639, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'CC'})) end)(erlang:get({This, msg}))),
            case (erlang:get({local, ?MODULE, 'N70002', addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'CC')), (fun(Target_N70755) -> (erlang:get({Target_N70755, '$class'})):toString(Target_N70755) end)(array:get(Index, erlang:get({local, ?MODULE, 'N70002', addresses}))))
                end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N70002', addresses})) - 1));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N70002', addresses}, (fun(Target_N70878) -> (erlang:get({Target_N70878, '$class'})):getRecipients(Target_N70878, erlang:get({erlang:get(allbinary_java:static_key('Message', 'RecipientType')), 'BCC'})) end)(erlang:get({This, msg}))),
            case (erlang:get({local, ?MODULE, 'N70002', addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'BCC')), (fun(Target_N70994) -> (erlang:get({Target_N70994, '$class'})):toString(Target_N70994) end)(array:get(Index, erlang:get({local, ?MODULE, 'N70002', addresses}))))
                end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N70002', addresses})) - 1));
                false -> ok
            end,
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'SUBJECT')), (fun(Target_N71138) -> (erlang:get({Target_N71138, '$class'})):getSubject(Target_N71138) end)(erlang:get({This, msg}))),
            MimeMultipart = (fun(Target_N71174) -> (erlang:get({Target_N71174, '$class'})):getContent(Target_N71174) end)(erlang:get({This, msg})),
            case (MimeMultipart =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    Content = (fun(Target_N71261) -> (erlang:get({Target_N71261, '$class'})):getContent(Target_N71261) end)((erlang:get({MimeMultipart, '$class'})):getBodyPart(MimeMultipart, Index)),
                    (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('EmailData', 'CONTENT')), Content)
                end, lists:seq(0, (erlang:get({MimeMultipart, '$class'})):getCount(MimeMultipart) - 1));
                false -> ok
            end,
            throw({'$return', HashMap})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71472) -> (erlang:get({Target_N71472, '$class'})):contains(Target_N71472, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):put(Target_N71531, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toHashMap()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('EmailData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This)),
        Node.

% throws Exception
toXmlDoc(This) ->
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).

