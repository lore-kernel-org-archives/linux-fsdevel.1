Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595631;
	b=mTNUYTH7h0PNMCURRwf/NFa3ECmVojly2gyTySPvKZxVaxOCk6pP9p2S5fKJEjHyXfDF
	 0SQbxK57U2HjYecp1zAxtX2BhHNTnQmA+QHuUwysGKHonKbUJZD442FwlkS75328W0vOz
	 0gplV+ybckG/tHfSpuh4e2yMIWSXVnFvN8Fl7PVqDa/hFlvSoOp+r8a8sorOMkIsuUz9P
	 Srt9lICAsdbJ7z9iH2fS6B6JJWgPoiQb7g46NSqd46Ll+r6jbB13D+r3R+2mtgCkQAu2M
	 gQfCH3f4/v16VwNUIxrn7Js01jRRa1DIFHF+U1/7vX97JEKtm0KUxwSi/IHUOLDH5sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595631;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xoLxTWRhw4PogPrrQL6CkM3HxnQIOtUSjR+cyLRsccI=;
	b=Wd+l4UO/U8toZ7NJR+zrdZWWDKC/9NCFzECgV6hiWkI09FaPRIcW5w+8BaInqDRmCDVN
	 1Ne1ElOJJrtPgLpxCLtvvNXqCwWZUh2blQ2A1dSTo8//3Mf8ux98TDFTmOslFYXfCLvF1
	 zdyhU1pWfOcyUbDL9q9Iu6xePhWYtCvIesdjAEJSEwPYDhFkn0fN/vhioGDwxR0ZWRRVN
	 eVw1YqQRsaCBUhRxzToMa1SVMqsWCEAI+1KB0kuL9fh93gO3Iu5bTWEPs6+nzA5vZGFSm
	 +AY7ev+OkkSDl7zB6vvykfN6poiL7PACrXSW+PPbb1g62ita9cPCAvvieSSkizejaMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=CoHWQrLd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.133
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020133.outbound.protection.outlook.com [52.101.84.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A4606A32D;
	Fri, 18 Dec 2026 12:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=CoHWQrLd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wqTiwPbNvXbNQGHm+VoX9I3SBL2H4WToLXxS/8K9OUpj0+D1PRGYUAmCB+ndKbcxeX51b6wQLcApMEBykLLXP04c0wDhsWuIAyYMlVRBpQhFpSe+LF/R4myefwzLiVueti7qhefua2j09+k/dMFUB4VlDyl5pP6xQIGstL0TyWMEWX7MGzS+z2nbI+KgteJSu/i6nIiYqt6toY5flxsg9kp9GTzPc4/VIrqcttjFQ37VKBdHnbdsl77H2/6ccZ/fTlbhZ0ppCXr+OX2SaMup/IMigm8vpTfXOtw4qaQPHwGT6mEDQIYDLwfRakVeqkSMh7CQ8rSKCYQpv2uZLNpCNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xoLxTWRhw4PogPrrQL6CkM3HxnQIOtUSjR+cyLRsccI=;
 b=XKK7cqrjybN6Ptgki4XrvWwSp0q0taSrltOBoK2IPgiA+4T8sOHv97bex8eCo223AARqUX1vLDNxJNXIVegrTJ5Zp/8gKCmFd9ezhMOj4Eb+smrDzYtDk5ZbUpHMgv17vli4tBvX34L858wQs5Vb3HfBv5B+/JOfRoKNPYnED/2cJ4DqXqgxOkEzzWaMqObWcE8nptYkShaM5A/6tpxLT+GWAtLrY547n2PxPCtHJBt7gVy2m5H5geJAvVB4ntCynTfVtfzWLvpr+iec0YhNGTlph/oTBnsmHgtakjrvjDS57F2RbQ+l6PYEJ2rL+D+ZQNVY6bmFPKRu+wHmdERENw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xoLxTWRhw4PogPrrQL6CkM3HxnQIOtUSjR+cyLRsccI=;
 b=CoHWQrLdzdOMWy8TDqER85tnejqAcUj3Sbo5MHcerGGiTng/PXdSKZnKpY0zt0Ikh1I22YtEAFpmN8WRkvDh/8T8UVo5O2KfJJeZTtxHFcPGtUuuRlI/PWTnoLdb0Il8+Th+SMGmzNrOp4XQImuRfnMDrvUiV7+zZSjp8y/eP9nsJ6p6fygD6/GOhSQARHek7joEwTX4MyH5kKemT6l/GZS6bJsjang8iHuaKjvv5uwuf02/86h/mEyEQEGtgfDYMx6vvDqRCM4G0N0Oqsxn4uSQTFz7hm5EAUlby8e+hAalHPZA45k0/XFcjsVeNXSqjAHHvn1kCyudw8ykNDbizA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14) by DU0PR08MB8905.eurprd08.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 12:07:02 +0000
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a]) by AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:07:02 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file
 owner
