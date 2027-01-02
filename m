Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798904679;
	b=MD5c3uDxVLG5G5GDCAq0QJl0hHDfVXVD9SnOCowTBMf+pK67oyG0SbGM3K1n6LI6MMjd
	 AdmciiGzPx5JYGri0VPxxIt7gjBgON3fhGpFvALCQzYGRdMGYEEnGpRgGiCy4cXpJzuQx
	 GFuCMVLwul3uGzULSPx9kI4fjAgIbS/j/aGpUslDY35y02kjH5xaXbF5gAlLa5idtERxn
	 12irPn+QSDWMyLYoKD+yXxHKj6XC45utklSOYy3ixrH4/0z2kdAhx32opMK/CFHeHTiuu
	 k1WWW4AHmTS0L99t1e5A8wDOZ/peIPqZIzUkgl31bzAwbEsDx8iNfuW4KiKnLO1PrEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904679;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GBSkWSXEC6hM5+MSvoIIAKmX1bJNmBmA8cl5CojjsaQ=;
	b=MyPYa7X1jyIcnaCQlgsll+BXmk0YtidpxgxwETPt07eTFvIBgqY/C6azg5Hdz71zIW4n
	 4qv56Tma60PERQxTM2Ou0ocr1MdbV3okL7+jDlK0iH0bg51Gd1uPaIYQjvFbOFDK/nP3N
	 u7RD8hdvrk5VouPvx+OXM19X/oXk4V1aSdKweZW/rhUX5zhrtqlvyGlKjwG6l6NF4cC7J
	 sSC8ehDkgEaUBku3OQek5lfCeGWUYrPdArnmhs98oM2p7fFY3hGjc4ZIiXf9VaiBJU2DL
	 W3E1+JYO5cRN+GK+FFkN10s3E3+VNojyvA6WBmAxmjGfUoK3OugA39u3B3vfJQlLZ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cantab.ac.uk;
	spf=pass smtp.mailfrom=cantab.ac.uk;
	dkim=pass header.d=cantab.ac.uk header.i=@cantab.ac.uk header.a=rsa-sha256 header.s=selector1 header.b=Geclh2Cv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.141
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022141.outbound.protection.outlook.com [52.101.96.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431AC606A31F;
	Sat,  2 Jan 2027 15:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cantab.ac.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cantab.ac.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cantab.ac.uk header.i=@cantab.ac.uk header.a=rsa-sha256 header.s=selector1 header.b=Geclh2Cv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sE+lTL0vaXFwI615UiIYpo0otTQaVmUla01s6Lti7urp1fT5C/HpJJ2knENxXhT4FshXm5ZTxiWpBTa3O7mdZNcAtnEZGWxcWpaekTmb/Lykrs71tp/3SZUbgIcwt9dRhvqyEC6E1iFfn8JXzrux1dPPn+CVqOeczixp4Pihx9L6BmNk5//Im7ywy3nAnRdnH2zuw/qKJpNNu536lCkVuDF7qBGnZ4H95+7YJUnkGtA4Hk+qd6PIa7Epa0zPsk8qn+A1Eix495tPJgyu8rChEO6q5DFp0vHghZpe5RQT3IaLqvYx0x/rf9RD7/nRBWWsPW2/szPf/rjZIn3g9sLJWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GBSkWSXEC6hM5+MSvoIIAKmX1bJNmBmA8cl5CojjsaQ=;
 b=pAJmgIBIAmk989j/x14AtqTfD9eQcvq5WI9JM4cYCSDr9sEE8D8XP57YpUrRlqAGQsHllIdmqAeTswb/K3JGpAU7R67pcvVTF2DrctwJ0emHmBaji+L5srBXO2IldxryRYw65vpCfoEhrB7pqWtvkzCwZBTyUvbidmENO1a0nh1thWodaMH00wBSEv9qE2EQNF4m3lZWMvL+NzcOngjwOfHa3cmmJgB0niNISb6GOMf56HhyogaXXXIvmUb1UYEWeTwCzdphm3970CUKzK7wM/suwmXa1tG1+joIuKgHC0gVhJGhWX1C93iQe67Huuaq3kyamw/CzUKpjQwzSCCdCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cantab.ac.uk; dmarc=pass action=none header.from=cantab.ac.uk;
 dkim=pass header.d=cantab.ac.uk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cantab.ac.uk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GBSkWSXEC6hM5+MSvoIIAKmX1bJNmBmA8cl5CojjsaQ=;
 b=Geclh2CvjMDwuGGuH8/OKBQlb6bWsjhlvtEyn6cZMojRZvTjhG0HL4/abmo+RD8x6+qNqGRbLqFYNxsvwSSehGe7UXuLArppwJsVuxRhn0WaihRXYHtrkIZXcw4750jPKldpkcvBnqN6r3mril0NRDu2xT3lI1nA2nHWyRgJX4GNgOgOkxZYgc6/zqpNODfCbT1RsxJ8RuxSOP2iFcA3Q9X1rj+svOoh/7D/h8XwTVyl7msZt8qAQa8wZLmaIno+Lz9/EJ4BLvR0wOEENC2dLc7x72837hyfqeddzhl3oWl0MZkxCVBKd9DD7YamrA8biFcmtoSor6y5b5zUz+0PqQ==
Received: from LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:163::7)
 by CWLP265MB6847.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1fc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.3; Sat, 2 Jan 2027
 15:44:33 +0000
