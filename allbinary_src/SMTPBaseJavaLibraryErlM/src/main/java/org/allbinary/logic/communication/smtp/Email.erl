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
    put({?MODULE, 'DEBUG'}, "mail.debug"),
    put({?MODULE, 'SMTP_HOST'}, "mail.smtp.host"),
    put({?MODULE, 'SMTP_PORT'}, "mail.smtp.port"),
    put({?MODULE, 'SMTP_USER'}, "mail.smtp.user"),
    put({?MODULE, 'SMTP_RETURN_ADDRESS'}, "mail.from"),
    put({?MODULE, 'SMTP_LOCAL_HOST'}, "mail.smtp.localhost"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, msg, undefined),
    allbinary_java:init_field(This, properties, undefined),
    allbinary_java:init_field(This, bs, undefined),
    allbinary_java:init_field(This, isDebug, false),
    ok.


new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase),
    This.

'$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
    init_fields(This),
        put({This, isDebug}, false),
        (get({This, '$class'})):init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase).

new(From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined), is_boolean(IsDebug) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug),
    This.

'$init'(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase, IsDebug) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined), is_boolean(IsDebug) ->
    init_fields(This),
        put({This, isDebug}, IsDebug),
        (get({This, '$class'})):init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase).

% throws Exception
init(This, From, To, Subject, Server, TextBody, HtmlAttachment, ContentBase) when (is_list(From) orelse From =:= undefined), (is_list(To) orelse To =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_list(Server) orelse Server =:= undefined), (is_list(TextBody) orelse TextBody =:= undefined), (is_list(HtmlAttachment) orelse HtmlAttachment =:= undefined), (is_list(ContentBase) orelse ContentBase =:= undefined) ->
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            MimeBodyParts = array:new(case (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, HtmlAttachment)) of true -> 2; false -> 1 end, {default, undefined}),
            array:set(0, 'MimeBodyPart':new(), MimeBodyParts),
            (fun(Target_N67413) -> (get({Target_N67413, '$class'})):setText(Target_N67413, TextBody) end)(array:get(0, MimeBodyParts)),
            case (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, HtmlAttachment)) of
                true ->
                InternetHeaders = 'InternetHeaders':new(),
                (get({InternetHeaders, '$class'})):addHeader(InternetHeaders, "Content-Type", "text/html"),
                case (not (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, ContentBase)) of
                    true ->
                    (get({InternetHeaders, '$class'})):addHeader(InternetHeaders, "Content-Base", ContentBase);
                    false -> ok
                end,
                array:set(1, 'MimeBodyPart':new(InternetHeaders, (get({HtmlAttachment, '$class'})):getBytes(HtmlAttachment)), MimeBodyParts);
                false -> ok
            end,
            (get({This, '$class'})):init(This, Server, undefined, array:from_list(['InternetAddress':new(From)]), array:from_list(['InternetAddress':new(To)]), undefined, undefined, Subject, MimeBodyParts)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67912) -> (get({Target_N67912, '$class'})):contains(Target_N67912, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "emailConstructor", E);
                false -> ok
            end,
            erlang:error(E)
        end.

% throws MessagingException
init(This, Server, Authenticator, Addresses_from, Addresses_to, Addresses_cc, Addresses_bcc, Subject, MimeBodyParts) when (is_list(Server) orelse Server =:= undefined), (is_tuple(Addresses_from) orelse Addresses_from =:= undefined), (is_tuple(Addresses_to) orelse Addresses_to =:= undefined), (is_tuple(Addresses_cc) orelse Addresses_cc =:= undefined), (is_tuple(Addresses_bcc) orelse Addresses_bcc =:= undefined), (is_list(Subject) orelse Subject =:= undefined), (is_tuple(MimeBodyParts) orelse MimeBodyParts =:= undefined) ->
        put({This, properties}, 'Properties':new()),
        (get({get({This, properties}), '$class'})):put(get({This, properties}), get(allbinary_java:static_key('Email', 'SMTP_HOST')), Server),
        try
            HostName = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            case (fun(Target_N68414) -> (get({Target_N68414, '$class'})):isEmpty(Target_N68414, HostName) end)('StringValidationUtil':getInstance()) of
                true ->
                case (fun(Target_N68457) -> (get({Target_N68457, '$class'})):contains(Target_N68457, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Unable to get HostName so using fake", This, "init()");
                    false -> ok
                end,
                (get({get({This, properties}), '$class'})):put(get({This, properties}), get(allbinary_java:static_key('Email', 'SMTP_LOCAL_HOST')), "FakeHostName");
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68621) -> (get({Target_N68621, '$class'})):contains(Target_N68621, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Continuing on Exception: Unable to get HostName", This, "init()", E);
                false -> ok
            end,
            (get({get({This, properties}), '$class'})):put(get({This, properties}), get(allbinary_java:static_key('Email', 'SMTP_LOCAL_HOST')), "FakeHostName")
        end,
        case get({This, isDebug}) of
            true ->
            (get({get({This, properties}), '$class'})):put(get({This, properties}), get(allbinary_java:static_key('Email', 'DEBUG')), "true");
            false -> ok
        end,
        Session = 'Session':getInstance(get({This, properties}), Authenticator),
        case get({This, isDebug}) of
            true ->
            (get({Session, '$class'})):setDebug(Session, true),
            put({This, bs}, 'ByteArrayOutputStream':new()),
            PrintStream = 'PrintStream':new(get({This, bs})),
            (get({Session, '$class'})):setDebugOut(Session, PrintStream);
            false -> ok
        end,
        put({This, msg}, 'MimeMessage':new(Session)),
        (get({get({This, msg}), '$class'})):addFrom(get({This, msg}), Addresses_from),
        (get({get({This, msg}), '$class'})):setRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'TO'}), Addresses_to),
        (get({get({This, msg}), '$class'})):setRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'CC'}), Addresses_cc),
        (get({get({This, msg}), '$class'})):setRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'BCC'}), Addresses_bcc),
        (get({get({This, msg}), '$class'})):setSubject(get({This, msg}), Subject),
        MimeMultipart = 'MimeMultipart':new(),
        lists:foreach(fun(I) ->
            (get({MimeMultipart, '$class'})):addBodyPart(MimeMultipart, array:get(I, MimeBodyParts))
        end, lists:seq(0, array:size(MimeBodyParts) - 1)),
        (get({get({This, msg}), '$class'})):setContent(get({This, msg}), MimeMultipart).

