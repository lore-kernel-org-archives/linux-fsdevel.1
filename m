Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093001;
	b=osBmAVLHFs7nG6+rKll36yp7l0zILUt76MG9iAe9wLsc2TZNAQRalg2CYMeGISKEJBjw
	 80n2QRM1IrVZaRUjnp0fy8pNLcCuI0JhbpBoAoAXKuagUqgJ4u60TSUAm8l+l3Fp3L7lo
	 boHgQknJ9NTzxB44xo/ftqcwl/69WlWT7VLkSw/wt6KTeCZypSpJIgH9Ri9XVVRUIX9II
	 d05VZoEfzNk0XLyeMg9cCkKZxBbpjLvEbb8zH9DNKYd/y5ve+ZIM3dcxE0ku9y/5I2yAf
	 NOKfvPYPgH9IIj+pDD6nmKCJo8COVRvlf6K0A2CTw5T7cw4/9vO/z55gur1Qh0V1fNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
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
	bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
	b=DCdbi8KGIokCYwUGlVYPqqvjqqUbSKRd1JYiAon5NztcnoZkNeX8gQqSxpByf02Nfw1v
	 /lO+EmRV1fOD6jk3lU1f1MdCFiGmhTsqdWYgjSOmk7sar8FEuSPGyIZZ52F/w6Ev9BpIZ
	 HWd77FyxNA1j1BIOYWfI7MkRhVhZ9EtbYmSYZqPn2JU8a29sg+v1yvm1wJZZ93Mj/Fx58
	 rPMkqN4e6iqK9AcJvYWg4dfm16a8A1lX4McdzMZOzsNH37+UfuEAEV5RRy2Gf8VpIBd21
	 N016N1o9V+ThDHls749t+/aU5ShdONzoNupskv1swwEAxYdPxv0rML6AoG9b5BJmC6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sc2CfR14;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013046.outbound.protection.outlook.com [40.93.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D554F606A31A;
	Tue,  1 Dec 2026 02:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D554F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sc2CfR14
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cydiVl1je2abUnvJKD3kG5VgN8k2UwvmqwctihMHwLCpY34Vof5lHh6OkW5+oH3+BeiD08P8tgzet1UiAhAg/wSiwFrsCY4l0lNHY55lGROo/Ys9O02R485nlEJInPFMwavVbKOKB/s1N1kSkJPx2mhNB1E5nUeA/D2/HAkFbQCnw5+9L+5sEFKiQlLO/onm+so49Yl4MPqG0VtSgjrcI6wrgG6zk5BqvqOJj1deZSTBa0aFLcmpjyX+gi5/TrCj7Tw5VF0bU2cvsTerGMxJsPmyVmjZgq/Je2DAmSHIomCUKWa7nnIFyU7pmSN4QumH+8+Tv2FtTNZsfxCZM0C9NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
 b=D5psZ4dkO1LHTf/WnZOPcprJzPDj9jTWQZEGtddWb/alIR71GU/L0pmSIP8mItGrYtejO6Zjt2ZbNt36YhLQENVDNvI/yKeK4SWxOoSgHHGjCrS1UKaJb8ctxfo2DbTj/xk7TLP3D9CXNORmMlOMXU4/HVuSFFkjgT46rCEcAyrwoscfDxJ1XuM2CBpXCj+GkEkPwQMJzukPDKZdU9juRXWRLtr2aZMXOxPdfc2NnhyEtj0TOSsC+Bi6oMTvjyDUeHjzhh4yVOtAIAD95td1A61plKjsGxy3HWO7j4xZ7aY+Zs9Z5bkEABwDqBPN/+5b6x2vaVQbB4Hx4Km+fRGHIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
 b=Sc2CfR14tj5bAjdL1HySVpdMBtapPskuwC6ssNGEmpZ1H5TyQGQMeGZ9ddSu8PN8ReHWNyoANVV0CK+W3LSEubMzvyvaChCcegngOpFeeoOVjeM1ofMgH6REQSdhm2wzlFu6c967NH8RxP/+adFTqwrFcb+zwlJrmhVptL5N27kU7HIc9zKUTbMr8UlZqbRCS22IIo7hse4bXEgIhKsQYKEh8o8J2izdNt81BM/suhnoUvuZjIX4bEN7yOCk7qkdDzydpbDA8jxS+H6eMR7oGE6cZ1jwR8dFCYTbKR4i1Wssc9ymRSAJ0JzW3ixoXoEpuIrWHvvNY4Tz9qWEDvi4iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH1PPF5EBD457EF.namprd12.prod.outlook.com (2603:10b6:61f:fc00::610) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 02:43:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:43:14 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Zach O'Keefe" <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
Date: Mon, 30 Nov 2026 21:43:11 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <A3AF25CB-3793-47AA-BBB8-FD0A065129EE@nvidia.com>
In-Reply-To: <20261127091344.113688-2-azpijr@gmail.com>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::34) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH1PPF5EBD457EF:EE_
X-MS-Office365-Filtering-Correlation-Id: 20234efd-73d5-4802-e90c-08df4f54d8c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10067099003|56012099006|11063799006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	FlbTzu/buz/w2Oxv+O7gqb1IgPtQAqv8O7xb88bKUYQGvUwI8dar0FOjz+2trHK/GcwU3TJ7ew4dtWUByt8Sb3sRCOMm/U2982jn+2QAiyD+xl2Zotg4rTZIk8tpWo+pYDwFfBK4CSSsYCkDI6MfPiQnDPO3MW6CShTzQcgAz+OXQeJfeuk5wqkYa4ZS8UbyQMaNedX7SWNMUhqjh1IN/HtxQiI1R2yS5cPktPhlxss7M4nIsioK/8fpAqk/JJICObsaK0eTgzFMJtl095QSum1NUsL9AEr9JaD21Pxr9tumeXcUe5lPe2p0WfozFdJf8RRfBJAgtu3cso1CdHBIXjYDnLNUDnSguCPyl3C57iE5z8oQu+mhb7NM/SEgBarGag3FWMw4NFTmsHoYMhvIwSHb2lr5d6kaRsoP3vj8OkQpRcBEaRzv1SReHo7D0MScCOV/LTi+i2TnyZC46m6wISg5hWbA4VCcVRysxPQaeMWwLbAAL8brzkJIO+5X33JEO+ILCrtwsTmLI7OGzqwKR1TObcsm1tNLmyttw99IEZ6ji63CB47t0nJXcbCV/2z46WohBfjypI84u/tUMILqfHoEk01VpAbC4VeS8GAVbUQOg0wpp2aeC7jvK0LETi9tCUqp7fNkA6rtsOe8L8ln+cA/kmdIX4nL7NrdkpmaPoY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10067099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MnVDMExiay94V1pxeDlGMTc5Lzh2akd1dHZMRGU4a2hYVXJTcTUrOWVydmZV?=
 =?utf-8?B?NWxJdXh1SWJUY0dpalpxWG1xUmxQdE16WDI0YTM4UFoyZ2V2S0tTU1drSGp5?=
 =?utf-8?B?c3hJTUdVbHVjYkZQZENvWTNiV084TXZHRFE4OXhwQTAxZ3JBcXA4UXVrOXp3?=
 =?utf-8?B?Q1FobjZWZmdxUlBWYm9EM2pPbUhrVENWRGZTUmRWSldySEVTcnBzKzZYOWM4?=
 =?utf-8?B?UFNyVVhzOS9CdGNmSkNzZW1IWWN3UWx5NmJWSnpNeHlPalFKQmFiQWl3Y3Jm?=
 =?utf-8?B?V0FQZXB1WHFxa2N2ZlF3cDVibzhHSEdIYktMdm1KZlhhLzgvS3JDTEhjVC9j?=
 =?utf-8?B?YUNRb3VFcW5FT3V1VkxKakRQNDhCNDRIQ0RmdFZWd3Z6YkZDSk5xUTg4OXVS?=
 =?utf-8?B?anREeW9wUEEvN2FENmNzN3RzTkRYMGQ4cm1lWVdNbXpLcnhnenR2MllDczFw?=
 =?utf-8?B?RVlEWWx0S2JKdXhNWVFBWTU1NGRIdlF5ZTk1MERoR3dwdGhMRXFkbjUrOGV5?=
 =?utf-8?B?MHdpK05DRG9YbFlXVUpWcG9EZzdXM293UlRsajNIa3V2ZmdHY0JpcXBOWEtG?=
 =?utf-8?B?MTZLeWlySXhFY01UZlZsS2hHbTExTVpWZnJySVRWZXhiV1BhaHpicU5kZjdo?=
 =?utf-8?B?WHBEZldHK3VteW1SK2tDazlkQzNXdXdQVC8zVzRRNFhFLzVla3BhRnlLNjl2?=
 =?utf-8?B?U3ZkajNFbCswdWRWRTdwR0VtdVIycnB3Q05ESjVtamMxQjRudExYMlRzMDNV?=
 =?utf-8?B?STg2elNzMnBLRzM3ZXo5QWJqM0RxQUprUTlXWTgrL0RFM1BvdmcxWVRyVEN6?=
 =?utf-8?B?L3hvYytaRld3cDdQblkyUjd2eDhRcEdUL2hnQ1ZmQXJXNDFIVnF3Q0hXeVRn?=
 =?utf-8?B?N0szcjhtb3paNm5ZNmY2NUJnQmlENThNcFdVOG4wS3czMThBRW5WK243WC9M?=
 =?utf-8?B?ZlVoQzhRYStuQXVFakFBaHVONU1vY2t2Nkp4RGpNTFhEMkRyOFN3amFRbldN?=
 =?utf-8?B?M09OcUF6S1BjcmE2cjMzSXpvejVJTDZrWVNLeVJiSkp4N2crbDdiZ0IzY0kr?=
 =?utf-8?B?cEQ5UnZKdUhsd3pwNzRnMEZRZy93cFFmRlJrUmhSbzZ1YWMzUStiTWlJTUpi?=
 =?utf-8?B?anJwOVZMNTdmR21mTnF6Vjk3L0VKN0pPeStNbk9TenNrRUEzY2FaSUd1RjBy?=
 =?utf-8?B?OElIUG5ibm56L3N1QVc3OUFKcXUydXRrdlFmbDBheDZXSlpscHZMaGJ4T005?=
 =?utf-8?B?SDRyVEZsOGpFWXg4cXBmM283Y0E4bXc4RldZUU1JOXpkV0NLa1htajIybklN?=
 =?utf-8?B?L2VQbW0wVmNiSUZKMzZXa1dnRkdFS0kxUlUxZjE1bXJkTmRxTmNSTnd0ek1z?=
 =?utf-8?B?MDNRZDJNclQzNkhDV0JWbWJndzJrQUdRa1kvdTh3U3R3YUJpYXRCMFppaE5B?=
 =?utf-8?B?dkNlMjY2OU0zU0pkVFhUQ1hJamNMTStUZThSQW1ldmN6TTg3S0wvVzIvcEpu?=
 =?utf-8?B?YTFPcDJERGJ3dkZiS2xxYmlCM1Y0bXQ5K0RZZTdXeUppWm1FbUttZ2t3MmtP?=
 =?utf-8?B?VEZTdWFIMUtvTW1ucHFySm82Vi85eTdCZERIZTN0cHNRM1JMQUNRWWM3Ykdt?=
 =?utf-8?B?NnprR3I2UEpNalNDZzlMcmRqWTAvK0xYZFVDZGczNndyQ1RBaW05blNpaHRx?=
 =?utf-8?B?c2ZWRFBQQXF3SU5TaFhMcE9OdjEvK1M5T2VHcnR3TjkwU2hTU043NTlXV3dm?=
 =?utf-8?B?Wmo3MzI0WDVrY1JvcysvSjdKTjlCRnBjQU0rdnVRd0V6Q1NEQ2Yzd3JQTXVS?=
 =?utf-8?B?U3ZoYUVDOXVWblV4bGRFcXd3bmpEblp1Z0dydUM1OXY1aGFHMmF6dGtOL1J0?=
 =?utf-8?B?WUFIQ3ZuNGJzd2xXbDl2T1I4Q1ZlbFVOUnlTU1Q0ayt1azh3TlpFQjJSai9D?=
 =?utf-8?B?SzltRTIyZWpxbzBGZUhYdDZpK0dpRjNCN09kS0g0UExWbk1OaHJLR0V3ZnFa?=
 =?utf-8?B?c2FURnZlVFQvNm5oejRXOVhhUnlwUE50cmNJMVRTdGlCOVRPSDlwK2ZoN0Fw?=
 =?utf-8?B?MkxaQWwzSE83d1o0d3VESVJRNXlobyttd2pPMWZSTmlndUFwUWh0ak5SMGNL?=
 =?utf-8?B?N09RRE1sUjUvVmpLRDJ3dklPcTc2Qng0VHNDRi84QXk1a2pBbHNhWGUweW4v?=
 =?utf-8?B?NERzVENWdml5TjdKVnZpdFlBcWxpOG9OcjVjd0ZEMlplK2x0V0d5SzBoWFgw?=
 =?utf-8?B?bUVNR01vYW5iUjA3TUlwK2lnVE1XckFLMDVWMFNUZk1zOVZPM3U0Si9UcHFI?=
 =?utf-8?Q?V5fkSVkBu244S9IXcS?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20234efd-73d5-4802-e90c-08df4f54d8c4
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:43:14.4213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fb/wVWrcNPGhY+E5XYMT9dqCwc10j7edVRQs4yPlgTO5n2g9lAD2fzdh5MvmxqPQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF5EBD457EF

On 27 Nov 2026, at 4:12, Jose A. Perez de Azpillaga wrote:

> On ppc64 with the hash MMU, do_set_pmd() allocates the page table to
> deposit when the caller did not preallocate one. Both callers that let
> it allocate hold the folio lock: set_huge_pmd() in khugepaged never
> preallocates, and finish_fault() has no preallocated table when the
> page table was removed after __do_fault() checked the PMD.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
>
> pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
> scope.
>
> Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v2:
> - new, replaces v1 3/4 "mm/memory: never allocate a page table in
>   do_set_pmd()" (David)
>
> v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com
>
>  mm/memory.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>

Makes sense. With Lorenzo’s feedback addressed, feel free to add

Reviewed-by: Zi Yan <ziy@nvidia.com>

Thanks.

Best Regards,
Yan, Zi
