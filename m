Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157668;
	b=AHmUWFL5o6tkm9hwRGoSmFyt863P8ilN26elyA6oqCrDlZrCCVHqBSqz9ExFSJbWuXT6
	 nDcTvqAgR9e40FVAwk45KoePXm4aoxV8g+T3y1GFA9L6DV73cRupfM+qlJ3Adp2pAQSIe
	 rKF4LOdpkb+NZ+kNJ7QCtRoP2HTUiw0hrVvO2KkvkfQirKT6ZmOmuvJyW6JEqHUHbQY5v
	 NVKJB39P7Y7trQXf4LnGYeLiNmTTYVpXnlqifNTPhEm7xbXbEpc9MrdcUFT5e7EEt7G3G
	 +O/b56mticiynT8FGCoTJzN766xweu4qNWBOcZZj07wmB17xQZgyBypPR7Ju9MOGMtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157668;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=NURpPRDBHEyUCZwvMMr/r6BIRdgUloynMAwvoVwF+jk=;
	b=wLfgnrz+9kLsKHxP1tdkTTPmaPT88c6A9hySpSXz94P9qBcIm/0kmgumuEe0Bicx0MLF
	 ZVEo7wzOOqdF7V2pOfd3fUi5YKfamkITtiGUZ7qNTT7OUmwMl9p4ieUPFEdYrIREbqUUo
	 I0XvFt3wpa0s2YNCygk4o6eRwwgLZXjpsab0ESMHF9cudQqyab83/7fTsQtzlLfiy9Ikq
	 W2Alk/soyAgvIHk5j6Hqk0R6xf4MxyhfnkthYu8Z+sPAJuAZGrSBB+YhfqT+bK9A0J/T5
	 vVYb6xCT35kGjuUPbkgc+46RASFVHu15z42wMiz2/VMcTTg1PCA9/XSC1WsbmnF8e3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BYDdEHIc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.69
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013069.outbound.protection.outlook.com [40.93.196.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D01606A331;
	Tue,  1 Dec 2026 20:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D01606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BYDdEHIc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kl6rGi0A0QzST4u/Chy8ICdvO9MREyBSB7CP8o3jBsRaM3m3/59puEhhTqfxWkkrVBQaTzYxqfEcQ0RKoOhjnMC+i7lGLcc8L41WfrWArRiHJJjjpp82nYvm/9F8aF4WcD4vZYKYFHGhrVAFdEVQ05+XtiVHSQ2fT5lepoNP6yujhXsMC+C4H4J7BvQcRgZ6VYEt5gGB3axxeJfTuPTtrmXbLzntbQweotAawd6HXwgDaMqBGnLd2dRtv7Xjle0rDsPJ66PlY+jtrVss7KyLOUITsiGGLNBGGwVpp7TjkomnUpPe39F7V20z8hvlOTqD8Gi15MuzhVIAxO1veOwIOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NURpPRDBHEyUCZwvMMr/r6BIRdgUloynMAwvoVwF+jk=;
 b=mPggEO4X6tA5x8si21z7tRgEXRRfu+mb3YwoHwRnobj04lt4sNHteBSQUT/fhFOsPJOZ+aD2FsI92djfeODvMh7LG8z2A3lfs7Rb+eNwiJ7LuPdNX4Ls86uPT9H6HPMToNya7OWNwFtRYO9Y5zWnvbvN6Q/mCGHvSlukeAwrfJjS5QepohgBEC0viU4UZ4aTsaWllAQXVBR9xwhr9s1JGu7IOn0rmmx8Tl62JuZmg0RvX8v6aDh/vjkQWDATiKwhWln+/JorD/JHwpTeiexMm2AQNcJu4dUN7vW4O2eFWN3ooIgMjllU1u4fuom/5yHAxE34z48Q9G14m1RgMfrkRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NURpPRDBHEyUCZwvMMr/r6BIRdgUloynMAwvoVwF+jk=;
 b=BYDdEHIcypMW3FzcIj6L0naA3GTwugPiK0cEonzCVVTEwZHl9LG5kiV+l7CitS8t62M9MrZi7fv9KgVkiYGhbUj5YCKYY8stHZuOJc/wkSoG1Df7RTxUC7Spgosy6QfeCyZ/F0fvr3LX5uzXZsBV0r+ANV5/p//E//vffrghd95vMBNBvYDILE0Vjb0QBKSG00vrVfgrlT6Rgvtz0kd2lwVICAD4+SZymGwH6OYeWFioKEWx12zKEu3BRA4NVsd/HjFzFDjeReFdVpTZsLhdqfyDS8cniRh5TwIa8OrVrZ9wuI5UlK4SLzmjvh8+cdfljYDaXWQXKNqa2CR1Ngut9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CY8PR12MB8337.namprd12.prod.outlook.com (2603:10b6:930:7d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:41:03 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 20:41:03 +0000
Message-ID: <423144f4-2673-4289-9bfb-be7cb684a2a7@nvidia.com>
Date: Tue, 1 Dec 2026 12:41:02 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Carol L Soto <csoto@nvidia.com>, willy@infradead.org, jack@suse.cz
Cc: akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261130181703.836051-1-csoto@nvidia.com>
 <20261201164332.1108544-1-csoto@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261201164332.1108544-1-csoto@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0147.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::32) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CY8PR12MB8337:EE_