getMimeMessage(This) ->
        get({This, msg}).

getDebugInfo(This) ->
        try
        case get({This, isDebug}) of
            true ->
            throw({'$return', allbinary_java:string_concat(["More Logging Before This To Standard Out: ", allbinary_java:to_string((get({get({This, bs}), '$class'})):toString(get({This, bs})))])});
            false ->
            throw({'$return', "Debugging Is Off"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
log(This) ->
        allbinary_java:string_concat(["\nHashMap: ", (fun(Target_N69948) -> (get({Target_N69948, '$class'})):toString(Target_N69948) end)((get({This, '$class'})):toHashMap(This))]).

% throws Exception
toHashMap(This) ->
        try
        try
            HashMap = (fun(Target_N70029) -> (get({Target_N70029, '$class'})):createHashMap(Target_N70029) end)('StdUtil':getInstance()),
            (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'SERVER')), (get({get({This, properties}), '$class'})):get(get({This, properties}), get(allbinary_java:static_key('Email', 'SMTP_HOST')))),
            put({local, addresses}, (get({get({This, msg}), '$class'})):getFrom(get({This, msg}))),
            case (get({local, addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'FROM')), (fun(Target_N70277) -> (get({Target_N70277, '$class'})):toString(Target_N70277) end)(array:get(Index, get({local, addresses}))))
                end, lists:seq(0, array:size(get({local, addresses})) - 1));
                false -> ok
            end,
            put({local, addresses}, (get({get({This, msg}), '$class'})):getRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'TO'}))),
            case (get({local, addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'TO')), (fun(Target_N70516) -> (get({Target_N70516, '$class'})):toString(Target_N70516) end)(array:get(Index, get({local, addresses}))))
                end, lists:seq(0, array:size(get({local, addresses})) - 1));
                false -> ok
            end,
            put({local, addresses}, (get({get({This, msg}), '$class'})):getRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'CC'}))),
            case (get({local, addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'CC')), (fun(Target_N70755) -> (get({Target_N70755, '$class'})):toString(Target_N70755) end)(array:get(Index, get({local, addresses}))))
                end, lists:seq(0, array:size(get({local, addresses})) - 1));
                false -> ok
            end,
            put({local, addresses}, (get({get({This, msg}), '$class'})):getRecipients(get({This, msg}), get({get(allbinary_java:static_key('Message', 'RecipientType')), 'BCC'}))),
            case (get({local, addresses}) =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'BCC')), (fun(Target_N70994) -> (get({Target_N70994, '$class'})):toString(Target_N70994) end)(array:get(Index, get({local, addresses}))))
                end, lists:seq(0, array:size(get({local, addresses})) - 1));
                false -> ok
            end,
            (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'SUBJECT')), (get({get({This, msg}), '$class'})):getSubject(get({This, msg}))),
            MimeMultipart = (get({get({This, msg}), '$class'})):getContent(get({This, msg})),
            case (MimeMultipart =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    Content = (fun(Target_N71261) -> (get({Target_N71261, '$class'})):getContent(Target_N71261) end)((get({MimeMultipart, '$class'})):getBodyPart(MimeMultipart, Index)),
                    (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('EmailData', 'CONTENT')), Content)
                end, lists:seq(0, (get({MimeMultipart, '$class'})):getCount(MimeMultipart) - 1));
                false -> ok
            end,
            throw({'$return', HashMap})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71472) -> (get({Target_N71472, '$class'})):contains(Target_N71472, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "toHashMap()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('EmailData', 'NAME')), (get({This, '$class'})):toHashMap(This)),
        Node.

% throws Exception
toXmlDoc(This) ->
        erlang:error({'Exception', get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).

