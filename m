Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007518;
	b=EzsvVkHNmRCatQKNgbbsToRWw+ByV/ZkUIOqjHXIpUauBXpwY370Hfs2rDYKxvpoQF+l
	 wMpLVTfkXKPflLRFUW1YnliEfKRx7J6PIgp6HqYogx5BsXtl90oUkOBg9RxT5WhNf0mCZ
	 g8vypqIHtrFXimYKAjmsA7ptxOqSEvYQd2pyWEme5Sbwz1+FrCDUyyeL/1B9PG1ukNBMf
	 F/rzzle+1RTua7lBOYftE3EkZIoTdbtBYRr6Oa9SfYGnZ956+Ov86oXwiLrtIEeDwaCPW
	 5YQi53L0cp3x1AcE1j7eT0hOUq0vvI6+KTHikgO5sqXEGfZxNKWEPUALwhteOHO7xVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007518;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wUbTYK66Jk08xK3gAC0UR/JsFLx4p8Tns7fS1NqV8nM=;
	b=uzILGUXMmyrr2m2JmiRytvjyxFBx97ffOQRI1BGYhoAOBqTSnJwhHbGfIkUPefteZrsw
	 WNrQx1pQdIOY/e3jiKMY0PkN8cScOnr61wPrHobk430dmWZC66bkQqKh+JUM4PPmrFsdM
	 xQe5GnE2GITxgW5XF4f5rvsgD6FLaknQwmHJZlX4l7FgJjIKUSC3QKWWuWFlpmM6+6ruy
	 9g9iqHN+IfJgIzUW02bhkoxCw8SIhKNcvZSRLG6L/xb1uOaclS+GRRrUYVVVkJysCM9kH
	 +oU7dDrnIdc73nhjl4OLCeYN3ZC8fq4mQL+FWKbir5KkxBM4v7qOoMadIOngasi/0hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivo.com;
	spf=pass smtp.mailfrom=vivo.com;
	dkim=pass header.d=vivo.com header.i=@vivo.com header.a=rsa-sha256 header.s=selector2 header.b=ozoeIbfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.18
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012018.outbound.protection.outlook.com [52.101.126.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BEB606A33C;
	Wed, 23 Dec 2026 06:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BEB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vivo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivo.com header.i=@vivo.com header.a=rsa-sha256 header.s=selector2 header.b=ozoeIbfm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BbgAFlQyCUFbV9N6pdKhLm6Xs7qPRh4JVfYfKrPzN61FYHK7ymUoQ/Ky1h4Kca5pVIK+4vqUbrIEVV7wEvqTaa5yJoSSENmns4DjHeBb0XhDBD7R2d1J5cBdOD0Vz5uPJrRV1GzXnbfjnCOwYSc/oiFrcI3nvUZhdpppJIYqlQ6AfhUz3NhofeBZBGBjGXNAZbMbVEdZa+GGrRwHIHJmEQ7BXBX7I3En+3nBbJeiiyYeUXDSQVX4a2E48vf5RKBUldizOsI/cFs2KIje+sxKwt8Jdp3qyQuuwrK1E2i5rgRCDF+lsubu7BM3eobtAUroTHFxo1/2omw4iAM8T8sDxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wUbTYK66Jk08xK3gAC0UR/JsFLx4p8Tns7fS1NqV8nM=;
 b=dvh8dueB5enFpZ69hy6NIqMSNo05xy0BJR+dvDS+TbdtRUP26t1KYfpXOSMwhTrzGeuc9JydmiCTh8P4u7JcPVDPtYpeNV4WAqPX5j8KximYabCn2/I7xSfxAC6OXkL6x+wHP2I8aupCYLYCs72/Ze/pDsTJ4EOLrIcUET8+3rEpFZ70BzaNbYp3wSOgH2zP3UTYjs4O2uSHt8ugBi6d10+R4btMFtAGLDr87W/IpHot49Z0ThcyCJ+2GqAmP1sXGfwN6NgSYiyK4JOM0FZA+wcsapQHxyTBl/+DNSbNClWvHa+gulNjHIF4MG4/6n13Ojp/Aaew9P3G9A4MgZNF/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vivo.com; dmarc=pass action=none header.from=vivo.com;
 dkim=pass header.d=vivo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivo.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wUbTYK66Jk08xK3gAC0UR/JsFLx4p8Tns7fS1NqV8nM=;
 b=ozoeIbfm+qYof0JcIeV3EEDI1too0YuY1/i5dRbEju/KiTI6OABY0ofkOtah8CTQ1fsRQOq2HsDyPTXMZktcT4usVf7dZlfqFznYiy0Wm48EXRQi0lSj7omwtR25H9fz7MSCieLhaW6ErPX7G2pY6uUjimp/D1J/m44GugaF2DA8oFM/1O44wter/Fa6Q6DhgWZBVjkA/HDZkcBie2/L8JLYFXzoOk0RKdGD6jokmiu2hZak8e2Kwc21fmqiwjyTtMSOOU6s0BDBlP4gJ1aEQw9484TTxJyHlgmz5lYdpsH8tU3yLYXJ1m4sljDq9/yFWiIO7KrH3W2DH0nik6bu2w==
Received: from OSQPR06MB7181.apcprd06.prod.outlook.com (2603:1096:604:291::7)
 by SEZPR06MB6870.apcprd06.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 06:31:48 +0000
Received: from OSQPR06MB7181.apcprd06.prod.outlook.com
 ([fe80::9e09:6027:8ac:7be6]) by OSQPR06MB7181.apcprd06.prod.outlook.com
 ([fe80::9e09:6027:8ac:7be6%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:31:48 +0000
From: =?gb2312?B?0qbGvQ==?= <yaoping@vivo.com>
To: "mic@digikod.net" <mic@digikod.net>
CC: "gnoack@google.com" <gnoack@google.com>, "paul@paul-moore.com"
	<paul@paul-moore.com>, "jmorris@namei.org" <jmorris@namei.org>,
	"serge@hallyn.com" <serge@hallyn.com>,
	"linux-security-module@vger.kernel.org"
	<linux-security-module@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-fsdevel@vger.kernel.org"
	<linux-fsdevel@vger.kernel.org>, =?gb2312?B?0qbGvQ==?= <yaoping@vivo.com>
Subject: [PATCH] landlock: Check access rights against the user-visible path
Thread-Topic: [PATCH] landlock: Check access rights against the user-visible
 path
Thread-Index: AQHdkqdJ5r+JpcMZrEy3nAg8yo3ALA==
Date: Wed, 23 Dec 2026 06:31:48 +0000
Message-ID:
 <OSQPR06MB7181A080A65BBAE406207C8AD427A@OSQPR06MB7181.apcprd06.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vivo.com;
x-ms-traffictypediagnostic: OSQPR06MB7181:EE_|SEZPR06MB6870:EE_
x-ms-publictraffictype: Email
client-request-id: b9136fd8-01ec-44a1-98e0-a9a47efdb09c
request-id: 919c854e-5e36-473d-c9ab-08df60be6c14
x-ms-office365-filtering-correlation-id: 919c854e-5e36-473d-c9ab-08df60be6c14
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|42112799006|366016|376014|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|38070700021|11063799006|56012099006|10067099003|18002099003;
x-microsoft-antispam-message-info:
 RSdSzui/IzkslgnSfjJj/aAk9J/B/rrk5U1ePby3Ho7w0KFQK0LcNAgAfnA2m+WeB8oM0SWa+xNZ8rl7Q3RfUpLSnLJ+3hCEixwpi/mXE1blySAYCMRxe7h6GWaTXD7WkZA/rxzte/a+76ohWmKXyZS0Fk3j1N6qZa2YHjgcursVvaXnUI800GEyfV2KgMz0uuYDk31cOjh3Bh3iZzHV34P3oJGpZN8uqtTop5h9Pt3o5labOX45NSMCZC4sXvai5JEFXWnIBxGiqMjKaNmo3ohMoDhp0jU80CSNwB185RQ9XKLgkEqJu9rD08HrfQfKwNfhIEj+OLjiu1CxsaVVEmY+ch5irQx1EqREhgAGlUvmE/k0F5maCVaYcDchGfIN7s5BrIiPC6l9pWsK+2utTga0uWVb+r/k9RMmVPr8kqdwlwdLLOBuqKOwRtWUJkxMpD9UGCzMVvmm9wORxYK4e//ac7CRYKBXJJWTEbMeileSBXBt/M0FAgMFIL1vdfp2Gt4x/NaxgveKvmPrysD9axMEGvcguzezh9v7wt6iMrSKycb+EHtjUmLUXjzMxt93cqbX1MBX5+YhkckIW5f3OGab1uM9pO0dPW8z7kLFeedQgyzcJxSPt5PegT/o+/oK+W5r0dDQCDODwYOqFryydvwWB9LRexNaUj35MiCuq1EAOKCYskRdNJebCuIdf/POEHr8gna8rtM4mbDibu99WmBp05sQWvfJ0aT8K/h0u0I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(42112799006)(366016)(376014)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(38070700021)(11063799006)(56012099006)(10067099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?MWZ6TFpMeG5MSThwVGs3SU5XR3orV3MveUFraHJVZWlwenliWEhGZUFaR3B6?=
 =?gb2312?B?UTlCWnRZb05OeUExTjZqUjhHajNQbE9JeGpab28wYzlZemVvSmZsS0c0cFpo?=
 =?gb2312?B?dUM4Nmp3V21DODRiQnhGVFRmL3ZJK2diNjNKT21oalZjbXZNcnpkbUtBK0Uy?=
 =?gb2312?B?OE9ZVERONHFQKzdIaEFQUTgwU1RLOE9YaXQwT2k2TlcrRHBpQ0h2ZUlxQ2Nv?=
 =?gb2312?B?bFErT1JEOTArelB1UU12ZWlsLy9POWZTL2htUldqbUJFK0M4NkZMNHJJYkoz?=
 =?gb2312?B?TjN4c0p6dkFseXdXTzgwdmNWd2JrVDhEL29BUFNReE9XSFdGcnFKYnIwU1Yz?=
 =?gb2312?B?MEF6dGpnOW0zMURHOG9tMG9IdXlya0hlWHVBSmlZaFRqcVdmcXUrcEVvbFEz?=
 =?gb2312?B?Nk96MkRRdmswT0xQOW5ZaTZwdWRhZ25nSU45S3AxS0g3bU1RejhmWlZMUVY2?=
 =?gb2312?B?cmQxRzVoVzFlMmMrMnFOSHdNYjd5MVFIM3VLNnFJbTZ1akZkdnlGSnZSQWpZ?=
 =?gb2312?B?T05xY0RsMEhxWmRqc0JPb05naTd4TFUrUkNUdEJnenU5RUkwSVZIVnJvT2ZV?=
 =?gb2312?B?WkFsRmxVbEozNmZ2UnZ5RzJZOUhLV0VhZ1EwbGkwRHBQTG1sQ3VZbk5KbldT?=
 =?gb2312?B?WHNTMUdTZXZOSEhlSVk2RHNVaUtJYUlWK1FvMlUzaGxZeG4wR3FDemY2RS8v?=
 =?gb2312?B?YlBVOTdWZnBuNzRyUHZjQ1VGcTNIbk12cWNZd3JET1JXV1Vuc3A5a0hMaXkv?=
 =?gb2312?B?TGY2b3ZSZkR2L2lmMFhiQk4vem5CYm1qbktSVGpuNU11Vmk4U3lBMXd1K3U1?=
 =?gb2312?B?UzBwM3NrelVRSEoyZmgzKzVOK3BzT3JhTk5rWXl2U3NpQWdsdmxVZTFGWGFY?=
 =?gb2312?B?VEZMRFdDdlZkMXZJbGhCeFkvVzdEVmU1MFJHVUNKekNkNzhjZ2J3Nmowa1A1?=
 =?gb2312?B?TzlpTVBSVi9HUXFSUmx2aXJMZ0Y4Y2ZyVDNFZUl2Wm1YZzZxeTdHQWRvdjhN?=
 =?gb2312?B?YnI4TzZWMEpRMHgrR1BWQ3lHUUI0cHJWZ0ZYOVRYY0VrYStxOU1JNFFqcEJj?=
 =?gb2312?B?WnNLVE1XUGhZY3p3V3RCTyt6OHh0TEgvMmZuQ0xNck9MZ1lyTVAzazFuMTVM?=
 =?gb2312?B?UUJ4VlpUL1hxaVZJYXJVWmVoNmxOQ1dMK0FoMWh2cXVLeFU5RGMzdUhxaWFk?=
 =?gb2312?B?YVc0VmdKVHhKVjkyU0VhcGVsWGY4UXVQZWFSMUsrbFUxMVhlT2YxaTQvQ2dE?=
 =?gb2312?B?MXVuWlV5b0J3NkY4UEQ5d3lnOXVIMlIxQThGVTRWN1cvdExvQmlvZEs3VnMr?=
 =?gb2312?B?L0w0cjBTMXRMaUZ4b1NNWHBwTTlzOWRidG9RQ1g4YmxXSUpBTVRBVW9Ea2l0?=
 =?gb2312?B?L0RQRVlXdmd1NVY3bC9rTTlyMGNiOEtDY0p6aDZ6dkgwSS96RmVsYk9ycHpw?=
 =?gb2312?B?Q3dCZGNhQzFXK1pHSVYzZzM4UmJGbGJ5YnA5Y25sUzI1c1BVTGFDdENoQm11?=
 =?gb2312?B?bU0rRTEwc0dNbzdrYlZCeEhnM3NhdUtlZDFBUGJPUXFlb3BnK2J5bFZkVXZH?=
 =?gb2312?B?L2gzc0owNnd6WGs1VUYvaEdlZmxCbVFSVVRqWTQzb2xYOFJvQStsR0Z5SG81?=
 =?gb2312?B?V2tUYlgyRVpkWnFLZ3VaOEErMHlNWjhiU0gyVVZmZzVtMStpcWtObXNlYlpZ?=
 =?gb2312?B?Z2dCMVh1TmQxV25JTDVTYnZ2T095V3N0RlBabElKeVRNbG9tcEw1dUNVYmhu?=
 =?gb2312?B?eWFORTNhWnhMdUl5Q2pDRFBDa29qM1VOZmxoK3QyUGl5QUNDd3llTzBVRmt3?=
 =?gb2312?B?dlQ5a285a1pSY1krUE04anQ2N1lVVGhrejFWeGhhZzNBVFpiQVJSUzh1WVY0?=
 =?gb2312?B?NUgwRHVsL0JQN3hZRUJmTlgxMStOMnRsTFRDK2N6bVFOeUxoblB3eVZpYzVG?=
 =?gb2312?B?R1lPeVhPTjd4S21jcFZaWTllNW1hdGVrUTQ0ZUMwbzh4ZC9GSUF6Mm0xRDlT?=
 =?gb2312?B?RU1CVkhVWDVJMkJYMnVHZjhpQXNKVG1IQmF1cUM0Z1RPbTI1aGFYdWwvUml5?=
 =?gb2312?B?QmRveFlLa2xRWWZrcW1QdWRDaWsyKzhMUm55UXYrTTdYUzlCZE1aVms2MkVz?=
 =?gb2312?B?elVhUVhTOHJxSUZBb1BmYURwak83NXlxSEdUTmN2clRzYlMxbWUvSGlLd0kx?=
 =?gb2312?B?ci9EdWxzcmRDa3hBWkh5TVo4Qms3SFBLb0JseVBNZ0p3WEdWeTNKOUlka0Y5?=
 =?gb2312?B?QUQrR2Y1MG5IMGVVd2Z3ajBwVHZHSnpJbzNIc2szbUpYY2M5a1duUjRMM2F5?=
 =?gb2312?B?TG9ISm45L3NydkprR203NElGQjRIdVYvNnNuQ0V0T0hVSnQ3MUNjdz09?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vivo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSQPR06MB7181.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 919c854e-5e36-473d-c9ab-08df60be6c14
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:31:48.2370
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 923e42dc-48d5-4cbe-b582-1a797a6412ed
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ITPHUGHSNK1CAlr6emSsFpvweOVTELd3olx/NbG+87mpMhwwisvB+kK751JNUQ14pXl/0/AdCppswPMrCpSaCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6870

aG9va19maWxlX29wZW4oKSBjaGVja3MgYWNjZXNzIHJpZ2h0cyBhZ2FpbnN0IGZpbGUtPmZfcGF0
aC4gIEhvd2V2ZXIsDQpmb3IgYSBmaWxlIG9wZW5lZCB0aHJvdWdoIHRoZSBrZXJuZWwncyBiYWNr
aW5nLWZpbGUgaW5mcmFzdHJ1Y3R1cmUNCihGTU9ERV9CQUNLSU5HKSwgZmlsZS0+Zl9wYXRoIHBv
aW50cyB0byBhIHBhdGggb24gdGhlIGJhY2tpbmcNCmZpbGVzeXN0ZW0sIG5vdCB0byB0aGUgcGF0
aCB0aGUgY2FsbGVyIG9wZW5lZC4NCg0KVGhlIHVzZXItdmlzaWJsZSBwYXRoIGlzIHRoZSBjb3Jy
ZWN0IHBhdGggdG8gY2hlY2ssIGZvciB0d28gcmVhc29uczoNCg0KICAtIEEgY2FsbGVyIGNhbiBv
bmx5IG9wZW4sIGFuZCBjcmVhdGUgTGFuZGxvY2sgcnVsZXMgb24sIHBhdGhzIGl0IGNhbg0KICAg
IHJlYWNoLiAgSXQgY2Fubm90IG9wZW4gdGhlIGJhY2tpbmcgZmlsZSBkaXJlY3RseSwgc28gaXQg
Y2Fubm90DQogICAgYmluZCBydWxlcyB0byB0aGUgYmFja2luZyBwYXRoIGVpdGhlci4gIFRoZSB1
c2VyLXZpc2libGUgcGF0aCBpcw0KICAgIHRoZSBvbmx5IHBhdGggdGhhdCBjYW4gY2FycnkgcnVs
ZXMsIGFuZCBpdCBpcyB0aGUgcGF0aCB0aGUgY2FsbGVyDQogICAgc2VlcyBhdCBvcGVuKDIpIHRp
bWUuDQoNCiAgLSBMYW5kbG9jayByZXN0cmljdHMgd2hhdCBhIHByb2Nlc3MgY2FuIGRvIHdpdGgg
dGhlIGZpbGUgaXQgYXNrZWQNCiAgICB0byBvcGVuLiAgQWNjZXNzIHJpZ2h0cyBzaG91bGQgdGhl
cmVmb3JlIGJlIGVuZm9yY2VkIGFnYWluc3QgdGhlDQogICAgcGF0aCBhcyB0aGUgY2FsbGVyIHJl
cXVlc3RlZCBpdCwgbm90IGFnYWluc3Qgd2hhdGV2ZXIgcGF0aCB0aGUNCiAgICBrZXJuZWwgcmVz
b2x2ZWQgaXQgdG8gb24gYW5vdGhlciBmaWxlc3lzdGVtLg0KDQpDaGVja2luZyB0aGUgYmFja2lu
ZyBwYXRoIGNhbm5vdCBlbmZvcmNlIGFueSByZXN0cmljdGlvbiB0aGUgY2FsbGVyDQppbnRlbmRl
ZDsgaXQgY2FuIG9ubHkgY2F1c2UgZmFsc2UgZGVuaWFscyBmb3IgY2FsbGVycyB3aG9zZSBydWxl
cw0KbWF0Y2ggdGhlIHVzZXItdmlzaWJsZSBwYXRoLg0KDQpVc2UgZmlsZV91c2VyX3BhdGgoZmls
ZSkgaW5zdGVhZCBvZiAmZmlsZS0+Zl9wYXRoIHNvIHRoZSBjaGVjayBpcw0KcGVyZm9ybWVkIGFn
YWluc3QgdGhlIHVzZXItdmlzaWJsZSBwYXRoLiAgRm9yIGZpbGVzIHRoYXQgYXJlIG5vdA0KYmFj
a2luZyBmaWxlcywgZmlsZV91c2VyX3BhdGgoKSByZXR1cm5zICZmaWxlLT5mX3BhdGgsIHNvIGJl
aGF2aW91cg0KaXMgdW5jaGFuZ2VkLg0KDQpDYzogR6i5bnRoZXIgTm9hY2sgPGdub2Fja0Bnb29n
bGUuY29tPg0KQ2M6IFBhdWwgTW9vcmUgPHBhdWxAcGF1bC1tb29yZS5jb20+DQpDYzogSmFtZXMg
TW9ycmlzIDxqbW9ycmlzQG5hbWVpLm9yZz4NCkNjOiAiU2VyZ2UgRS4gSGFsbHluIiA8c2VyZ2VA
aGFsbHluLmNvbT4NCkNjOiBsaW51eC1zZWN1cml0eS1tb2R1bGVAdmdlci5rZXJuZWwub3JnDQpD
YzogbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZw0KQ2M6IGxpbnV4LWZzZGV2ZWxAdmdlci5r
ZXJuZWwub3JnDQpTaWduZWQtb2ZmLWJ5OiB5YW9waW5nIDx5YW9waW5nQHZpdm8uY29tPg0KLS0t
DQogc2VjdXJpdHkvbGFuZGxvY2svZnMuYyB8IDIgKy0NCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL3NlY3VyaXR5L2xhbmRsb2Nr
L2ZzLmMgYi9zZWN1cml0eS9sYW5kbG9jay9mcy5jDQppbmRleCAyYWI2N2JjLi5iMjEwY2Y4IDEw
MDY0NA0KLS0tIGEvc2VjdXJpdHkvbGFuZGxvY2svZnMuYw0KKysrIGIvc2VjdXJpdHkvbGFuZGxv
Y2svZnMuYw0KQEAgLTE4ODMsNyArMTg4Myw3IEBAIHN0YXRpYyBpbnQgaG9va19maWxlX29wZW4o
c3RydWN0IGZpbGUgKmNvbnN0IGZpbGUpDQogICAgICAgIGZ1bGxfYWNjZXNzX3JlcXVlc3QgPSBv
cGVuX2FjY2Vzc19yZXF1ZXN0IHwgb3B0aW9uYWxfYWNjZXNzOw0KDQogICAgICAgIGlmIChpc19h
Y2Nlc3NfdG9fcGF0aHNfYWxsb3dlZCgNCi0gICAgICAgICAgICAgICAgICAgc3ViamVjdC0+ZG9t
YWluLCAmZmlsZS0+Zl9wYXRoLA0KKyAgICAgICAgICAgICAgICAgICBzdWJqZWN0LT5kb21haW4s
IGZpbGVfdXNlcl9wYXRoKGZpbGUpLA0KICAgICAgICAgICAgICAgICAgICBsYW5kbG9ja19pbml0
X2xheWVyX21hc2tzKHN1YmplY3QtPmRvbWFpbiwNCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBmdWxsX2FjY2Vzc19yZXF1ZXN0LCAmbGF5ZXJfbWFza3MsDQog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgTEFORExPQ0tfS0VZ
X0lOT0RFKSwNCg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCrG+08q8/rywxuS4
vbz+xNrI3b/JxNy6rNPQu/rD3LrNL7vy0v7LvdDFz6KjrL32uanWuLaouPbIy7vyu/q5ucq508Oh
o8j0xPq3x7eivP7Iy9a4tqjK1bz+yMu78sbktPrA7cjLo6zH687wyrnTw6GitKuypaGiuLTWxrvy
tOa0orTL08q8/tauyM66zsTayN278sbkuL28/qGjyOfE+s7zytWxvtPKvP6jrMfrvLTS1LvYuLS7
8rXnu7C3vcq9zajWqreivP7Iy6OssqK9q9StyrzTyrz+oaK4vbz+vLDG5Mv509C4tLG+yb6z/aGj
0LvQu6GjDQpUaGUgY29udGVudHMgb2YgdGhpcyBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMg
bWF5IGNvbnRhaW4gY29uZmlkZW50aWFsIGFuZC9vciBwcml2aWxlZ2VkIGluZm9ybWF0aW9uIGFu
ZCBhcmUgaW50ZW5kZWQgZXhjbHVzaXZlbHkgZm9yIHRoZSBhZGRyZXNzZWUocykuIElmIHlvdSBh
cmUgbm90IHRoZSBpbnRlbmRlZCByZWNpcGllbnQgb2YgdGhpcyBtZXNzYWdlIG9yIHRoZWlyIGFn
ZW50LCBwbGVhc2Ugbm90ZSB0aGF0IGFueSB1c2UsIGRpc3NlbWluYXRpb24sIGNvcHlpbmcsIG9y
IHN0b3JhZ2Ugb2YgdGhpcyBtZXNzYWdlIG9yIGl0cyBhdHRhY2htZW50cyBpcyBub3QgYWxsb3dl
ZC4gSWYgeW91IHJlY2VpdmUgdGhpcyBtZXNzYWdlIGluIGVycm9yLCBwbGVhc2Ugbm90aWZ5IHRo
ZSBzZW5kZXIgYnkgcmVwbHkgdGhlIG1lc3NhZ2Ugb3IgcGhvbmUgYW5kIGRlbGV0ZSB0aGlzIG1l
c3NhZ2UsIGFueSBhdHRhY2htZW50cyBhbmQgYW55IGNvcGllcyBpbW1lZGlhdGVseS4NClRoYW5r
IHlvdQ0K