X-MS-Office365-Filtering-Correlation-Id: c9cc0932-8133-4383-0a11-08df4feb6aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	07eijAylryE/hl2vcvkYQJzoW9eeshkvxsA0HowxRK19KXKsuvFEJkkU2DuuFbR2JLcKH3J79TmClqp5p1WEuHd5jGiHQbHNSvlsAOOymU0kpro06OWwV8ZS251jZtstdMcPuRaXsSOV8jIre8wgjrd3vZZP2VcTBn6j3Hv8MSkWVFRzE8aVd6IVLiafXBZJfnJrYrcBUprqKKy8J8ANf0eXD2CIelQ5+BuUTYdj5ZyrOVvE7Y1uZKe8kSbKOzD1Pn63SiQfg5aElZSXfVKw7cNPNZciJLioFNROJcVdsVSVrtRy9V5CWrY6V98aZ5Qv2AbbA6pIlGCaJTSO0OURCgnOaHJKvmc7VklGn3YKrhgCqku6Uknp/hMWEy3yjwVTHmFUpzuJXsFdk4/SoI5ekU5cWlYE5eIBH9KSKT5SbBmNDWM23KTPtAIsS5xfYIpOFoiprKfPtmZd20paOKgcy+kIS4+WYRrEYHXFBpAXAhVKGtCGzfdC+6+QD+FRTmYkPNEP5wYYF6XVk3n+TyPshyhQpJCiAfu2rB3zlkTW3wCTG6DZ74y4QrkePKj60hvMzZqxjPfrjWjQRrXu8KEiBMPJn6nsVGWLI/Md8lx5fDlgwZp3haeHYbsH50YQLYjOU3Vw1akNvudGRT4qIT57My3LRLPS59ZjWmEiJP9eQ8U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3k4RC9XU0l3VEdnb09Xd2FWVWRBWVhtUHdRdGhWUERpUzVaZGdUcTNraSt1?=
 =?utf-8?B?N1hqSnkwaWlEOHFTT3c2ajJyWURtNm5sSUduMHNQNlQ3T0JxZlMwOE9HbzFh?=
 =?utf-8?B?WTRQZ3g2cWRhdmhyc2NzZnpJNGV5ekQzaWI4T1gxeHpFcVBXNm9JclVTOFc5?=
 =?utf-8?B?dkJyb093SnB5Rzl2ejlXdGNKU0krT3VoRzhMVzN1RkZxRVJpYVJZV2drVXdB?=
 =?utf-8?B?YjhJanZBVmQvYU9ldG1wbWtXdWZCZGV4ZUxpSjVTNVlyNCt3NW5qeTV4NXVh?=
 =?utf-8?B?SjE1Z3VDTVRHb1VOYkd1UGxZNjNEaW5zdUp6V2RRZERqMTByWEhCNk05cUhv?=
 =?utf-8?B?YnROZi8vUHovcVNJM1FBYXB2MUF2VXhVbmNvQ3pSczhCQWhvNTNDUU1CY3RH?=
 =?utf-8?B?RXk3ZmRkd2V6NEJob2VBTlU4RFBtdlkwcUx3S1hUQ1A2QVRRQXNEcXZCbUsx?=
 =?utf-8?B?NklCS0ovR2lrVHRiOWw2NHNmR0JzOXd4Q0ZFZjRqSlVQWnFiQStxZEt3dVJq?=
 =?utf-8?B?cmIxOXM1V1J1M01iZEVIZzRacHM5eGZnc2Vnbi9CZ0pZTWRVQ0F5QlAxY1hW?=
 =?utf-8?B?QW85K3ZXaWFVL0tkRnJDREdUVkFjWGNFMko3Y1kycnoxTDJBYkNsNzBEazk4?=
 =?utf-8?B?NUxQOFFNaXRrbml5OGpPamJ6d3VXTkJPYUJWRmRnYXFhZEEvWm00WngxTkpI?=
 =?utf-8?B?cGNPUlg0MVEvY3hva2JHdisrSm9NdFRhQmJFQnUxaEFVemY1eXNERFNyaDhC?=
 =?utf-8?B?L2JMMXAxZkJJL1NJNXU2b1FYY29uYVVmLzhYUmlRTFNZQ3pJdjVGdWJWRThu?=
 =?utf-8?B?NFAyZTdjaHNrMWI0bG5IZ0Z0bTBmaVdQQUxGQ0hHMGRlTUJzdU1MRUNxOGxw?=
 =?utf-8?B?aVB1UTJXcXg2bW9LL1gwaERTNENTcWxRTTQvbmZHaEQ0aWgzd0ZVTFdHQjRn?=
 =?utf-8?B?OUsrUlJTWWlqcUZqNzVENU1IOXc4M0tHcUVoeUdDcDRqcFVsTjJLaUlUYVVY?=
 =?utf-8?B?NDNIYmtoQm00bUpxVVpxYnpWanYrKzdXNzF1c3U4STBhdVlLUFBQK0orRnRK?=
 =?utf-8?B?YytucDRPUFQ5Slo2ZlMxQjdvMDhzamQ0N2NvSFRRKzJMRzB4Y3p5cVJiclZT?=
 =?utf-8?B?MlRCcGh0bjIydEVOczBQenlFM1ZJckd3S01mSW5tVUtOM3VJdm5QQmRZT3Ft?=
 =?utf-8?B?MFRjblZRaEFaTDY1eWt4WEU3VHJlYWhQNi9nRkNaS3RuYys4aHNlT2NGK0Z4?=
 =?utf-8?B?Nm1MbHhvYVIzN1dNanNqangwakFMdmZ4Zm9ZSDJYak5wUnA0TjUwbkNOMHB3?=
 =?utf-8?B?YmFCeEo4T1VGdUVyTTIyMXFhcVpWZ09OcTNxd2RuVmRTb2c0QTh0azlEaDA0?=
 =?utf-8?B?ZFR1bjBMNHFlL1Z6RmdyVlJYditjTzl1MGx6VnhtVENHWDN3MEVIeVppRG9E?=
 =?utf-8?B?b3hDTG0zOVIvYUF1dGJsMUtwTHpwaW9PS0MzVVFBT3ZaTHVwS1dTYk5Ydlho?=
 =?utf-8?B?ZERoSjZydURGdjc5UmF5bmd2d3ZHZG5VT0xRTlZVZ20yU3cyMVU5cGdNTXpH?=
 =?utf-8?B?NGRVVFhxMFQ0eWJnREFrdWtmZmlRODJtdDk0U1FRRzFTclY4YStpOEIxU2p4?=
 =?utf-8?B?c1Y3TkRNNzUvNFFsRnNlYnB6VXBZcDUyS2VmYTlRZzNONXJiMUh0QXArcW1D?=
 =?utf-8?B?SGhaUHRiODMwanhSK2g1ay9oaVhDb2IvWXBtQkhjRWVFVkRUWUtUVTF4cUVZ?=
 =?utf-8?B?cTY5TjNUcTcxS1ZmTVdENVovV05vTTV1cHlIWWYzRkwyOCtGK24wWFlKR2xn?=
 =?utf-8?B?eWZ0YUYvdzIrNGIyWFMweHB5SG01dzMzVnRrR1U0V2tKMkFXVG9WTGd5VFNG?=
 =?utf-8?B?UlVTMVpqdG0rTDM4bnZaZ1VCZ3kweWhlcTV0ZWIrejAyQ012M1p6c0piWnJU?=
 =?utf-8?B?THF5RTdJYWhybUlxUWI3NE4xdnRYY3NHbFYyV0Fsa1FFM3c1MGFIbXVOT3c3?=
 =?utf-8?B?YUJ3R1Q1bGR3SWJjRTFLcVpvTFNFTGhPNmRTWXR0d2hObHIvNTFtUncrMHor?=
 =?utf-8?B?SWJhVzVXcUJ2cWlIYkZyeHIwNVVVMVkrWExWTkVaNmJWTTNNYW12bDZaMDMv?=
 =?utf-8?B?ZkxFbDRkZ0R1azhHY1hoNzQxbHlyM1VSMXlNdkp3czB5aHU0dklVeHg0UnZw?=
 =?utf-8?B?Q0ZYMjVBaGhmeFNDNlhHeUlrK0ZqSHh4WlBFVlZGejdXNUZLZlpQdERiRW9W?=
 =?utf-8?B?d3BGR1cyR0ZqZ0pHdTNpK3NrM2phRzJaN3dJZTNkcnhsanVvSmhhdUpNRlhz?=
 =?utf-8?B?aFRwVGxMZTdkdStHa21xK08vayt6dXMzQ3Z5ZXA4a1JaVU1UL2tCUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9cc0932-8133-4383-0a11-08df4feb6aa4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:41:03.6451
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2fMA0fLZuUVtEoc2eXLCS1Z566yaTzE/hq/6G5cJFZ7jhoxil4r9RReUflgauHsl4SRlCFsgJIUZdKxnsutNZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8337

