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
% package org.allbinary.business.context.modules.storefront

-module('StoreFrontData').
-allbinary_package('org.allbinary.business.context.modules.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreFrontData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'CANCEL'}, "Cancel Store Front"),
    erlang:put({This, 'SELECT'}, "Select Store Front"),
    erlang:put({This, 'INSTALL'}, "Install Store Front"),
    erlang:put({This, 'INSTALL_COMPLETE'}, "Install Store Front Complete"),
    erlang:put({This, 'NAME'}, "STOREFRONT_NAME"),
    erlang:put({This, 'CURRENTHOSTNAME'}, "STOREFRONT_CURRENTHOSTNAME"),
    erlang:put({This, 'CURRENTHOSTNAMEPATH'}, "STOREFRONT_CURRENTHOSTNAMEPATH"),
    erlang:put({This, 'CURRENTHOMEHOSTNAME'}, "STOREFRONT_CURRENTHOMEHOSTNAME"),
    erlang:put({This, 'CURRENTHOMEHOSTNAMEPATH'}, "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"),
    erlang:put({This, 'HOMEHOSTNAME'}, "STOREFRONT_HOMEHOSTNAME"),
    erlang:put({This, 'HOMEHOSTNAMEPATH'}, "STOREFRONT_HOMEHOSTNAMEPATH"),
    erlang:put({This, 'HOSTNAME'}, "STOREFRONT_HOSTNAME"),
    erlang:put({This, 'HOSTNAMEPATH'}, "STOREFRONT_HOSTNAMEPATH"),
    erlang:put({This, 'TESTHOMEHOSTNAME'}, "STOREFRONT_TESTHOMEHOSTNAME"),
    erlang:put({This, 'TESTHOMEHOSTNAMEPATH'}, "STOREFRONT_TESTHOMEHOSTNAMEPATH"),
    erlang:put({This, 'TESTHOSTNAME'}, "STOREFRONT_TESTHOSTNAME"),
    erlang:put({This, 'TESTHOSTNAMEPATH'}, "STOREFRONT_TESTHOSTNAMEPATH"),
    erlang:put({This, 'IMAGEPATH'}, "STOREFRONT_IMAGEPATH"),
    erlang:put({This, 'STATICPATH'}, "STOREFRONT_STATICPATH"),
    erlang:put({This, 'CATEGORYPATH'}, "STOREFRONT_CATEGORYPATH"),
    erlang:put({This, 'INVENTORYCONTROL'}, "STOREFRONT_INVENTORYCONTROL"),
    erlang:put({This, 'CONFIGURATION'}, "STOREFRONT_CONFIGURATION"),
    erlang:put({This, 'SUBSTORES'}, "STOREFRONT_SUBSTORES"),
    erlang:put({This, 'TAGLOCATION'}, "STOREFRONT_TAGLOCATION"),
    erlang:put({This, 'PACKAGELOCATION'}, "STOREFRONT_PACKAGELOCATION"),
    erlang:put({This, 'FTP'}, "STOREFRONT_FTP"),
    erlang:put({This, 'FTPPATH'}, "STOREFRONT_FTPPATH"),
    erlang:put({This, 'FTPUSERNAME'}, "STOREFRONT_FTPUSERNAME"),
    erlang:put({This, 'FTPPASSWORD'}, "STOREFRONT_FTPPASSWORD"),
    erlang:put({This, 'TESTFTP'}, "STOREFRONT_TESTFTP"),
    erlang:put({This, 'TESTFTPPATH'}, "STOREFRONT_TESTFTPPATH"),
    erlang:put({This, 'TESTFTPUSERNAME'}, "STOREFRONT_TESTFTPUSERNAME"),
    erlang:put({This, 'TESTFTPPASSWORD'}, "STOREFRONT_TESTFTPPASSWORD"),
    erlang:put({This, 'SELECTSTORENAME'}, "STOREFRONT_SELECTSTORENAME"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreFrontData', instance)).