Received: from LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
 ([fe80::9056:601b:4b5b:edee]) by LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
 ([fe80::9056:601b:4b5b:edee%3]) with mapi id 15.21.0804.003; Sat, 2 Jan 2027
 15:44:32 +0000
From: Thomas Xuan Meng <txm20@cantab.ac.uk>
To: Eddie Susalla <ejsusalla@gmail.com>
CC: "cem@kernel.org" <cem@kernel.org>, "brauner@kernel.org"
	<brauner@kernel.org>, "linux-xfs@vger.kernel.org"
	<linux-xfs@vger.kernel.org>, "linux-fsdevel@vger.kernel.org"
	<linux-fsdevel@vger.kernel.org>
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
Thread-Topic: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
Thread-Index: AQHdmsy/4uoUhiM/UUWEdxCA2Z+ocbd6aqwA
Date: Sat, 2 Jan 2027 15:44:32 +0000
Message-ID: <B5979E3D-2A3A-4587-B46C-6DA760C10E53@cantab.ac.uk>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
 <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
 <CALavJQG0X2d7sbRYrdWOX3nB=YR5nadVBjiNPanfxB5adEsgPw@mail.gmail.com>
In-Reply-To:
 <CALavJQG0X2d7sbRYrdWOX3nB=YR5nadVBjiNPanfxB5adEsgPw@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cantab.ac.uk;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO2P265MB3102:EE_|CWLP265MB6847:EE_