On 12/1/26 8:43 AM, Carol L Soto wrote:
> When a filesystem block is smaller than a folio, a write that ends
> before the last block of a new folio leaves the folio partially
> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> file is such a write.

Hi Carol,

A tiny admin note: a new version of a Linux kernel patchset should be
sent as its own, new email, not in reply to anything.

Kernel reviewers expect each new patchset version to start a new set of
review threads, and so they may overlook a new version if it is buried
in a previous version's reply threads.

thanks,
-- 
John Hubbard

> 
> A read of that folio takes the folio lock and checks the blocks in the
> range that the caller asked for. If one of those blocks is not uptodate,
> the read calls ->read_folio(), which brings the whole folio uptodate.
> If, on the other hand, all of those blocks are uptodate, then the read
> copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
> 8 KiB request is the first case and a 1280-byte request is the second.
> 
> A reader whose requests are all in the second case never brings the
> folio uptodate, so every one of its reads takes the folio lock.
> Concurrent readers of a small, newly written file therefore end up being
> serialized on the folio lock.
> 
> Fix this by making a blocking read bring the folio uptodate in the
> second case as well. If every block of the folio below EOF is uptodate,
> the read calls ->read_folio(), as in the first case. The call does not
> issue any I/O for the blocks below EOF, because they are already
> uptodate. The filesystem zeroes each block beyond EOF, or reads a block
> that holds fsverity metadata, and sets PG_uptodate. Every later read
> then finds PG_uptodate set, so it does not take the folio lock.
> 
> The read path calls ->read_folio() and does not zero the folio itself,
> because only the filesystem knows whether a block beyond EOF is zero.
> The filesystem also keeps an uptodate state for each block, and iomap
> requires that state to agree with PG_uptodate.
> 
> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
> start I/O and wait for it to complete. A ->read_folio() call may do
> both, so the read path never makes that call for such a read. The fix
> keeps that rule, so such a read still takes the folio lock, as before.
> 
> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
> workers each served the file over HTTPS to 16 wrk threads per instance.
> Each figure is the median of three 90-second runs, in million requests
> per second:
> 
>     How the file was created                Before    After
>     1280-byte write                          1.255    5.417
>     1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>     64 KiB write, truncate to 1280 bytes     5.369    4.949
> 
> In the last two rows, the reads never find a partially uptodate folio,
> so the fix does not apply.
> 
> Co-developed-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Carol L Soto <csoto@nvidia.com>
> ---
> Changes since v1:
> - Simplify the EOF-folio completion comment as suggested in review.
> - Separate the can_read declaration and assignment as suggested in review.
> - No functional changes; retain the v7.4-rc1 measurements.
> 
> v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/
> 
>  mm/filemap.c | 22 +++++++++++++++++++---
>  1 file changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index b74bc1e..b0d93a6 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>  
>  static bool filemap_range_uptodate(struct address_space *mapping,
>  		loff_t pos, size_t count, struct folio *folio,
> -		bool need_uptodate)
> +		bool need_uptodate, bool can_read)
>  {
> +	loff_t isize;
> +
>  	if (folio_test_uptodate(folio))
>  		return true;
>  	/* pipes can't handle partially uptodate pages */
> @@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>  	if (pos == 0 && count >= folio_size(folio))
>  		return false;
>  
> +	/*
> +	 * If all blocks below i_size are uptodate, complete the folio now
> +	 * so later reads need not take the folio lock.
> +	 */
> +	isize = i_size_read(mapping->host);
> +	if (can_read && isize > folio_pos(folio) &&
> +	    isize < folio_next_pos(folio) &&
> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
> +						  isize - folio_pos(folio)))
> +		return false;
> +
>  	return mapping->a_ops->is_partially_uptodate(folio, pos, count);
>  }
>  
> @@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  		struct address_space *mapping, size_t count,
>  		struct folio *folio, bool need_uptodate)
>  {
> +	bool can_read;
>  	int error;
>  
> +	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
> +
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		if (!filemap_invalidate_trylock_shared(mapping))
>  			return -EAGAIN;
> @@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  
>  	error = 0;
>  	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
> -				   need_uptodate))
> +				   need_uptodate, can_read))
>  		goto unlock;
>  
>  	error = -EAGAIN;
> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
> +	if (!can_read)
>  		goto unlock;
>  
>  	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,