From: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Alexander Mikhalitsyn <alex@amutable.com>, 
 Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
 Amir Goldstein <amir73il@gmail.com>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S . Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, linux-fsdevel@vger.kernel.org, 
 linux-serial@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261218103344.46366-1-dennylin0707@gmail.com>
References: <20261218103344.46366-1-dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 13:06:51 +0100
Message-Id: <179759561187.979496.369644725618673963.b4-review@b4>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BE1P281CA0204.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:89::13) To AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11804:EE_|DU0PR08MB8905:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4bbc5fb7-0649-422c-a135-865147caa575
request-id: b642630f-4ac9-4fdb-752a-08df5cff6ca1
X-MS-Office365-Filtering-Correlation-Id: b642630f-4ac9-4fdb-752a-08df5cff6ca1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|376014|7416014|52116014|1800799024|366016|261102123227099003|261102130727099003|261009223027099003|10067099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	D2lPBJdcuVavY1txVDfbd0Mt0FTKYkLNX9e0NXrjeyQtvbVbxc8Hbp3ApvK9cauQqzAbopphr4xr9dfp+MaHrrwpdEU/NSRxxE1csx3HsOe2a18BRsqcDCC0gc28f1OK4ImN3cPut5bLNjt09wFIBWPrhKHPzfISwbRQ2ayEWiyaKaeh32LoPS0D/icM0FDf30bsbIDSxF0hsLD1Ci4pxV+n3Ylace7rHgm1nOIcby5MuAuFxsCNTqL6ra4t7cc2q4drf8fp2l8O7RPDOQixWmJmKHbTPNHZaKggSMySFiD58/h+HJV79WDdDS2ZqP2/Cm6Cex6do0lwmAHF3lqmar2g/pTeeDGjaWi/Tf7IhmtsjpwliSMh3TIg31q5UUenkgNArJq4gT6ojR19+LeF0LKICZdsdZnNkpvn68ZWBO5G6H87YVK5uSO/tG4qnuIkhGIjq6aezV8icphd9/fSVZ7VWMveO2U4m+Vy3Dn7VALnItCY98QInHI5IjTuN1M7RMiMQcuajFwqy9tEKSdFxVJ9II8CZqj+z672kGyik55epcgooUhSo7cde2y3eAFJ14Qy3MfUj/bGkMQcjS3FrqVMnG0mPhue/SupO6WZL/0dKf6eb3pmi3MBeHKznofvmNkwZEjdp/wnT6d5/zPCIYwoU2YSgnUQA1vg82jER98=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(376014)(7416014)(52116014)(1800799024)(366016)(261102123227099003)(261102130727099003)(261009223027099003)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MndIVlJ2R3pLQzVKRUkweU5obnRQaGlnQVArOU1TaCtFbnNuNlRoOFhncVho?=
 =?utf-8?B?SmVjYWVxMldnTTQ1M1JzMmo2djQwQytvMmhCSkZpT0ZTVSt4UUdlanR0djYr?=
 =?utf-8?B?QWd3U0VIVXU4ZHk4bkFrRk1OVGlnaTdsYXdEWmp1WHN1ODJnN0RIbnJHVGcz?=
 =?utf-8?B?VkljRTVwMnRnYUtUQmc4Nk9ML2tVdE93YWpJZ0NkUkJDN0ZvSFFJZys3Sit3?=
 =?utf-8?B?QzljbHZaNmpLUExTWktHY0VzNVBkQWg5TTNrNW1uenJaNGN0bVFwVUhXTTF3?=
 =?utf-8?B?OFJhSW1VTk91THVkUVI1T05OZW90VkhVZS9sTW1hUWVCKzVvcWdlYVlnKzJP?=
 =?utf-8?B?RGZLVWw5R0NuT0ZmUEFrMzdudE5hazQwVm1NVEw3eHYreFllQTVlQTdJQmll?=
 =?utf-8?B?SFB3aFNXRmZjRUVGYlJBd2ZsVzM5QmRSNXVESmZCQzRndGNtN05sNnJ3aU5F?=
 =?utf-8?B?aUd3eVFwM2QvSU5iMXVsU0toQ3JjWEdqQUZzdFUxenB2MVlkU2RJN2N3akxp?=
 =?utf-8?B?ZWxXMjQ3czQ3UzJWYk9aNnA0U1ZqYlMxSTlRcFRwZnJCQVFEbHdvMG9pQUs2?=
 =?utf-8?B?L1RoTEJYTmRERWd3dHVYL0p0OXhWTnRhU1VOWmdVTFBhaS9EN1N5UjBIQXNv?=
 =?utf-8?B?MjM0RXBodHVGTm5WQkVuK25CQ2ZYY0NjaWhsbEJDdGNjT2Rmcm1QdHpsaVNU?=
 =?utf-8?B?L0lOV2lxT3JxY2VpeUY0a0tEekJqWUZWODRBY3B6L3RtV2xOd3lQZkNOYzZH?=
 =?utf-8?B?R3c2OW1Sd0NRWXFUOEd5cHE5bFpuVkZBRHBtVEJkRmhNeUczU3RsbWhhRjlU?=
 =?utf-8?B?cllIeVNPOFExdUNPSDVNT0J2aWlzM0hCMjlucnBxRXg4UFloMGJQUTRpSjU5?=
 =?utf-8?B?eUxsNGd6VEVCWDlDMEFMUzRBQjByWnI2L2dEVU9rQkZvbUNPaWE2WDB1VVZD?=
 =?utf-8?B?cFhicDVueXhyT3VnZWpRb2xYU2dDT092MUNXamF3MEZNY2RQOTVlVE5ZM1B2?=
 =?utf-8?B?UWwxZm1GSyt5bnlKOFRxSG5VQkVvdVl6YXVVRHN5anpYSWJyUXdOemNWZXNt?=
 =?utf-8?B?SzVQTk5aN0FTUGZQd3F4bSt4VHA1L3hNMmdtd1dCYSs2V3ovK1A3d05CZ29u?=
 =?utf-8?B?TmVIL3FJelRZTHV5Z2tGdGV2bzh1VXVXcjV5UEY5T3YvdW5vbHI2M1dQT1Fs?=
 =?utf-8?B?eWZRYnBsY20yWi9JUWMvYXpPRUtsSGhFK21GWDJMdW1LS2MyYS9HS3ZxVnFo?=
 =?utf-8?B?RWdWYjFvZjl4VCtyR1JEZWdOMWd3N0NidFFtTVgxckZDTm8rbGN3aW50eHdr?=
 =?utf-8?B?U01Td2hQUW9acGhsTStXZHgzeU9Kdy9vT1JPbmlhWHNUVTE3T2R3aGRubndY?=
 =?utf-8?B?aElVV2xiSy94OEpXai9rSTZncXpxTThKc2puUVNsdmlhMWpFbmh1dmY0MHdQ?=
 =?utf-8?B?eUJLa3UyaU1IUndGOW5pVUN1bEgvcDNLRDBEcC85MUVuVGM5aW1NOGt6K2NF?=
 =?utf-8?B?NDNnOEY4eFdCbURmdnRndVgzL0x3NUlKanVKcVBFZzNjdUNHckVRR1B5ZmRi?=
 =?utf-8?B?Mjgyd2ZMM3RuaWRWN2NtcUZQTVUxU1YzRy9mMEZ1YVVtYTlqNytHd0NZWG52?=
 =?utf-8?B?OUN6REFoRzlNWmd0eWNoWGg5ZkwzdS9DTURDQWVkbGFTRHRmN1NkdTgzU2xM?=
 =?utf-8?B?dGFDcENWRWNvU0hMS3BpMDU4bldsdFU1ZklxcUZVWEYxUEdMTG9INVk1MDQr?=
 =?utf-8?B?a0ZXRDU2NTZDR2ttMFlGVEU3aEJRcHdxMVQ0SmMxOEtxUkh5K0FJSWd3Qi8z?=
 =?utf-8?B?cHJxaVk3b2Z4dm0vMnd6Zy94aWRONHAvR1NvbWVtUHZvRVhyU2NvVE8rN29N?=
 =?utf-8?B?cFArQUw4NU9lbTkrWE5Pc2cwNG9uMU4yWTNoMC83ZmdUdHUzQ3dja01oVXhU?=
 =?utf-8?B?R2o4Rm9uaHlTU2wvY29QODBMbEtGVUpPQkF5R251aGltYUMxTjFJUk9VcXFa?=
 =?utf-8?B?TC9VZWpiMVF5a3kzc2NHdERocFF4KzBQOEN5cDdiSldpTXZoMlhDcFF2ajJk?=
 =?utf-8?B?V3dJdHZlb05hYWY0SHFyeHVvM3pEaEd3cWxXMzEvSE5qSnhoZklkNlFnUlpI?=
 =?utf-8?B?SEwrYmFXcDBFSDlhaHpOendlcytHZlNRanZpK0kyN0MzRDQ3dUVXdWw5Qnk5?=
 =?utf-8?B?dzl4MnR3VXBEMjdza3FvVG1EeERsU1ZnN0tGd0N5d01aMVY1UzJpSjZRZm8z?=
 =?utf-8?B?dWh6MzNLV2ltSHhsMEZkTHRxS2RrUHhmdXVPWUdrUDlLRWtHemZMeW12S2Q3?=
 =?utf-8?B?akFHbm9tK2xudWpIOWF4OHVnZkRKYndET3RNL3RBZ3RYQ2x1K3BjUUNUK1NT?=
 =?utf-8?Q?s0kNpwhSMRr4263R58PpVSU8t2Kao72x1nETRnJ1K+nN9?=
