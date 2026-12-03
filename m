Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327202;
	b=giSrzVp8BdHKF2e8bttaobKg0ZcFOOu02LHTXJj6MHZgXvivB74odsbkzzx6Biitkc9x
	 dJfyic/N6BJuvsEEis2VhwftuE+6/FZsy6C3xm+1hWfyABZaaie536Y+8MAjAO9Ch9axC
	 HLljEb1gurTEIrIN6suaoaRDTH2+88JN8qnxGKtrV/+E5zOdsnHr5JXM2Jgjw7DgxSvcr
	 bx/vWkXHctFKdq87dMemJo/QThH3AIJay8sztKZAdPP94RSXgnEPXMBukXvcbXsO8YgoG
	 dn6Qc0aS8atAYP2tirWBJwizAc6DPcOKwFLoOHNggPOcTAKxR8+28Yac0l+RFDwuniw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327202;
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
	bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
	b=ulscpvdPiSPZK5zljdSvyticR9L0XHu9k3OpEnQZAzYiEvpIoUfVWAJIJt9Tz1OmlkAv
	 jt9M5fQ9uCOdamFpZpLFMWUyuDkhzKcP08iC4bOGjvllxkyagxqu8GCebAu+Qq+EsxKpd
	 CsOaaNMGy9ae5s4crzKfUu0jWPos1P0UgW3SB4FkyIxahClppsUmnLzt4ohqQ9MuUrxaL
	 7JpYyeJp0lT+59qqGAZTfnlfSnKIoNK/LiuC7mLwmANwpXHidrXliZyvZcK2S5L1UEDCo
	 2pZNcSjAV6r0+rgfKFQHYucKHaqdPuSVm7NQ6pygIXux5tPkxI3LFx32zijhZcsYUlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D1JYDl7j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.26
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011026.outbound.protection.outlook.com [52.101.52.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E25606A32D;
	Thu,  3 Dec 2026 19:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D1JYDl7j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HeBH17lCSCL5o5KmvuG6REmpznaMOCdfPypkzDfX0Z4d8Qf/gOXPcVQwouEPnOd8AMW6tZN2+GEZmXKXpdVOhnxzKDUBB4bhFwYQdE16WPXcm0j6/7kgC0WrFgZfE6Nmpodl6yZ+E1lM7yFhwcvz6xoOW9uRFxcM5v736DmEp704f3vcwWKfDBS+n8v/4++FBtZMKw5seBrt8F/esGGXBKw/m37ZBGgp0+nE6xza7qY+WHWIFkaQ0vGwh5FUu02bWSjAJ4ms5w5TrlaUJMcWXgFFETKszqEkahMvfAmIjifzID0gDR2ajzvnB/8Qy5jHAAk/MACdJ/0yg9DoaHeiog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
 b=bAvfnpSOf3yMhlDnSxFbAV0qcWvFRUrvBB/8mLdL7bv+dRsVwSpHbUzWEeChnvZe9Z9sIkE9N9m9AMepViZ7W6NMBTz9rBlVDa2xqwyaMasTBSkwDleJcT+ojMGUD19LooYNVaCx8UUbbS5PyqVUNDIheFC55nfvBoUo290ANvvEXU2a3+7QUKA4Hew0lp2SInvZ+Z2JvkarD+FOChQo8ue30NOK8MLPBRn6Z8XqiN7pFRAPSIZNGs+Aw26puAN7D9ASzzaXxE4KcBQdmgA2otgSKskMPU6GRkcP8EmoKhqGC9O1oNTkHK8GPrvaQrhXON46ItT/ODvWLS2ndF4tfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
 b=D1JYDl7jhkXW2uyuqhbiyrvpEOtllOQz6VqeKOs3+AE/0DKmontxmRHegTYSsGYe1nKB/5in/GnvnoRofJ7Jy3eunMSv4er/0dYtu3W+ieC8I6ixE6ao3EfOZfzRnx385eKfnCs4REjqTkcExVg6SaHY44JIIWik2NmU50JVJtD5kw4HBTfp7c7XA6Q22Do88YJsIfRw4m01PatEGKv56XDaTBm1hNTMCUJ5QMD+zTvZyLYUptIJEki65GeycxA6IAb0/TDQs7QNB++rLQpj1GjQClyGJ5j4zX0gle6Vjq4djmmigpzpHs4Jte7r3DnzpFpMKVAOLiWNhUXeVpOOyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DSAPR12MB473869.namprd12.prod.outlook.com (2603:10b6:8:518::24)
 by CY3PR12MB9579.namprd12.prod.outlook.com (2603:10b6:930:10a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:46:34 +0000
Received: from DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c]) by DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:46:34 +0000
Message-ID: <ef655ef7-0923-4c29-841e-4ddef25e36ad@nvidia.com>
Date: Thu, 3 Dec 2026 13:46:31 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Jan Kara <jack@suse.cz>
Cc: willy@infradead.org, akpm@linux-foundation.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, John Hubbard <jhubbard@nvidia.com>
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0100.namprd03.prod.outlook.com
 (2603:10b6:a03:333::15) To DSAPR12MB473869.namprd12.prod.outlook.com
 (2603:10b6:8:518::24)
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
X-MS-TrafficTypeDiagnostic: DSAPR12MB473869:EE_|CY3PR12MB9579:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bff8a02-fb9d-4cd9-71c6-08df517622a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|261022115727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	f1GQCwa2ByIh/JuY9mTeVCs6LJRPDtudW7YOzn4ubF9oZiVf1M4mtIW4ZyxEXtrvzpfP/6sz7S4papoP4+vHKGytz1D3Q2faVDnmlKw1HmAOQ0CfVVYFAGEXeMpj5t+RXvDuE3a3rKE8fo5n07tzWP3tp5M687RnAQMzgXVDUh+rGzS6FMB+8mlxJ78Uskcz1Dtte3jC4kS+jSScOhsrz43SdroCDQ4oJhnB25aVDgySVJ37I/E0LDXApZ0GiebmmjWKUYmja2WE1qZVDtNpIwCuUdjde7hItdl3DM6KAsROTuvhXY8zj/ClbfL/yJRuTodcYZqDshdbVyjHVL5rPqBbcPsU1MT/HkOI/8G0IUAlu7B9h/fLH/ozYEzLEBcXdP6oqRa6Mq9oKhVFi2/ujTA+qLtJo3LLC5QVjzGM8ShYgRw94BNzEadQGSKMIGt6LVkjZNVyrPDqN6bZsDza0NpnudI5vJ9zrtUmfco9IbcaC9O/UvOE8iF++2nw370/d6FhGtLwAaPzcTs1elFlRyaWa8CLdK/YV4xneXdUJY9UP2yCTrCP6jkW++PuLEmzQBlB3lIirPXi4PMt2Q+I7BF9kl03Pn4KFCnXmZMN/tUvLEA//GQh27Kb2lMArUeyWV7sztXze272Ny1bXKHlaHvkii889wMNvur2EM0xZvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSAPR12MB473869.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022115727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emcySGsvamVtcUpsVzFra3R0dThJV254SnhnQThTVjMwQkM0TXZnUVFsdk4x?=
 =?utf-8?B?dEYwejhRd051QXNqRGF1MUowM3dYbm1tV3hPZmlWd2RJYkNRSGgwcEJjaHRa?=
 =?utf-8?B?bXVSeDFNWnZTMWJOaXIwbk11cS9td0EyVytFUmF0eEJGdmU0bXhhMmxtaysr?=
 =?utf-8?B?RlhTOHZlc1B1RVZUSnZxWWNpWFVRbGFaWVFpaTU0bUNIQ2hmUHFDNDlodjdB?=
 =?utf-8?B?OEUyVC9NMDlIZE9aVVFsdS9YV1dENHJITFJ3ZXFUdmtYSjBRZXh0N2tXbGxJ?=
 =?utf-8?B?Q2dlNEF5VElNaXkrZ1ZrRG9XT1g3QmZiL2ZSOC90SlAwR2w1RnVTdElmdmxh?=
 =?utf-8?B?UU01MGIweUJTZlRDVVU1bXNRZ1RVQ3Q4cjhsSnhJaVVQdmtVK0RZSHhkT2VQ?=
 =?utf-8?B?YkhJeTRQbWhrSTlrc1F5VzlKWmlwei9IeWVLUi9XZTZXaGZ0THNMNmREd1du?=
 =?utf-8?B?bDBuSElkTUt5aHU4bzYzVC9lV1NEL2c0WDI1eE1RcGxSQ2ltMThuRjZCak8x?=
 =?utf-8?B?QnIxeWxiSGU2STlvQ1JicDV3dDBrQUg1RkNTMzN3elRKb3IwWWJiTTNuM0RU?=
 =?utf-8?B?NDFzMmJXbUN4bDdVcUxSZDlYdG9oRzNBc2EwVXRqSS9neFBQZTJhUjM5YW9i?=
 =?utf-8?B?ZytyQzRqNHNDUFE2bFVuMFc0SWhIUjZQYWt6SE80Sm51cEozWWhzbzZoUzRr?=
 =?utf-8?B?NHRZb2l2dU5LVER1TmMzcUdjTm8yQzl2WkthR2RSRElqai9oUlM1Y1VTRmFW?=
 =?utf-8?B?b0ppWmdxZ0lldXNWd21qRElTeGR5eVRjSkhPaWZTa0xDL1RvSWZEMjFrRW1I?=
 =?utf-8?B?ajVjTDZSMWkwVjNQakxoc1IrTjlNU1g1Q2xyMUlReVZ2S1pyT2ZsbzRZUU52?=
 =?utf-8?B?R0E0TnhNU3d3QWttRTRZT0VGTTVOczBiSU00OWVsYVBwRGdmQ1owQ0l6bm5x?=
 =?utf-8?B?NE1NMXNubkNlOEJxdDVYeE9sc08zZEg3NUNEcStPamdyMVRSUUNLYkdIK3I2?=
 =?utf-8?B?TDVaN2w0dHA5cWZoWFVIeXBwYlNaODgrclNScUl3VXp2ajZFYkV0UlZzY21s?=
 =?utf-8?B?NzBkSGVtandoYjYwNi9RWHBVVU9wOEsveGNlNEhSRTJBa3h6WEdHNDQzWThv?=
 =?utf-8?B?OHZxSmwwSHNqZG45czBPN3F0d1dJRFB3UDBOOUhIYmFoSnB1U2Rqa3B5WkZE?=
 =?utf-8?B?NjZxT0I3UnhiTDdWMnp3UDZDdGMwMlRMMnM5WXd0ZXdzdVRoZGkrMVZtMnRJ?=
 =?utf-8?B?aFl2Wnl1STN0N2kzcjRJQmdoMlVac3hOWEdKMUwyWDFSSTNGZ1RGR1o0L05r?=
 =?utf-8?B?dUpicndOajRJNFQyT210WDFPMzlrdEFOUE85b21ZMzdTYVFpUHcydSttcFAy?=
 =?utf-8?B?Zndkb3IxTFVJdXhNK1A1UEZnNFlCWnFaQW1nOCs2RnVTTlhsZWIxVE1DOEtX?=
 =?utf-8?B?em85OW5hL25aS001MVBuZ1A3cmp5TUkyL0RlNmlya1FuZDBrMG84MUlQbmlW?=
 =?utf-8?B?bWZRY3Z5RTdlU1QyYUg4UnBvczEwdzlzYklOOE80NEdMbXQ3VEY5clQxMEV5?=
 =?utf-8?B?NVBEdEl3bkJzZERjdDcvMFhYZmw2aGU2N24xQklmb1hXbllmOEFBWDlOYXpT?=
 =?utf-8?B?dldXbDgvT1lycHZJYklJNnBNejE0ZGovbGNYMkhGSVNsUFFLd1dpTTNkZXF5?=
 =?utf-8?B?aW16WWs4ZU9HV1Z0VHk3YTRyMC9XaWRlaFR6S0hSVlQ1Z1I2SDdRYkF4emxq?=
 =?utf-8?B?QWxFaURjY3ZvRHo0NVpHcWtyaXgwT3Rjd1FSeWxiTnBPc2hBNHZQNU9PMCtY?=
 =?utf-8?B?elBsWkJnQlpYbW4zUmY3VmwyMCsva1ZvVjk4cThpekx2MFoxdmdFYWQ0NWt0?=
 =?utf-8?B?NHVidG1lN2hSQzBWd29GMUU0TzZyNmRwMmFqaGhaWDBlMmxwcCt1ZWpYalRq?=
 =?utf-8?B?TVZPZWhCZS9meW9KZ3NrdDV1cWJRdnJjeHZCQkFob29MaFlBWEdkckdTRjk3?=
 =?utf-8?B?dW81RlI3VEN0aXY1Z2JydXlhdUFHSUdHN25kOW82RmsyS2lDOURwVmdkd1Zq?=
 =?utf-8?B?Umc2Q0EvWks4WHNPUXlRWlR1TTN4K2UrbmRSU1E0VmRWamMzUUFzNVhvTEhZ?=
 =?utf-8?B?aU9QalMrUi9qeEYvSXVBRS9rMzl3ZXl2bVFBWDArY09sVXJoWEN6S1c4ZjFl?=
 =?utf-8?B?Q1gwbi9kNXdlQzRIRFA0MjRPVUJPd0F3dVg3bW1TVHFOakljL2hKS1dPc0wy?=
 =?utf-8?B?VWZlZ1I3NWlNMTdFOEpnSkpWS09HK3kxVnhLM0lyK2wyU1VXY0NOMHVMTTJi?=
 =?utf-8?Q?9tkVx9xTo1UI3Alr3s?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bff8a02-fb9d-4cd9-71c6-08df517622a1
