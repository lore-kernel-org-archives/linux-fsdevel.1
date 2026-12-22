Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908153;
	b=cxpLLaMwRu+b+jtbrTyjHvBNyGvmjUck5lqhCxdUFF27TReJ9L9reMBM9ILumrkSPbIh
	 rkFKx+m+9jwUVU+aTyIAVebkKmzKsaeCIkmzIEmgqrjtJRaQa4Z0CGDemmSmQzQNMH1k6
	 KYF8cSZvtlyuOp+fHmGms3qcvhUoFtwPcPgooHbHKshW3/U40S8DNhA5PvJbpq3bCroRV
	 yBU6PoW0+sXbcsMo5K2mFJ8m7eZPpAI0tXXacWkTW3EsizJtKpX/U91/Er1Gm3IcopVLJ
	 AyPXOr1VBwtzIzFEfsHBCHxQGmiUUuoZc8axA3++19A9ZTMv/rfGWQiwane2kR8ol3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908153;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=592SmDPBj1lK0wmX2aaCJQ3UhEgi/Bntvd2EZ8viMP8=;
	b=vCtl2PXU3BxjXAY4Xssl7rVbFv55uvYmaw8WGslSbQm+rN+VzGcBc2aeCn8BJ2Qihxzl
	 fhbgrxzVvh9R8ubkGsmiPHGBW2F5SnNjLRsrOEHYyhTWx200tLEtSQ4ZcrYGwtlwx0m+O
	 1lnIaaG6B1pdZneHPsZV2zZ7B0am9onCU1PC+pXN+TlCFED1QW9kX/F/AuS4XaGzW7HI9
	 Uuek3Uf44JBKKVFkWgO2Jci+SKWUT7eXn5kvHj+10+kiC931RIUxJ/wMomhhnnxIb5Bq1
	 YpEIebP7EiHkLOGtclznOoGppz7SVIM0BhwSzZHzsIJBLiexYR9HnMkJTYzF/B1LrIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iCjp3YHL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.62
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011062.outbound.protection.outlook.com [52.103.72.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508B4606A337
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 02:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508B4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iCjp3YHL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hz6pjZ997q+DR0Uv8XAyrLhocnVtHjH3iLtFqBTs3wJkCgogv3HWhRO813qlxdgX9DH3ib+0WYTMcSMYXUsPoTM8NkEe/BC8wCdUuDGVMk7drzs5bh7PtMhinJLyApyt4aDh0VLeoxD66ehrj+U1aC8Spim9EJCiYiQeUsveeBL2JtVI/NgLNY5fmmtoncldtRcjiVC40brVswyQCq4MEvl0ApAo0PQFKvgs5n69AdItuEzSue/KcOiei1/xeCOZ6KRMjXYScT+wbXFR31F49teyy980zl98nKD+WCIaO4FyAsBMjzauKRUlEwD8LakpYaUGh50Oho8OGRbNjMyvQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=592SmDPBj1lK0wmX2aaCJQ3UhEgi/Bntvd2EZ8viMP8=;
 b=a990OScPq3pOFE/jSkOklLRoyXaolD/Lp+2kaJil9CleOfj0u4o9EC0ozZgH2LuXAPmapQcJ+dz9z0jJCMt3rDoDzK5Hefcv/nBCzTTYpSZDvpYhZk9UdtmseoyyB/lpQXh2U6lEDvBG6dS+8HqE8yM6EZC4hMVRVau9JhQWorRVoeoIAipZKkzLZrfKKsuW5XzsGA89+7i/K4SIl+csTnSwj2dGPMXFQ3a/MrPK2YYi1t94OQOjgQ32+cNocrS6Sm+sRJy7CImU4k6uiqCpajTlAz1pGJqlc52rG614VyU4jAkE/D6eBMyaUlsq3Uj3ro4p9+MzHqmt4HTJEk+Uxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=592SmDPBj1lK0wmX2aaCJQ3UhEgi/Bntvd2EZ8viMP8=;
 b=iCjp3YHLZxYzLNnBVHFGJ8OsPzoWDw3f9uf6Cc5R7nV9LcbmBQdNJU7i59Yb+UDfJnsr3XUmowPjBqoRzDTMSfKBglfnUpfQAJ+NDD9IdHpRGHlnHea9he1LqAfTeI3LTO4sclsN4aChPrJq27jtXemhyWP+Hw7LbH1ZRnMBwxwWHq9E0gpl6J/Cjm5fE0zV90uK9w0QtKP3MxgAWmXSyBdO28bB2G1VekmKA6rD647eQWL4iPgp1txh3n9uDUiVTm3+mKWnA1R9AFecleLHwbMIsJCTMuesj+Ht+jKMe1zM1utXLgicq8au3NbRuMyymilf3fP6pn4amGza0CYsrw==
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:235::14)
 by SY0P300MB0401.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:285::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 02:55:49 +0000
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3]) by SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:55:49 +0000
From: Heath Sims <sims39@hotmail.com>
To: "viro@zeniv.linux.org.uk" <viro@zeniv.linux.org.uk>, "brauner@kernel.org"
	<brauner@kernel.org>