X-MS-Exchange-AntiSpam-MessageData-1: TgJQVYISKcEC0Q==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b642630f-4ac9-4fdb-752a-08df5cff6ca1
X-MS-Exchange-CrossTenant-AuthSource: AM0PR08MB11804.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:07:02.0225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YKVrEVf+HxHCISG4SB6m/lIxMjkgi+n/rjhBJqN4JC8Xv6oCJCsYxHl8YLNVMTJEZkSv4B9ZWYAdhUHIWRqSVHJd0SXIMcVvQsNc8zxTXQY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8905

> F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,
> and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
> Signals then go to the whole process, but the owner is still that
> thread:
> 
>   thread 2 (not the leader)          thread 1 (the leader)
>   fcntl(fd, F_SETLEASE, F_RDLCK)
>                                      fcntl(fd, F_GETOWN)
>                                        returns 0
>   pthread_exit()
>                                      another process opens the file
>                                      for writing: the lease is broken,
>                                      no SIGIO

Should we have a selftest for it?

> 
> Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
> owner task"), f_getown() and f_getown_ex() report the owner only if
> pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
> task only when the pid is a thread group ID. So F_GETOWN, F_GETOWN_EX
> and SIOCGPGRP return 0 for such an owner, which says that no signal
> will be sent. But send_sigio() and send_sigurg() look a PIDTYPE_TGID
> owner up with PIDTYPE_PID and keep sending signals to the process.
> Once that thread exits, send_sigio() finds no task, and the process
> gets no more signals from the file although the lease or the dnotify
> watch is still in place.
> 
> Store the thread group's pid instead. f_setown() replaces the pid of a
> thread with the pid of its thread group, and F_NOTIFY, F_SETLEASE, tty
> and tun use task_tgid(current). F_SETOWN_EX has F_OWNER_TID for a
> thread, so it refuses F_OWNER_PID with the ID of a thread that is not a
> thread group leader. Commit 019191342fec ("signal: Use PIDTYPE_TGID to
> clearly store where file signals will be sent") already noted that
> task_tgid would be appropriate here.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
> Cc: stable@vger.kernel.org
> Suggested-by: Alexander Mikhalitsyn <alex@amutable.com>
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
>
> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index b381e5c194f9f..94709e42b4005 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -3625,7 +3625,7 @@ static int tun_chr_fasync(int fd, struct file *file, int on)
>  		goto out;
>  
>  	if (on) {
> -		__f_setown(file, task_pid(current), PIDTYPE_TGID, 0);
> +		__f_setown(file, task_tgid(current), PIDTYPE_TGID, 0);
>  		tfile->flags |= TUN_FASYNC;
>  	} else
>  		tfile->flags &= ~TUN_FASYNC;
> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 150052f6d9dbf..7d8da18fe0fbe 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -2204,7 +2204,7 @@ static int __tty_fasync(int fd, struct file *filp, int on)
>  			pid = tty->ctrl.pgrp;
>  			type = PIDTYPE_PGID;
>  		} else {
> -			pid = task_pid(current);
> +			pid = task_tgid(current);
>  			type = PIDTYPE_TGID;
>  		}
>  		get_pid(pid);
> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 9b71bc9d71d15..53c114a2b4ce9 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, enum pid_type type,
>  }
>  EXPORT_SYMBOL(__f_setown);
>  
> +/*
> + * F_SETOWN and SIOCSPGRP name a process, but have always accepted the ID of
> + * any of its threads. Use the thread group's pid instead, so that the owner
> + * stays valid for as long as the process lives, and F_GETOWN reports the
> + * process ID.
> + *
> + * Must be called under rcu_read_lock().
> + */
> +static struct pid *f_owner_tgid(struct pid *pid)
> +{
> +	struct task_struct *task = pid_task(pid, PIDTYPE_PID);
> +
> +	return task ? task_tgid(task) : pid;
> +}
> +
>  int f_setown(struct file *filp, int who, int force)
>  {
>  	enum pid_type type;
> @@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
>  		pid = find_vpid(who);
>  		if (!pid)
>  			ret = -ESRCH;
> +		else if (type == PIDTYPE_TGID)
> +			pid = f_owner_tgid(pid);
>  	}
>  
>  	if (!ret)
> @@ -250,6 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned long arg)
>  	pid = find_vpid(owner.pid);
>  	if (owner.pid && !pid)
>  		ret = -ESRCH;
> +	else if (pid && type == PIDTYPE_TGID &&
> +		 pid_has_task(pid, PIDTYPE_PID) &&
> +		 !pid_has_task(pid, PIDTYPE_TGID))
> +		/* F_OWNER_PID takes a process ID, F_OWNER_TID is for threads */
> +		ret = -EINVAL;