X-MS-Exchange-CrossTenant-AuthSource: DSAPR12MB473869.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:46:34.0361
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MIyuUFFvY5jzupEaDXcMmF3dE60L0HuT9yukhbI+yOtg8zh+MCXIGfGSeG7PCQ6S3nrGXjJDBzGGgrPl/442uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9579


On 12/2/26 6:09 AM, Jan Kara wrote:
> On Tue 01-12-26 13:21:40, Carol L Soto wrote:
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
>>
>> A read of that folio takes the folio lock and checks the blocks in the
>> range that the caller asked for. If one of those blocks is not uptodate,
>> the read calls ->read_folio(), which brings the whole folio uptodate.
>> If, on the other hand, all of those blocks are uptodate, then the read
>> copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
>> 8 KiB request is the first case and a 1280-byte request is the second.
>>
>> A reader whose requests are all in the second case never brings the
>> folio uptodate, so every one of its reads takes the folio lock.
>> Concurrent readers of a small, newly written file therefore end up being
>> serialized on the folio lock.
>>
>> Fix this by making a blocking read bring the folio uptodate in the
>> second case as well. If every block of the folio below EOF is uptodate,
>> the read calls ->read_folio(), as in the first case. The call does not
>> issue any I/O for the blocks below EOF, because they are already
>> uptodate. The filesystem zeroes each block beyond EOF, or reads a block
>> that holds fsverity metadata, and sets PG_uptodate. Every later read
>> then finds PG_uptodate set, so it does not take the folio lock.
>>
>> The read path calls ->read_folio() and does not zero the folio itself,
>> because only the filesystem knows whether a block beyond EOF is zero.
>> The filesystem also keeps an uptodate state for each block, and iomap
>> requires that state to agree with PG_uptodate.
>>
>> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
>> start I/O and wait for it to complete. A ->read_folio() call may do
>> both, so the read path never makes that call for such a read. The fix
>> keeps that rule, so such a read still takes the folio lock, as before.
>>
>> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
>> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
>> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
>> workers each served the file over HTTPS to 16 wrk threads per instance.
>> Each figure is the median of three 90-second runs, in million requests
>> per second:
>>
>>      How the file was created                Before    After
>>      1280-byte write                          1.255    5.417
>>      1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>>      64 KiB write, truncate to 1280 bytes     5.369    4.949
>>
>> In the last two rows, the reads never find a partially uptodate folio,
>> so the fix does not apply.
>>
>> Co-developed-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Carol L Soto <csoto@nvidia.com>
>> ---
>> Changes since v1:
>> - Simplify the EOF-folio completion comment as suggested in review.
>> - Separate the can_read declaration and assignment as suggested in review.
>> - No functional changes; retain the v7.4-rc1 measurements.
>>
>> v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/
>>
>>   mm/filemap.c | 22 +++++++++++++++++++---
>>   1 file changed, 19 insertions(+), 3 deletions(-)
>>
>> diff --git a/mm/filemap.c b/mm/filemap.c
>> index b74bc1e..b0d93a6 100644
>> --- a/mm/filemap.c
>> +++ b/mm/filemap.c
>> @@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>>   
>>   static bool filemap_range_uptodate(struct address_space *mapping,
>>   		loff_t pos, size_t count, struct folio *folio,
>> -		bool need_uptodate)
>> +		bool need_uptodate, bool can_read)
>>   {
>> +	loff_t isize;
>> +
>>   	if (folio_test_uptodate(folio))
>>   		return true;
>>   	/* pipes can't handle partially uptodate pages */
>> @@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>>   	if (pos == 0 && count >= folio_size(folio))
>>   		return false;
>>   
>> +	/*
>> +	 * If all blocks below i_size are uptodate, complete the folio now
>> +	 * so later reads need not take the folio lock.
>> +	 */
>> +	isize = i_size_read(mapping->host);
>> +	if (can_read && isize > folio_pos(folio) &&
>> +	    isize < folio_next_pos(folio) &&
>> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
>> +						  isize - folio_pos(folio)))
>> +		return false;
> Hrm, this is the classical dilema. Do we pay higher cost upfront to reduce
> future costs (folio locking) or do we go as fast as we can for this request
> (current behavior). So I can forsee some heuristics back-and-forth here :)
>
> I can imagine that with e.g. 2M folios there is non-negligible chance some
> of the blocks actually is not uptodate and then this would just add
> pointless scanning of bitmaps / buffer heads on each read.
>
> A more conservative way to fix your particular case would be to just do:
>
> 	uptodate = mapping->a_ops->is_partially_uptodate(folio, pos, count);
> 	if (can_read && uptodate && pos == 0 && isize <= pos + count)
> 		return false;
> 	return uptodate;
>
> This way we don't introduce extra uptodate state scanning but OTOH you
> won't make the folio uptodate unless you read the whole tail part of it in
> one go (which again is less probable with larger folios, but your
> particular benchmark would benefit the same way).
>
> So overall I'm not strongly against this but I'm kind of reluctant with
> this change without a practical case we are optimizing the heuristics for.
> Because it isn't an obvious win in all the cases...
>
> 								Honza
>
Thanks for the suggestion. I implemented and tested the conservative approach, accounting for folio-relative offsets when checking EOF. It retains the nginx benefit: 2.34x higher shared-file throughput on rc5, with controls essentially unchanged. The targeted runtime tests also passed.
I haven’t posted v3 yet, as I’m investigating the write-side alternative suggested from Matthew's review.

Thanks,
Carol

>> @@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
>>   		struct address_space *mapping, size_t count,
>>   		struct folio *folio, bool need_uptodate)
>>   {
>> +	bool can_read;
>>   	int error;
>>   
>> +	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
>> +
>>   	if (iocb->ki_flags & IOCB_NOWAIT) {
>>   		if (!filemap_invalidate_trylock_shared(mapping))
>>   			return -EAGAIN;
>> @@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
>>   
>>   	error = 0;
>>   	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
>> -				   need_uptodate))
>> +				   need_uptodate, can_read))
>>   		goto unlock;
>>   
>>   	error = -EAGAIN;
>> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
>> +	if (!can_read)
>>   		goto unlock;
>>   
>>   	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
>> -- 
>> 2.25.1
>>