CC: "jack@suse.cz" <jack@suse.cz>, "linux-fsdevel@vger.kernel.org"
	<linux-fsdevel@vger.kernel.org>
Subject: Feature request: Revocation of supervisor-granted open file
 descriptions
Thread-Topic: Feature request: Revocation of supervisor-granted open file
 descriptions
Thread-Index: AQHdkb/XbZJnpEOoskaqTCOkYC84kQ==
Date: Tue, 22 Dec 2026 02:55:49 +0000
Message-ID:
 <SY7P300MB0198C8483E7DA7F33FB629B2C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY7P300MB0198:EE_|SY0P300MB0401:EE_
x-ms-office365-filtering-correlation-id: d6fd6eb1-c151-4e61-cf00-08df5fd71580
x-ms-exchange-slblob-mailprops:
 jt3MPKJsIx9sQz0pu3WskAq89eF2IlSZOgy9DWcPUYLCCCGPs7N1wxEKYtk48SIQYvF0NbbjtfnLgI1xgmffrfEzINIw2GENa09wiaYnt3U9m4tlSo2JK9NbJLsy0ddFYHqtt2ffFzGLZxwMh5hSXEbN05hsbrVNcKoqsI1uIqGYTq4SybBwBSSwdEoBO06ql29SGScExWR5D51E5ZVxPynYEIBVqMcwDXjBkB89Nq4yorB+B76xQHlKcCpKsL0szwgW8EPFM7YCHOtUGaGGhdwQIl/YUCg3z5D5ae73IrZs8OchO2/c2F5dGrOzGJmU83yGROdXw9IeS71No7oYtGtz4dJnRlpFKKtLLHslFQkaHJ8WESPcSUQGz/ndfiNWGj6yuUPIrAGhC84azvWqyEqyPYGZ3IJibvMZDWar1HdEwT64VL2GBeO+TL/S4NTpJ75JPGkyqmILqCEJcsVDUG5hfVHVgqhesEM321nPGxOWDys09y+3Yv/pos+CdNxD/gnppwv/BLrljcmagSiJyNEM4s19JImp9+rOblE3ul1oOklNlgWgFh3MOSjv0ok9r5dIq4gZfS5c5ONVpRnIA1REP3MKG+Z2BJTQKs82EG1OI3zQE212ovUIwqlpiy54hgrDlwet4bMHVPyx1Q9HNsRy7lKWHYds3048jSQdbxyRjgZJeA0MnoZhsLmyXgZXrHgYLA10njFgz1hSLu/exjwGiQGV9A7rrmrJNTXrnnvtSQKNHVUvRI5fzhw5EktC
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|8060799015|8062599012|19110799012|31061999003|13031999006|24021099003|41001999006|15080799012|37011999003|55001999006|12121999013|40105399003|102099032|440099028|26104999009|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?XnjfHo0VG5RzNYo+YwqwPeJCs6OF81OFVDmYMbzMRkjgWkorVYS2ZbJdS7?=
 =?iso-8859-1?Q?yr5K+tla6S3C1lv/04acKV8pwtykb1wlLQ6WG3Ce14ZjgYwryujWYfXyDo?=
 =?iso-8859-1?Q?N8Ltdk57Q5TUf7Wh0Gp3j1WhD9js9oEpyGqNzWMqASNqdAQwJz1Hs0t23S?=
 =?iso-8859-1?Q?G6RERTu3jd0FuDNbR06fcl0eBd1DRuvNL+hJUEUvuN94MpSziRaPUIATN1?=
 =?iso-8859-1?Q?IMro2W7vZL3mD0yTrSqGUim33JaVPY5/H1LzYwdjNlY2Zzx4TeKVQvywRi?=
 =?iso-8859-1?Q?zVwKOLf0aArTrh/9YPWd8SwXp8lci5UmANYqpqg8DQOtGctzceBo0pk4H0?=
 =?iso-8859-1?Q?P7dv6SOlmTuEil186+XnCQOGXnO66Y6i0pbfycf9Dtuu9BEUCANCys/TKU?=
 =?iso-8859-1?Q?rfVOHVg/bdlRxuHGn4W9AvyykraHIfBxYWUxYyHVjYHzR1rCLE6TdCVwU5?=
 =?iso-8859-1?Q?+Kd9IH1v4Z97hN2GJiRl5yPi/wqZEcc31R921UNPPkflwrcAZ+druZSFor?=
 =?iso-8859-1?Q?e2LWDQa4U0G5uSrHQ/SaiXC8ZRXIXG/JU5i9gBmoJzfNuFDj+VRH/gQFsq?=
 =?iso-8859-1?Q?XX2SSvedQ0vwBxmpBsurlLNrGPzHgX4t01NKfcG5E9tojXmnimyBwHK80T?=
 =?iso-8859-1?Q?496VH7pXUdUz9S7DzO5dNqdQcxDTHT1TvDJa/kxYBQ7bcnRPw9NDih8633?=
 =?iso-8859-1?Q?xvNZ9hn1QU+AES5hoN4FIR4+/9C5Lp8H4umo+D6scNFd57Nl9eepdgFiGd?=
 =?iso-8859-1?Q?ktnpGWeGlZHm1QsPoFKi0+DzgGnQUJ++gTZ0Zl6YUdzW1y088CrxrAnKAk?=
 =?iso-8859-1?Q?rxRXFdKRSpYhKDZMVeC4C3mTij49BA3eSBPcGuz69PPUJtxB0mNDGCmtbz?=
 =?iso-8859-1?Q?kHJnJkm+1RW3B4zHDra96NN6JVll+LIc7qCgf1CH1oBGVPDI3sJHDIJZGP?=
 =?iso-8859-1?Q?WsQrqbpNLz6xwARFj/p4nzO2bdVdc5hPhw6eWTasQaE3aX+o4QlwWgiXvK?=
 =?iso-8859-1?Q?E8zwvBBOmc/XAav20SruNi+dCir4Ru1VHu8shx7H0EBgtjaV/PaU8u7Q2v?=
 =?iso-8859-1?Q?r6uxHKJqwY4kH6jjLrTdUh1eGl7LC7c9CjLnlMdzvWRgrYeikk7HcWNue1?=
 =?iso-8859-1?Q?QPwV+Wpp7FZtEsWXJgarTYuKRKLnc=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?wliGVdg0T6FkR/PRjD08l0A7zhw0YpyKhyiqJcyAHT21EM9A7KDKLFmeOO?=
 =?iso-8859-1?Q?80A2ARzWkY99B6m3R2AIEaFsCW5oSl2ZRwT/SWk2oEgp9cV0YlHOkpQp45?=
 =?iso-8859-1?Q?c11Xiby45sVHAGeim4ZUry8rxTlrVffglYpXvNShjMQgyQN9Kj9pHuvugX?=
 =?iso-8859-1?Q?REmgc0NSyCoAwHsATFjFamlEhzyVfFf3QSBG2m5IZEccK+Js56sEhYNKw6?=
 =?iso-8859-1?Q?EDRbHUtGkZt/L4KEzPN14kavlw1PxbCwljCgIYaShYO1s38w/PUdEJIm78?=
 =?iso-8859-1?Q?tpl62hyRuVrc/EgI0sKULtKWiCb5xlBZkyFz6zCQStUXhzxniumyH+Pe2I?=
 =?iso-8859-1?Q?lc2maXuXEQAH03IJPvxKyG3ElRSKXYJT8lEq5RAzkQFf2LKo7aMfoycsq5?=
 =?iso-8859-1?Q?k7XOCWC9u8lqcGneTXdIl4FzDa/n4fa44Fr5iboiz9TddxjkX1L0aGZm8G?=
 =?iso-8859-1?Q?o2UBuIroCBjTWV80j9KXMzI3g0dqYMDrGRvtTZdnvRQViCKR8RlZRjWajg?=
 =?iso-8859-1?Q?Sy6+AAS11sLHGgjuSdIqQJTHKv83reBWyUZYp9Cqb+H6XVI7pHKHlIWj4s?=
 =?iso-8859-1?Q?u9LGzfJfMyL7bu5pKxXEtwHNnbxPiYwAGY7iY9ZAEUe8cAkiYRDXwnODg4?=
 =?iso-8859-1?Q?0O2sxHhVOkei0QhUEGwI+n+DV80ZTElbWCIVMA1Lp+Ap0U5iDCXyVOqskj?=
 =?iso-8859-1?Q?+oYrneIbGTGxg7YbrrBG4S8UphKuHc+jqzwVzj/23dL7OKYz4Oi/ALxvoq?=
 =?iso-8859-1?Q?PmedzeR5EkRHSyS30hrTA+2nov4/d0qTSsaSwzS0WFC6R80hLeC6rygXGt?=
 =?iso-8859-1?Q?qUq5lLQCjOeKc7Byp72yK54L6XKZDLXeeIjKPD8RHM7c0pp/vKriZIPew1?=
 =?iso-8859-1?Q?x1LmsGPhujlUFKjDG3YPzBWG7hmdTxetKiPAoOVPf4KWIj2yAUee6Tvno8?=
 =?iso-8859-1?Q?JBRsz5utz9+dR6RZwPbdyOF3RKbxX2aYXZmJCSeTi/9kvjjv6rrjruPdNU?=
 =?iso-8859-1?Q?MgbvKR3DfAAECu7rzq/cSCuD6GRdeL7hk6d9v90ovZCNiXCmoLWrmGPQsq?=
 =?iso-8859-1?Q?UcwoizQUPvukzKv8m//Y6RPsObn+IoZhQxxrnxik8BLca1+91FigUIHf9L?=
 =?iso-8859-1?Q?ftc8pdRlT7K69TxW+5So7tcP6Fu6uGzso+cD2k/CiLWJrlI2Pl10d0VOqm?=
 =?iso-8859-1?Q?HFai0slZj9A8QduZZAaHCfmdN+y/78sKhxdNyCq3C5257CdEcvegzyYrox?=
 =?iso-8859-1?Q?jiDuOmBrFloZM31kJl8NUfHac9CCoA3W4mnTorRs4gPOeBjZbMhx44Xqmx?=
 =?iso-8859-1?Q?lyCh9EleRVXI2pWcYPqVMk0rxq029U6E1+8LRsbU5LYbrwi/yI1tllhIuA?=
 =?iso-8859-1?Q?hnS18bydQt4WHIi4ZFrtyDQL6PBWp3Q0cSef9X8d62+wFsQrbXgaq4mDsD?=
 =?iso-8859-1?Q?/LoebyPkanDfDsIH?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: d6fd6eb1-c151-4e61-cf00-08df5fd71580
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:55:49.2814
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0401