x-ms-office365-filtering-correlation-id: 77082e39-79cb-4557-69ed-08df68e74bcd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|10070799003|786006|23010399003|366016|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|4143699003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info:
 l0nlwuKZFZV8oppt1/2pAOkrpZzfIzNIKVvALPMRPUccfXIB8/Nnye2epm10xMZvg7mlEQFt+ndNi9pVY0zZzHOf2Ma25nDF3w0sAF9qAvOygodana+UgRRZdl5O0ZM5Yvtt5MLK5+EYudOzLzN0iJTF5W8HkBP8vu1C7Jfp1ekIUGrsp6kyD0v9oHU7OcQ5AiADRyFhz0rGQNGM5K1nuqtpP/p4OaezMH7cynnE/2cP7GLqTtdQobwcp/tNNNGbdcGsp3tuuKRG5/ZVivSpeA7AlHlqfVpr4OnbIGrfZysiUMQzctZjwV8ghtUnADLmalWprmixTJmDAWiEWSqm5rWVq1cL0nIZ+z/+HlxYS1Mgcv2yD1xpG3VB4LVGFZ7Z/Nt7dv11t/fr53H5w/FDVCo4hapdv0kHaoJLsULl9ZCepKPmBFPqK31ToduuPNgYF0fWQQI+dt+ZOSbQJJT4reaaBklqEkqb0oI8ZJ4Pi3bwDLchplm/wsOyUiWXl/st1VdMBjsA4BKKb1OO0I8MnTLP5Kmzd91QroRb8lLv+gO2WS6BWLVyYdf5q1DxbcaPLPKbemASGVIFP+eTLs8pqbHcpbPz1KTPOgW45I68aTB6BV0MYmM9rSBJ7DWHkfmmgGl4Zpbvi0TalAmZkaCvKDIHBhxivEo700R/OtNip+0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(786006)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?fwYuhtXX7tlZsVT210GmS9DyNiAqFGh0RnZgayzXMb5E+Yzwy1DRMDWw5+Od?=
 =?us-ascii?Q?UzU2QIyUbFGg9GTHIeemjh12Y2fjb1xLnYkVg5rboYYrleSdH301nXrzrYCz?=
 =?us-ascii?Q?z3tRB89Y/4IpXMNrwkKwtU5kTFC8FWUFTcOdqunS3bckUiF7Bet7U2q9vY06?=
 =?us-ascii?Q?osAsApwmAozDNCte0iTu04gz6PINCmCSPzEyw59n5UNfMdrNhqqc1RtSlgtr?=
 =?us-ascii?Q?PPiH4iaSzWzyKl5MZPppGxAkzccynaeqZj8GHiXlfGgrbgtQTH7KS+RRllS+?=
 =?us-ascii?Q?ATYww+x68ZPhI05GPl0ETSrs2YbnaO9vJPA2v68KV+CzkOukl+odY5Nr5Rl7?=
 =?us-ascii?Q?SohO6grFO5G7c8N+4R0YT0xzcq3T5mYvLx4Pap0Z3VZwBAjilmNHwZnjFNx3?=
 =?us-ascii?Q?vgl0hQEQeGFki3AlgHZ/Fl5hlAt/secucdyCtJc3HTLhal0OXnwVeuRKqKYC?=
 =?us-ascii?Q?D18Mwx8Cd/jKUAmWAtpAZMCCTHP+YRjMYgAu1pfd8u0SfOzVoxb8J1IfdWqu?=
 =?us-ascii?Q?dkpQTrYu/vmY6dh7h7R36Y6dpCpOdESLXszQK2GmCRFZZ4cCdZk79aoyzu7o?=
 =?us-ascii?Q?N3YVmDa2sisuPYR334B3D7vPoZtjfQ0IkIukfpWhHy6hoomgZYsc//61ULLx?=
 =?us-ascii?Q?MwxgHAt9ZTuBvGEaNpcXfIPVJMskyxaIN4+RNYH086/11iqW4FWyKhBfyTdA?=
 =?us-ascii?Q?NzRLOp8yOM1Imm2GV1HS0mF1X8Xdb+DcRJMdGYAwoNYTYV4NJZfQfdocbowX?=
 =?us-ascii?Q?TOYwgEr68q/h8ET1tAnLkdaFf6kQvS8SXDHEE4xs6zYWNny/F7cyyLmtcA7q?=
 =?us-ascii?Q?sVyHCHRMjeNTGifRP/ci9dUdQWx6+pyKYdjGkreUZtaYLImi9wdTX21Z+eao?=
 =?us-ascii?Q?Qu7hi1DCKjU6ZR0mlpOzed63kfMeHIoSX9LoNvD6A++DOrWO9IPZvyNGikiq?=
 =?us-ascii?Q?Tp6W1yt/xYJ4aN8XPb9nHiFLpZJXlPLKj8elOGwcFyUsUcKR7zJQD7QSiKVE?=
 =?us-ascii?Q?gdZp05Bf9x+8gJY8KPtJZYc+SuKubkINTkTgRK5WV5DA1iI5Q73XbjdyBkRZ?=
 =?us-ascii?Q?RbbWDufy3jqFBNWJOD9oRhsdN+wG7mgsRC1VZxnXCQjavc7jjhnIJ4n9Ax7w?=
 =?us-ascii?Q?AjrnQlw/JQyXOre/3jGgmuA2gkyvhVA8KyZyHpo9ZfIHTrQx5bd3QgMGGC9S?=
 =?us-ascii?Q?6IBadL/jWvpp3ssw8O2fPdMCVCoyNakBaksD3wRPPzWh1BFxPrNbvRCZqtvW?=
 =?us-ascii?Q?00y1RwKF9nb5Jisdlgds/rP/Z+KFzZT/gTuao1+S2jDC0QO8+AJ9alXdSdf3?=
 =?us-ascii?Q?LY3/gmYFbxZ1bfx607LsfUoPCQb2mSn5D9mHVmvotQ2PnvoKrTOFIE5COAY5?=
 =?us-ascii?Q?MrIU9uwpszXaN61RpspKow03b+tVOB9BT1awbb0rADQv23IfW3eYVpLHqMN3?=
 =?us-ascii?Q?Ll6/JCee1+QoANyza2rw9rvGwNcpplSkG1TTl3nPVs4bIEcnPIZsYZJdG6gc?=
 =?us-ascii?Q?wmGyRfkIARuktHL4i+CEZc7uIy75sk9luZbB1kOulE17soFO80O8c0zYjIJd?=
 =?us-ascii?Q?17Rd7ZH6jyZxqK9Z9oFe9Wkz0OHCcFDSTYNc4E1x2uZnFmHxn9B+6DWalCtQ?=
 =?us-ascii?Q?0wYJbPoHdcaDS32jb7rkcdP3Yy5OX2QQOsFZL8h5ZPnhpR6SDoTXmw7U0xYu?=
 =?us-ascii?Q?G4wQW0cwXHmI1tpkOxtc7I5vgJblYwumG97/dzWx0tgn4Oj61fhQI8WETEN3?=
 =?us-ascii?Q?uaUkW52mHCdymK9BV2GAa8L4Ln8ohlDX1XUvXi9H9RZOCQCEPG7U8s4V2ri6?=
