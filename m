Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174369;
	b=gVjmjasR1EtP8bdT52bh7G15rtTAHkCg6z6OXrb7K2v0/ChUfrfn5Qei7iV29xEmbooK
	 cuprrmtoomoM8DEqi0IlpE5Ml9CofolzCGPeJSJn7rOQmMMUhSXbgOPCOBzHcq+SY/VZW
	 pF6LfS77ajADpQ72VwCJQoEDE1HV4rIgZqXp8CBNplL+D/GpUj3r8XIxHW49JZ3Rkhx8t
	 FEt+PFDV1GaAqFBqj19DfmFEajQTjELg2/Z0EniVK8p8B9Gz1ai8j7jF0BMhFbHenJrQn
	 DPtOLEhx78yY00i9pBnk1SqTbaVW+tjhlUS1M9CLDEvRSYS3XNiyxlO9IASb8FqShOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174369;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=u7KM0r4OlocObmPLfwblC4NndBBjrDi8NL/Yci69NRA=;
	b=Rj6wvrXbA5QI+zWRulFz/RZJbMKqtSwcTXTnsUgOUs+512wAeBaHrWPHVU1OcweK+u5m
	 7EodtDUG/3Ay+aHNzG6nytGpwkUOZAqzasYe6I5wz1MusC7JvgQEGZyZL2CVZSc4izg2c
	 gpbr8tJq4K0V4/p6MWJpKwTnzJkusWMCcPRmM1Wr8tTX0bmYyTJh7TGa0As2lBOJExlmn
	 wsZHkjTEEQUsvgR0KZY/7TfuBwDBmZQtJD5MiAeyk7y2nleDW5wAs5RPMe+AClgwqpxvX
	 A8dRWlfKeZ5Pjfk4S2KbdaFeR1p0Y1nQc5I939RiEX5DlTsZVrTB3zHHrOusMRF0uCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OHHtBZeM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.29
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010029.outbound.protection.outlook.com [52.101.56.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C72606A322;
	Wed,  2 Dec 2026 01:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OHHtBZeM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YlaC+MwNRvyfCX9TgmDMioR7hxOe2h8UmJaamoNzvrwkmgnq/Ylh+O/cgUd9xcqAdhQxqSxylZu36FyfZYycBRGoURjIK3dVWRz8giQkss+6YAWvN60S3dXD1Ips2PWySgYcZ9j9GvHUrfFo3olRJALZZwi1RoQcx5SRt5bIreFzeXPKia1kl6IFMU0IqCByfXuNFUe1jVRyC3oLDCwmxRV2EncqnILEjGSy36qmEuJm4oe7iO1HhaVcghnXohN5XW55UBrRphIkQJsr6vopl/XJpzi1kvg1BoeHViHO5VmhmRj4y1RRfw1/0tmd8ofTCWqdUzFb32FJ+ekzXeY8VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u7KM0r4OlocObmPLfwblC4NndBBjrDi8NL/Yci69NRA=;
 b=X7v6Nw0GCNlEi0MFFuKlBl5Ykm/JlViPQrN4U9mXIPryvor3ENlDUUJI+2CFdeEpJ4CLiKVx12/ciPl+6dtW1fHHUKs/amixsUAh/c+ZOYbIwxxYET1PD//DtB0EM6UEwcMgl2tes7sjz0OLn1zmnMK6Tx3or3zgjBMOGLcE7/tW5emyLw0Co7RlO7ewrSuSC1rcmLGKyJVacGuHS0D9citMZ1omddR2lfjVeSV/7DkAAH3ttb+M2nxfOf1tz+9ZL5Yzr4tYbKwSSbSlILW6rt4UG/KuXbumXqjfvoE7z3zbFzsZ1CTNs4GBbNL7V6nEFd3PZOgmSAt4Mhi6tlb5Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u7KM0r4OlocObmPLfwblC4NndBBjrDi8NL/Yci69NRA=;
 b=OHHtBZeMq1/nwQVDvsBNPfn6uT+uwGPE9cdO2IwaBGpUHdExfs4RD6uxf2hY3eX5Vf/c8wGzMX5+wUw2BHkwJUZlj7dy6MYcAhiWKPIOuB0qSDqGUocH0HoUKKhHq1iBOOR+xobsiGGw7j6LUuUlYDSEYbtgM6We/qGp/Hdfd8d3y9qY43Zj73EdRGc5tx4VJ9FcCmWbkKBO/wQ97U3Wmieb44c74aKxHKT2C93eoqhAhPNMEb8AGMSJQJBAx1cE5EdZfDkrQOTGZ+MMMw/O5o2Ol79oQLIWDAL/J8TsujT6oF8r2FwoNDhOqeHFO5gAp1qY7L8YVBqpFhrH6ygCfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH8PR12MB9813.namprd12.prod.outlook.com (2603:10b6:610:260::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 01:19:23 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 01:19:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 20:19:19 -0500
Message-Id: <DN9UO5IF46VU.11ACSVUAQDLVI@nvidia.com>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "David Hildenbrand"
 <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Zach
 O'Keefe" <zokeefe@google.com>, "Hugh Dickins" <hughd@google.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH v3 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
Cc: "Liam R. Howlett" <liam@infradead.org>, "Nico Pache"
 <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain"
 <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang"
 <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>,
 <linux-mm@kvack.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan Kara"
 <jack@suse.cz>, "Johannes Weiner" <hannes@cmpxchg.org>, "Rik van Riel"
 <riel@surriel.com>, "Song Liu" <songliubraving@fb.com>,
 <linux-fsdevel@vger.kernel.org>, <stable@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261201115332.88194-1-azpijr@gmail.com>
 <20261201115332.88194-4-azpijr@gmail.com>
In-Reply-To: <20261201115332.88194-4-azpijr@gmail.com>
X-ClientProxiedBy: DSZP220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:5:280::6)
 To IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH8PR12MB9813:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d2daa4a-9c78-4037-fa6f-08df50124c29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	sGaVX1k69rey8YFlJTjnN/gfGGFg2WJ0T/wUM5FC2VRb19BGUT8FznH/1nS/bIUQeGDau3kc2ktB1DrXvdZzDb+JEXXElpgITPnGd8ebZTtK21OCAtCtzaOoGK1rqIxRgH31QK5VuTD5fGtYYxCFlKq6T+z/kbANvJlfoaCB35CbhlBMq6zqHpLD5M4Bt2/q9l1bgr9KyZdhhPA/mRoKI7JwPm6D8Lie3dmtzHPbvP7HRwBhue6V0IAHf8kj8FFduT/kJFqDxV1Q3IwAuw93RZ0BlVoBOR1n1GOYTfuS1TSOehUNticUxHFMBsWwLMw3rzAIqaABMBOHbz5HTKqXRGp7k9IsIuJpdXEKTyKxhj6C24lN5Iw2gdInLdDY5+Kk9PBwrIhL1fKWUoB5I1V6V/B+bOfEsxKwqmug8NTjen4CqkwRIgNBZTa8LQiMj77jjJNrLDIeRsBt+eV60UJWmcNodVaPgLKqc0Q/0xao38DAlnQA4NFsmlfkrmgFgfc1RhjsGH2o/L9u+V0wjflE01rj47tEvuMKdzFA0MH55xNVKNU+6EUsiwXVAlBpNCnLyam9Ia7OGreA7v5NTTIAZ6gT5eVFIhdldwdG+lvnUaN4XvQSbePz17zsCeXuiRP+LRzLNLycKBKkMf9tr05CNak3shJ76TKjW2wYDtpRdII=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmMyZHZQd3ZsL1pJSUkwNS94ZTZmUGpBTCtDRCtvZkhUcW1aelg4ZEs1Rmpz?=
 =?utf-8?B?RmZyVndRTWdhN3U1STJzS21SbzEwdjZjNVVqekhITUExcjQvaEh6M3BBdmpX?=
 =?utf-8?B?SmMxZWVNc3p5UkpwNkpNVHRpTnBYdnp1anUwWVYzb3owUjFpS1I5ZjdtSFVL?=
 =?utf-8?B?bldjVlpQMXhIdEh4ZHc0OGh3OTU3T2dSTzVCM2dla3d2U0pjUWoyUFFSZlRy?=
 =?utf-8?B?cDhNK2F1cHJWZkhjUzY2U1FNdURJT1lyREZuRXhxT2ZLNzFCV1pSeGhRbVk0?=
 =?utf-8?B?Z1lGaENZem1kdFRHN3U2ZWsvUEdoVVNpaHNrNEpJVzhxV0ZBS1E0Wng4b3FJ?=
 =?utf-8?B?dXdGUHhiRk1wMTBiZG5rYjQwSWFHanZDdWtLb2hDL21KVEhEOFZ1ckVRNlNX?=
 =?utf-8?B?K3Y2bzRRT2syeUZaRStkWDZqMDg5M0QvaUxRZ0JRbHFkT1gxRjQ3dGxEY2Z2?=
 =?utf-8?B?WTJ4eGsyTEU4SnNzd25scmhOVVpCOUlhYlpSRHZlWkJIMXErN3pHZnRFaGIr?=
 =?utf-8?B?SkdnUWJ0TEhDYjNEZURscnQ3NlVTcE1MZk0yNTJ2aVc2YUVmbjdKdDBzeUtx?=
 =?utf-8?B?RDY1T0h1UWRXWFBOcENiUUR4R2ZoVHlTalo0c09xS1dtc040c3RZTmtGS1Fi?=
 =?utf-8?B?ejl5V0QzNHp3UW85VkFERi9KN1hzQTh3TEVORXFrc2x1QXhLT1RsV1BFZTcy?=
 =?utf-8?B?NmdLWFc2d2xiM21obVRZUEdjU1g1V3JTbXhydWx2d3B3c0xraU9NR0Rpd2Js?=
 =?utf-8?B?WjZkWlYvRTFnZUl5UUg2UHpXa2hGNlFDcWZtWUxlZ0hyRUJhd3FNRzlRZTlZ?=
 =?utf-8?B?RDRrKzFYc1duYi9WSlFtakdMV25UNTJ4Mm9jeWppLytGMmoxZzBHbWM4OFV2?=
 =?utf-8?B?MFV5YUNOR0RmZFBaZkREOWlhSGk1WUdwazEzRU1ZSmxWd1FWbzFnL0cvS1Rq?=
 =?utf-8?B?Wm4xT3d0b3FEVHg2NUl6czFQS3hyaXlHUk5SRmp5SlU1M25ya2lTMjVDYUw5?=
 =?utf-8?B?YllXNFgrWFNIck1lMlR1Qm0rR3lzcFZkK0x5NjNoelBpcDV0SCs4bUtzK0ND?=
 =?utf-8?B?MmtxcXpROFZVZHFWVTdNTzFBVWhZcCsrdkM2czYrR1E3SW1YRlZLMHNIVkdP?=
 =?utf-8?B?Q2swZGdoQWd3RG5LdStpQVpVRGtlWE1LVGUvNzhmNnliR05lWWNXaFF2MUFp?=
 =?utf-8?B?cUtjcVBCUzNnMmcxNjVwcm5qWlFLWldxdTVpb3NCUzJuWWw1U05RbEFWamNB?=
 =?utf-8?B?NE9OKzNJR29xeUZYRUhsRzNKNFU5emxqTW9nZTNYQ2RZbmk0WW8rVjFlS0x4?=
 =?utf-8?B?TTBkTDhIQ0FGRE0zaGFzT3dnNkFCd1lFSnZ0OU15ZVRoczhjVnluem13V0lV?=
 =?utf-8?B?ajFhbDlwcmZRWTdWTFFjbjVPRml5NjFPamh2MlNHM2diY1hwN3oxd3RHa3NV?=
 =?utf-8?B?QUM4OS9GTjByQU9TT0xPNzJjNExjalIzWlVFeHRaeDgwaXZHNXE0QzZ1Sm53?=
 =?utf-8?B?MWNwaTFHakpqSys4QVh4TFBzL3pkQWk0MWdTUVd0VXB6SldLRDRUdThSVkJL?=
 =?utf-8?B?ZlZqeVQ2U1ZpdEROWlAzc0RhMG8xZHFucUZocFduclNxN0o3UEhYdVI0QnFp?=
 =?utf-8?B?YWs2bUkzQVJkRGwvN2VUYkZLemNNR1FyQjVMOExwNlRPVlc5ckVLNmJFc3Yv?=
 =?utf-8?B?NytOZkppUTB2am9vS1FpU1FYVVg5Qm1vOGhkWlp4eUhHYjF2MnhJOEp5NU5H?=
 =?utf-8?B?OXY3eXFxM0xCaFRSdzBIeWFCS21UTGxEL0ZYVTVYbEx5ekw5TU5xZFhWNlNB?=
 =?utf-8?B?N1NnMTVxSXRpL1B1dU1QVFpKaTJPZjdTa1dUdmhmQktOUWpPVkIvWndjN2RD?=
 =?utf-8?B?Unc5R1NhWWJIMWpFOTFSWFpNeUJRNzFWU2YrSFJsd1RLYXo1cDNqb04yMkRo?=
 =?utf-8?B?cFFjcTBEbTlXakc1d1NCaWZmMEsrWHpjNUxKVTNvbWN1bzJkalBFQTk0RVpH?=
 =?utf-8?B?WStXbXYzQ3lPUkE5NEFFT2Yvbm9CcUZZTERpcDZiYlUrMGF6UGxBWE5kOTVK?=
 =?utf-8?B?ME1BSGtGRkFUTG4weC9iL1ljKzZKeTY5OFFrREFOcXlMd0d0MFhXRUc4Umx5?=
 =?utf-8?B?M3JHdFEzNEVtOTZIb1BjZVRGYzFkOFBwQStWdUpBb05hOG9OaUxUNENqRnVx?=
 =?utf-8?B?VDYxV0JBRStQNWhQbHNhNWgrSXIra1V1UGNrQ1V4c2g2S2IvZDVRWW45OUlB?=
 =?utf-8?B?S3g3QzlTWXlJTEVJbmtiYysxajhZRmY4UmdFWHZhTmIyVGZxQ0psb1UvY3pQ?=
 =?utf-8?Q?UY0Sbti6NRB9L/Tnfi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d2daa4a-9c78-4037-fa6f-08df50124c29
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:19:22.8685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6+19h0aZbpIIrYbc/X+6lxtGlEHKs7xyeNmoG1TX++1mQMFiLZ50dIjuwMTTHmkw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9813

On Tue Dec 1, 2026 at 6:53 AM EST, Jose A. Perez de Azpillaga wrote:
> __do_fault() tries to avoid page table allocation in finish_fault() by
> pre-allocating one if the PMD is empty.
>
> However, it is no longer safe to assume that a page table found here
> (thus avoiding pre-allocation) remains in place, since
> retract_page_tables() no longer takes the mmap and VMA locks. If the
> table is retracted, finish_fault() allocates one with the folio locked,
> which can deadlock in reclaim.
>
> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
> as we already do when pte_offset_map_lock() fails. The retry
> preallocates the page table, so it only loops if the table is retracted
> again every time.
>
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap o=
r vma lock")
> Cc: stable@vger.kernel.org
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v3:
> - take Lorenzo's finish_fault() comment
> - note at the __do_fault() preallocation that it is best-effort
>   (Lorenzo)
> - reword the changelog opener, mention the NOPAGE retry, drop the
>   memcg v1 example (Lorenzo)
>
> Changes in v2:
> - return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
> - drop the ppc64 sentence, do_set_pmd() is handled on its own now
>
> v2: https://lore.kernel.org/20261127091344.113688-4-azpijr@gmail.com
> v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com
>
>  mm/memory.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


--=20
Best Regards,
Yan, Zi