Hello,=0A=
=0A=
I'm researching a new Linux package format with mandatory application sandb=
oxing. One requirement is the ability for a supervisor to withdraw access t=
o a resource previously granted to an application through a file descriptor=
.=0A=
=0A=
Existing mechanisms appear insufficient for this purpose:=0A=
=0A=
- Landlock does not retroactively restrict previously opened files.=0A=
- F_SEAL_WRITE fails if writable shared mappings exist.=0A=
- F_SEAL_FUTURE_WRITE permits existing writable mappings to continue modify=
ing the file.=0A=
- close_range operates on the caller's descriptor table.=0A=
- Terminating a process does not revoke descriptors duplicated into other p=
rocesses.=0A=
=0A=
I understand that previous revoke/frevoke proposals encountered difficultie=
s involving concurrent I/O, polling and memory mappings.=0A=
=0A=
Rather than general pathname-based revocation, I would be interested in a n=
arrower, opt-in mechanism with these properties:=0A=
=0A=
1. A supervisor can designate an open file description as revocable before =
granting it to another process.=0A=
2. Revocation affects all duplicates of that description, including those t=
ransferred through SCM_RIGHTS or inherited through fork, without transferri=
ng revocation authority to the recipient.=0A=
3. Revocation has defined completion semantics, ensuring that outstanding s=
ynchronous and asynchronous operations can no longer modify the protected r=
esource once revocation is complete.=0A=
4. Unsupported file types can be excluded where safe revocation semantics c=
annot be provided.=0A=
=0A=
The intention is to prevent future access, not to recover information alrea=
dy disclosed to an application.=0A=
=0A=
Would this narrower approach be worth considering for application sandboxin=
g and permission withdrawal?=0A=
=0A=
I use AI assistance during my research, coding and preparation of technical=
 reports. The requirements are based on kernel source, documentation and pr=
evious mailing-list discussions. Native Linux runtime validation of my sand=
boxing design is still pending.=0A=
=0A=
=0A=
Thank you,=0A=
=0A=
Heath Sims=
