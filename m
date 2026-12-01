Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160074;
	b=coj28iacD+oA7JZXepYUVGnUd/EZLo4csO82M+tqWWyzyB9doaTAAZLiadEYD+SNDDoE
	 TFRI0U989VUoKJ90AirkklShZZOLa6/ntc14S7NrycpL0U2qPEzM1qrFVNL/umHs3skWw
	 Ap93BKze+iu8kDRrhtdr17aForU58DbWHXXlyWQNpgBt7E0o4nW4aTFYB5me1GSX8hfwQ
	 ZXeBxJ0p/xjzGGLxDi0E9Yjl1PeqZqASSkimnf0PsOUUO0p2N437fkmWlTMbu/01p0onn
	 mZ/JvK65BI/qtHN0nVenVhbkbo+Te8C7g9ahnekiMbqIRsKqncXSH2KFtcBtVpT0R6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160074;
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
	bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
	b=vZOTeLGDD+jUr3tO+G5iCKLhe+uXILMNjyaSh8PiO0/0Fr6XnseeIwWvryNOzijODDXC
	 IVYMiELFW2u/Fv+XlKteidBmb+F3sc5QCA9G9GMqERqbPTmHqG+K1z2wkjvXkQ5ycgzC8
	 Gud6f8l06cQ5tHXstt/iUEkPITH52e4ZKQDRCpm2uClVmtwi8ZH4kGm5VJKLz87tF1shF
	 Uy4Um07RkNPqtzMHUEhCRQl9TaBIuZ/DkcoAx2ZI7o0NGufmPWHn9Zv3xFIoFhvoCt1GI
	 82mwJ+RwROuk5bGNbeebHIbVT17DWXx0Sr7Vat+hcc8tentxIK+NDQyoC9rtWRx9R0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=chLxfQlA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012010.outbound.protection.outlook.com [40.93.195.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9127A606A31A;
	Tue,  1 Dec 2026 21:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9127A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=chLxfQlA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcv571EUS6XfAHGRde2VAGr5vY1cc1HGRLLHkQ9xUzCeEfVzqBKa3tPQVyl3tBwjco0pm8p8uUwTkmgOnijRN1T7Txe/y8C0XjYIIzZr5+lhp/6r+ME9aGsJmCyH0XYRBgYQCcf3OWFbwgQQz6or28S1kBtOb7/NNSsXtMSVg7xeOOaHZBw+F1Ng7Hl3V+8XktiWmYkMGLv+YEjtN2vHgoQUVxsIRYZeVytYDY2ycWlycaS5lubpl97apzFgq7n2hF971jmZKJOMpOFt+TVIGBFCWPUywqk/tQecKp2kdzQYrq0WPE6dqHpIqKZvvDdG2GM6zu8Wk/1fpioIxK6kiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
 b=wlF7w8QxRrUiQDptGV/deZ2WdNsAT21gR67bBzLUJTl8gf5ZiPkIo5XJKh76BYpc7kd6rGg0mGRRz6yVA4Mhq5r6CIEorwiY88Qj0A3z2eOOi5IbrdTsXxVuzz07CTJ/qLNxl9lJneWwNPUDlyOcocW7A4W7oKorzCsQEANs9fV7zCzMXbi3v8anLfTxMARfq+fv8wXJYrPkjPnLn7PzWj9KeGLiqsgRp4DO0gTb9wrvgR/HFQSJqcXMjGBrWmQgpGWhQDjjHsn46Tuq1L+3Yn7owOT8ELjqt39QykQLocn2wpUgt1Yvl9Pki5yrtYdSEeZegjbnv2ew+n/jsXBnzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
 b=chLxfQlAgw4P/2AI46o1ssISLfv8KKxhBixZgoesRvkkTPH+PIIqVt7TPjbgvmWEDpsdp0as8e3qBJGB4EMkSdS+Xjkk4vGFcbm942Avrk+7QVHp9zZSh/I1hN0OfPuo7aQcWUK/G9QeqQocPf1qWW6bN1SBkdSqp65vkHwPUTTV3jdADlTgvP4Bxbp6M5GflAhYY9LihaVA3wlyJjzGJrU2zTN9I6tnDuw1CyfXMTalqZem6qHUyBwXHDOip1H7CfGqwkT7Tx8FG+YfBnyE+0KJ4OiXT3TbIkQoTvABNv0Qog/Kme0eqrR1fJHoQRvD9FLbE8m06qbsB4avsI4teg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by PH7PR12MB6395.namprd12.prod.outlook.com
 (2603:10b6:510:1fd::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:21:08 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:21:08 +0000
Message-ID: <f7afae51-2f4e-4696-8375-e33b5e3825b6@nvidia.com>
Date: Tue, 1 Dec 2026 15:21:05 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: John Hubbard <jhubbard@nvidia.com>, willy@infradead.org, jack@suse.cz
Cc: akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261130181703.836051-1-csoto@nvidia.com>
 <20261201164332.1108544-1-csoto@nvidia.com>
 <423144f4-2673-4289-9bfb-be7cb684a2a7@nvidia.com>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <423144f4-2673-4289-9bfb-be7cb684a2a7@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0283.namprd03.prod.outlook.com
 (2603:10b6:303:b5::18) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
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
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|PH7PR12MB6395:EE_
X-MS-Office365-Filtering-Correlation-Id: e37289ee-eb2c-4aca-3cae-08df4ff103cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261026140227099003|261028144727099003|261022105027099003|4143699003|11063799006|56012099006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	/fo3UFQUGsll1dcs1rceT5D8Mqg24HjpULn2eFxmRv/cMsHLOZuqc6SqGD+X3c1z+Ti5rF7Qux9teEpIfQ0LYAl8ZH7piPSZ6n10KQnLeCTPywnNXazvzm+2g1hfSjyIJaIvPGLRiiM64/Qiadwaz86jMTdt7MGR/v8BaH1iP+RHDs1E9+N3iOnaOW098e/aejgGr4WHmIB1V6i0HAxbRlVYJuptLwWN90LDzJ44R9J+fZADSaAKZgeEglAr/LOjZJYCfkPgJdy2z1wA/zIriWylhHlWfEzu6jwVRIrgXEuc1OIMmTGAuttbPcmgo94OjcIL8MSZL1MbCvnkEDqniJ/CESG8aJEHgM6TX//Kt+5YLbPV8p4FweJznPTmf9AYEFSxSXO8QZ2EcFJ3g4bikCi93wyQgbJ3pGa+XdgcC0RnJ1GbNmwQidwwCJJTfBaXxzrvEhL/Xj529t3dB2E0694DLv04uWriDgBpvt825LPzW9lSU4tyzDRf3oi7QNWmo5NJeUe1v9+Z3ylx/NstZQqkTRgH/Djrb3FTmylkXKhXAZmjq9PRyQh17vZZ1JZUupTjXV3gqFXFXp8IoX92iBFnDkH81eqlb7/KEmOjn41ahe3WVRki4DRURoxfB/2fkSAMDv1g71J662ATSvjmqSjeIsKFqBPsRRup5TQyp90=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261026140227099003)(261028144727099003)(261022105027099003)(4143699003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGZrRWVJUnNxeXVZWHJvZnNld3NpdVpNdnNURXJCemRtQXE2S2M0bWZVb0N5?=
 =?utf-8?B?NUhXSVM0R3VadHBXSEwyY200ekFMQ1h3Z1Fab2cwYnV6bWRlTVJGTjR1QlFP?=
 =?utf-8?B?NDZmWXA5bHFPUkxqb2hoa0wrY3grblBLcFMyemR0L1h0TG12SXp1ZjdURTha?=
 =?utf-8?B?dFVXVmxPT0N3NmMwZEtMZGhnQTVNMXlNSXZHcnQzU09mdVhZRkhMSEREL3Zm?=
 =?utf-8?B?dDlMNEhqd2tLZCtBcXo2aGVCZXpNT1lHQWFFT3duS0dBVmNjbGlKZzIxc1RN?=
 =?utf-8?B?S3YxdUdJM3ZUeVkyaXhoTWNWR2FkTUNwN21jZ01QZFdRNEtaVjgxcFBRSlJF?=
 =?utf-8?B?bStBVUpQOHNOOXhRc3pueTlaSXBCLytrQjZFbUZLYVpNMnllVHRHVGZqZUpT?=
 =?utf-8?B?RGxReWRobVJ0aVZNcG1YbXRMYTlQbFVDZjNYTUxOTmYwQnZwaGVqaEZhZnVQ?=
 =?utf-8?B?UXgxeWdMTGlsU0xmVkMzcEcvN3oza3lFMEUwVHplMEZsOVAvZEMvYnQ4S1Rs?=
 =?utf-8?B?OVB6RjNwZnVrcjR6ZmFta1VkeXdOcEFhQ1RYVTNoak42TEFmVWxqWWM4SDVC?=
 =?utf-8?B?cUQ5QWlkeFI2Yy82MEloQUc3bVJlK25RT25TTXJob0l0dGMvaTFJU3h0akV4?=
 =?utf-8?B?TEZSc1JrYXFocVhESmxRejFyM2FrdGtaemVOZCtwb1dRL1ZjZEljVm9OczRn?=
 =?utf-8?B?K1haL0xaQmVUUFA2Z3BhVHBLem1sQi8vMk9nNjVmWVlvaEdBbmpNc2xQZVUv?=
 =?utf-8?B?YXFnNmpvS3RYbmFIMm43aDdMYzduTlE3K29BUVRWa3NwZTN5cWlWblovblFR?=
 =?utf-8?B?enc1YTdUTGlHTm1UVmY4OHltZ0p2TVBkN2dzSSs1VHEzVmdaSlAwVTV5R3Zt?=
 =?utf-8?B?dUZUVXR3U1hBSWdCMTNsWkRHZ3k1NXF3VkhWd0UvaUprOWZ5V3BEYWh1RzRw?=
 =?utf-8?B?dVRvWko4K29xQStuTEExcnljcmMyNTZlVTNLZ1F6UlZsaVRJaDN0bUF6NTl1?=
 =?utf-8?B?a2s0aXBLb1kwVzZBSGw4Um1VUHIyYmRCdHRRUVdvSmpneFBJeVQreUk4dFVl?=
 =?utf-8?B?RElCVkgzaFYzaXpXdzRvTUtEYXVHYUFoTENGV0hIK2Y5YXNhUEh2SnVGa1lz?=
 =?utf-8?B?QVZJemRXRVRSdTc1OCtNaDBTOE1LNkhoTGFncjZXT0l4VEppbUJwK0JvNmtH?=
 =?utf-8?B?WlVUYXB1dFNwK0xwVzJVMEdWbXdrbU81TmdYLzNIeEV1d3VBbUNCSjZFaEJ3?=
 =?utf-8?B?d2FJTFN5cHhsdG1hYjF3RmtJVnhzTXdTVHdCSC9PL2tpdzNwOXNsR0dPZGtW?=
 =?utf-8?B?eERrZjl5aXQyNFRCSGJma2dQU1RVYU9INmxRNTRsS2JzcmFlTytVOXdJU2Ja?=
 =?utf-8?B?NExJQW5JdU4zemxMRWYzRTUxMDFGMmZzVmo2U0pYQXU3RVBGSDNZSU5ZNXVU?=
 =?utf-8?B?czRwTS9iODVROFVPRnlMNHJaTllSZmJSb1ViUVV1dHE1YnBKbmJ3ZEh2dXU4?=
 =?utf-8?B?S3FSYWNZSldoQnlNRmR6ZFNXWmRpNFo1ejlCWXQvZjN2RXhJRDNnMkRiWGlK?=
 =?utf-8?B?N2hBMWNxVjBxUWJzWEVkSWRESC8xVnlMV01EQXhFeEdXZDh5dlpsTFJVS1Va?=
 =?utf-8?B?SUx0cWl0RUpmTkJ4eWRnQnlRWFdZSzJmeGkyYSs1WXhYcitZdDhibGVXVXo2?=
 =?utf-8?B?RUdSWld6Ly82ZEtPYzZrWFRZcjMzUWd1aTBjWVFFbFVKQ3pWYlJlQllMdm9q?=
 =?utf-8?B?bzlPME4yQzc3cGgzWE11eXRyZWZwM2FqaVU4RGt2SXpJUS9WOW5abUcycFk5?=
 =?utf-8?B?WXJ1dU1HY05iWXNCSXlVQmsxdG5HeDB2YXlzVlhpQ3FCS09tVjNlb1hTanFa?=
 =?utf-8?B?N3pvTFZqbzZ3U3NSRDZBK1VCbUZoMzY0aDFicjZ6TzRTbElPZXE1aGdtaFRw?=
 =?utf-8?B?QTN1c2lTY3dIODNpVTYxOEZDRWdHYVVHODcrS2lnQk1aRU1paFhZbFYwWEdo?=
 =?utf-8?B?L2FwSGRyY0ZPSHlxNUpxc2hiZDM4UGhSZ1IwWVc2ZzMzeDlUSEcyYytRRU1m?=
 =?utf-8?B?OCtmRnpMUjMzeUhETVkxbFdHeWFTSUdTSHVUSHBMSWFMaFNDQnMyOHRseDFq?=
 =?utf-8?B?WDZGV3JWTW1lZ052NWQ3Z1UzOVM1ZXdiNjNkTWpwSWxwclJKNHNYcjJldkhB?=
 =?utf-8?B?THNBMGlyQUVHeWRqMWZFT201c3dVZjltUkJ5REgvMUFKZFBYZzFVRzltSkd0?=
 =?utf-8?B?eUtwSHl3LzNSYTY0QTVQVUVhNmhkb0F3YTR0ZCsrQUhrV1ZPK3ZlRTFJcmlR?=
 =?utf-8?B?eFJXdHlmR2M5ckNRVllPSHU0ZVNRekhESkxPelJxMGRzUHd0ckNLUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e37289ee-eb2c-4aca-3cae-08df4ff103cd
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:21:08.0063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T3UW7gxczIDGgLrHtqYsaiOrz0nodNdHA3oBzq+MupVI4+m0olaZMcdLVEFe4rRQmSb080U9cGLjfVNNKrhOXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6395


On 12/1/26 2:41 PM, John Hubbard wrote:
> On 12/1/26 8:43 AM, Carol L Soto wrote:
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
> Hi Carol,
>
> A tiny admin note: a new version of a Linux kernel patchset should be
> sent as its own, new email, not in reply to anything.
>
> Kernel reviewers expect each new patchset version to start a new set of
> review threads, and so they may overlook a new version if it is buried
> in a previous version's reply threads.
>
> thanks,

Thanks John, will resend soon.