This has worked since F_SETOWN_EX was added, so failing now can break
existing users, and the patch is marked for stable. Can we also accept
thread id here and look up its thread group through f_owner_tgid(), the
same as in F_SETOWN?

>  	else
>  		 __f_setown(filp, pid, type, 1);
>  	rcu_read_unlock();
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..7816c68dc3b40 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -592,7 +592,7 @@ lease_setup(struct file_lease *fl, void **priv)
>  	if (!fasync_insert_entry(fa->fa_fd, filp, &fl->fl_fasync, fa))
>  		*priv = NULL;
>  
> -	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
> +	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
>  }
>  
>  /**
> diff --git a/fs/notify/dnotify/dnotify.c b/fs/notify/dnotify/dnotify.c
> index 9fb73bafd41d2..862960cd0cec9 100644
> --- a/fs/notify/dnotify/dnotify.c
> +++ b/fs/notify/dnotify/dnotify.c
> @@ -366,7 +366,7 @@ int fcntl_dirnotify(int fd, struct file *filp, unsigned int arg)
>  		goto out;
>  	}
>  
> -	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
> +	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
>  
>  	error = attach_dn(dn, dn_mark, id, fd, filp, mask);
>  	/* !error means that we attached the dn to the dn_mark, so don't free it */

With that changed:
Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>

-- 
Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
