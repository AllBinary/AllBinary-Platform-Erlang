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
% package org.allbinary.business.context.modules.storefronts
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.globals.URLGLOBALS

-module('BasicStoreFront').
-allbinary_package('org.allbinary.business.context.modules.storefronts').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasicStoreFrontInterface
-allbinary_implements(['BasicStoreFrontInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, basketName, undefined),
    allbinary_java:init_field(This, homeHostName, undefined),
    allbinary_java:init_field(This, homeHostNamePath, undefined),
    allbinary_java:init_field(This, hostName, undefined),
    allbinary_java:init_field(This, hostNamePath, undefined),
    allbinary_java:init_field(This, testHomeHostName, undefined),
    allbinary_java:init_field(This, testHomeHostNamePath, undefined),
    allbinary_java:init_field(This, testHostName, undefined),
    allbinary_java:init_field(This, testHostNamePath, undefined),
    allbinary_java:init_field(This, imagePath, undefined),
    allbinary_java:init_field(This, staticPath, undefined),
    allbinary_java:init_field(This, categoryPath, undefined),
    allbinary_java:init_field(This, inventoryControl, undefined),
    allbinary_java:init_field(This, subStores, undefined),
    allbinary_java:init_field(This, tagLocation, undefined),
    allbinary_java:init_field(This, packageLocation, undefined),
    allbinary_java:init_field(This, ftp, undefined),
    allbinary_java:init_field(This, ftpPath, undefined),
    allbinary_java:init_field(This, ftpUserName, undefined),
    allbinary_java:init_field(This, ftpPassword, undefined),
    allbinary_java:init_field(This, testFtp, undefined),
    allbinary_java:init_field(This, testFtpPath, undefined),
    allbinary_java:init_field(This, testFtpUserName, undefined),
    allbinary_java:init_field(This, testFtpPassword, undefined),
    allbinary_java:init_field(This, timeCreated, undefined),
    allbinary_java:init_field(This, lastModified, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(StoreHashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreHashMap),
    This.

'$init'(This, StoreHashMap) ->
    init_fields(This),
        StoreFrontData = 'StoreFrontData':getInstance(),
        erlang:put({This, name}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'NAME'}))),
        erlang:put({This, userName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')))),
        erlang:put({This, basketName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'NAME'}))),
        erlang:put({This, homeHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOMEHOSTNAME'}))),
        erlang:put({This, homeHostNamePath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOMEHOSTNAMEPATH'}))),
        erlang:put({This, hostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOSTNAME'}))),
        erlang:put({This, hostNamePath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOSTNAMEPATH'}))),
        erlang:put({This, testHomeHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAME'}))),
        erlang:put({This, testHomeHostNamePath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAMEPATH'}))),
        erlang:put({This, testHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOSTNAME'}))),
        erlang:put({This, testHostNamePath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOSTNAMEPATH'}))),
        erlang:put({This, imagePath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'IMAGEPATH'}))),
        erlang:put({This, staticPath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'STATICPATH'}))),
        erlang:put({This, categoryPath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'CATEGORYPATH'}))),
        erlang:put({This, inventoryControl}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'INVENTORYCONTROL'}))),
        erlang:put({This, subStores}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'SUBSTORES'}))),
        erlang:put({This, tagLocation}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TAGLOCATION'}))),
        erlang:put({This, packageLocation}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'PACKAGELOCATION'}))),
        erlang:put({This, ftp}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTP'}))),
        erlang:put({This, ftpPath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTPPATH'}))),
        erlang:put({This, ftpUserName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTPUSERNAME'}))),
        erlang:put({This, ftpPassword}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTPPASSWORD'}))),
        erlang:put({This, testFtp}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTP'}))),
        erlang:put({This, testFtpPath}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTPPATH'}))),
        erlang:put({This, testFtpUserName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTPUSERNAME'}))),
        erlang:put({This, testFtpPassword}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTPPASSWORD'}))),
        erlang:put({This, timeCreated}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({'EntryData':getInstance(), 'TIMECREATED'}))),
        erlang:put({This, lastModified}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

getTestHtmlPath(This) ->
        ('URLGLOBALS':getTestHtmlPath() + (erlang:get({This, '$class'})):getCurrentHostNamePath(This)).

getCurrentHostName(This) ->
        erlang:put({local, ?MODULE, 'N68768', location}, undefined),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N68768', location}, (erlang:get({This, '$class'})):getTestHostName(This));
            false ->
            erlang:put({local, ?MODULE, 'N68768', location}, (erlang:get({This, '$class'})):getHostName(This))
        end,
        erlang:get({local, ?MODULE, 'N68768', location}).

getCurrentHostNamePath(This) ->
        erlang:put({local, ?MODULE, 'N68934', location}, undefined),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N68934', location}, (erlang:get({This, '$class'})):getTestHostNamePath(This));
            false ->
            erlang:put({local, ?MODULE, 'N68934', location}, (erlang:get({This, '$class'})):getHostNamePath(This))
        end,
        erlang:get({local, ?MODULE, 'N68934', location}).

getCurrentHomeHostName(This) ->
        erlang:put({local, ?MODULE, 'N69100', location}, undefined),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N69100', location}, (erlang:get({This, '$class'})):getTestHomeHostName(This));
            false ->
            erlang:put({local, ?MODULE, 'N69100', location}, (erlang:get({This, '$class'})):getHomeHostName(This))
        end,
        erlang:get({local, ?MODULE, 'N69100', location}).

getCurrentHomeHostNamePath(This) ->
        erlang:put({local, ?MODULE, 'N69266', location}, undefined),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N69266', location}, (erlang:get({This, '$class'})):getTestHomeHostNamePath(This));
            false ->
            erlang:put({local, ?MODULE, 'N69266', location}, (erlang:get({This, '$class'})):getHomeHostNamePath(This))
        end,
        erlang:get({local, ?MODULE, 'N69266', location}).

getName(This) ->
        erlang:get({This, name}).

getUserName(This) ->
        erlang:get({This, userName}).

getBasketName(This) ->
        erlang:get({This, basketName}).

getHomeHostName(This) ->
        erlang:get({This, homeHostName}).

getHomeHostNamePath(This) ->
        erlang:get({This, homeHostNamePath}).

getHostName(This) ->
        erlang:get({This, hostName}).

getHostNamePath(This) ->
        erlang:get({This, hostNamePath}).

getTestHomeHostName(This) ->
        erlang:get({This, testHomeHostName}).

getTestHomeHostNamePath(This) ->
        erlang:get({This, testHomeHostNamePath}).

getTestHostName(This) ->
        erlang:get({This, testHostName}).

getTestHostNamePath(This) ->
        erlang:get({This, testHostNamePath}).

getStaticPath(This) ->
        erlang:get({This, staticPath}).

getCategoryPath(This) ->
        erlang:get({This, categoryPath}).

getInventoryControl(This) ->
        erlang:get({This, inventoryControl}).

% throws Exception
getSubStores(This) ->
        try
        try
            Tokenizer = 'Tokenizer':new(erlang:get({'CommonSeps':getInstance(), 'SEMICOLON'})),
            SubStoreVector = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, erlang:get({This, subStores}), 'BasicArrayListD':new()),
            throw({'$return', SubStoreVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTagLocation(This) ->
        erlang:get({This, tagLocation}).

getPackageLocation(This) ->
        erlang:get({This, packageLocation}).

getFtp(This) ->
        erlang:get({This, ftp}).

getFtpUserName(This) ->
        erlang:get({This, ftpUserName}).

getFtpPassword(This) ->
        erlang:get({This, ftpPassword}).

getTestFtp(This) ->
        erlang:get({This, testFtp}).

getTestFtpUserName(This) ->
        erlang:get({This, testFtpUserName}).

getTestFtpPassword(This) ->
        erlang:get({This, testFtpPassword}).

getFtpPath(This) ->
        erlang:get({This, ftpPath}).

getTestFtpPath(This) ->
        erlang:get({This, testFtpPath}).

getTimeCreated(This) ->
        erlang:get({This, timeCreated}).

getLastModified(This) ->
        erlang:get({This, lastModified}).