x-ms-exchange-antispam-messagedata-1: zyC3MtjgorxMHg==
Content-Type: text/plain; charset="us-ascii"
Content-ID: <453DAEAD706AEC44B33DEA5C5099B87B@GBRP265.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: cantab.ac.uk
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 77082e39-79cb-4557-69ed-08df68e74bcd
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 15:44:32.7976
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 49a50445-bdfa-4b79-ade3-547b4f3986e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rNY75Y2ohtzntxhDd7EhzLuRirzIlJMTJxhbI583dmQthFF85h/8XxUXCGR6wX56jQt/mU/f4gyUUnP3kYtxbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6847

Hi Eddie

Thanks for testing my series.=20

You found this problem independently, and the cover letter of the next vers=
ion will say so. I'm working on version 2. It fixes most of what Sashiko fo=
und, and CoW-based atomic writes work in a different way there. So it would=
 help a lot if you could run your tests on that version, too.=20
I'll cc you when I post it.=20


Best
Thomas

> On 2 Jan 2027, at 15:19, Eddie Susalla <ejsusalla@gmail.com> wrote:
>=20
> On Sat, Jan 2, 2027 at 2:12 AM Eddie Susalla <ejsusalla@gmail.com> wrote:
>> Sashiko found valid issues in this series. I'm working on a v2 that
>> attempts to address them, so please hold off on reviewing v1.
>=20
> Thomas Meng has posted an alternative series that addresses the same
> problem and additionally covers page-cache reads:
>=20
> https://lore.kernel.org/linux-xfs/20270102-xfs-cow-freed-blocks-v1-0-19cd=
3a306c5c@cantab.ac.uk/
>=20
> I'm withdrawing my series, so there won't be a v2 from me. My direct I/O
> reproducers pass with Thomas's v1, and I'd be happy to test the next
> version when it's available as well.
>=20
> Thanks,
> Eddie

