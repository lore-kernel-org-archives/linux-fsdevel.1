Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318938;
	b=nz0RObSd9y/wWil4Z+/XvK9anY5n7otbCYmJ+VKqwH9A+DYISOjgur8EzD0H3wSjCqoD
	 eT8K0673aDBsLqpT3CuAo7TTGtzKSRDy28FNGNquM40hazqCldUUdFmE/UG4zXriIY448
	 l+LtxfhVx/N7AVIl36zVzboWTAUEDQtL55CZv2qbGHFkj88N+pMS9YskYgGRedmp2Hyw9
	 fY7CLdXpIU9MUBmaebdYZVSUoS+mJxyN3tmNYqKajPnzCUP12xwy3z9vfkTkPYkSX5NwZ
	 w2hOMhqVh7ObKuOIGMXLx91B3kZWY74CKSa+zksgUavFyXglXJT3XzRv0iGzAhCFdFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
	b=iwDUxF1rhPZp2aEi/PW68sFvdEACRuoUqIL6aNRasAuJjmzczPsUelr478Hf1279rpsP
	 7C2vhsIBT2uSBpPIY4/ewysenE9hat1KkJpIH7DJ6NYcDWnEC96kUcenC4S7xIQUD/f0c
	 uCW0Dx9ibar8E8ZOPntDY6uzhu4Ui6cSXhL+vUvY0xAmLdNbphnsF+vUKK7TKn4ENTan9
	 XjAGIiUEJ4gVzVOnipMcax6mzFBk7Z7BqU5OjAjqPd7MSz0KyTnthRjPeoQQnMPZUIpA1
	 588frrzX2VRAwtGIn+KDxYlluUXSyhiKNe0QzJxZlhXmeJAY9Yfk7UzA6pm7efNqFZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Bq6wClIF;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="gX/tVCD7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897DE606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 07:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Bq6wClIF;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=gX/tVCD7
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797318938; x=1828854938;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
  b=Bq6wClIF1AlxbXD/qO8A73TKaj0YnX2ElPR2AxqsygPy+r2qUNgoXoi2
   yzrnoswZFtSHKsrHqLV3fZlD43qkLHMcDq01bNnMup+nSYl5lSJ7TbtLj
   5oE/0dRYRN86iLxMJpJsRjIFwqCYDXkYeMaUKp/y09S0wd2cLv2H4NgRV
   /W1pIwkmB7mh6SFcvqSff4z9E0ag4Sh5Dadj6TPD4pbi/+4qD95KKjEO4
   fnQDGN/G6W0aNSVo4Ea+CgGEQmOys3TYlcu/MbuRrSoBAwDh/O1ab37Aj
   1BEIHc8sBl0UhYJMey0He0Pe3rsElXg3CN9aLTGXWLilPFdeAtuNf3Is4
   Q==;
X-CSE-ConnectionGUID: D/1sZDieQ16th01nwQA9uw==
X-CSE-MsgGUID: QBZmPZqfQoO9AxfKEv4nKQ==
X-IronPort-AV: E=Sophos;i="6.29,102,1794844800"; 
   d="scan'208";a="163352631"
Received: from mail-westus2azon11012069.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.69])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 15:15:31 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fdkh6WYKXgedS8IvPCfYH2H9iGVzsAL5hR6segKdP306f/M0r5vpyPVI0Bz2r8uNOd7lm1S3/jbf+xmpjrwSMbhIdXPYpQbna64fCi8dU6fFTfAczNBM9l8KaSTOcHB6F4cnvpEM1hET6fkp4EoQ6KxkavXRiQL3qSzgNM+yNFWKetTCke3PCQpabAH+D/EmwqqWWXlTy8yKaL/jInj2NQnwE0GXx4r4pOZPO0ARArhdM0qRVF2DEqiezrryir48i1ZGI9CvqsVVkseNNEYtCXUqRjzmnveROpazcqddmp6rFcwk6PvyaHb4u/EZFoWtneDsXWB9ULjBcNScXjOjAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=kFnfH2bfX94lO2EY44hi3aVc4UrpOZEd8hcRkw+ushGxFK8qbRP4QNsV5vKC3GYpv4G5bMefKDPRXgCnAd1MjQLReu8iEbZIlUhFFtpeV3qfzbNLuI9vIcrKQW4WHdM0XhJd2KKf8oovHSvRYrxckedRsFJeofL9SmwDUZ9uhHaQq04e0vpinpDJAdDxU0TuoUFMA1sFPa9QAKIYpV/3lpnDoKBIGlH5+HaO6hobGeFtkhpcNE63lMKAoGqVt9Kqpgj5p3xRxmmepdybvDNbTJkGqMbd9XeVDjwf/u+2YR1yfzB+0r7HD6Aha4jDmgIRevijUzKv+k0RBInofV/Hjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=gX/tVCD7ORE/siGEieyoC6rAQyC8gu/bu3f3ay+S6l8HAadP1DVZM7utH1bTfrIqb4PqH8o0iNKLN0msZwcjYTJ4nKByeDPv8CozUDij70MHTI31Ssid5rYqZb87HfariWtP/hrWK72owSkfX8yGv4sFMpRJ//SvS8HEpo3VwRs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CO6PR04MB7620.namprd04.prod.outlook.com (2603:10b6:303:ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 07:15:29 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:15:29 +0000
Message-ID: <8a1fbd53-9e04-4523-a57e-df5c240457e9@wdc.com>
Date: Tue, 15 Dec 2026 08:15:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] zonefs: show explicit-open option in
 zonefs_show_options()
To: Damien Le Moal <dlemoal@kernel.org>, linux-fsdevel@vger.kernel.org
References: <20261215055953.218215-1-dlemoal@kernel.org>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261215055953.218215-1-dlemoal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0440.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::19) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CO6PR04MB7620:EE_
X-MS-Office365-Filtering-Correlation-Id: c75134bb-d067-4210-d037-08df5a7b32f0
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|10070799003|19092799006|22082099003|18002099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	8XNLSUjgFlQlwREFdGIikHRR9LGBbEvEnrOhY+3ZPbpLQfoMW11IdnDI9+cscgutGQWdQfqRrqoHpV2D0z93Hsmi1XduJQZLoChzZyW9aC7UBP4+c4vnWowSy6k5awRPz+FIZLtDYJPDkg8ICJNydvryBSVN6BO40f9nTO/tbtcNq0uFL4FIPxrWY1Qtq/ovzQLrk+wv4Cu5iLKpdd+ITqbt/TXvh/m5UqKplwEU1v2g1QPnXumtZ0WxzCWAos0hsTTvNerRrAjolLSWcQOED1nVenBhzzVAtyxvZ7wF3mqL0ZyWGYZ81LCibdxRRlH9wVSDJd0ezCwgTBoQGSO1Ho53Ui70oA8rNsmtK9oMuptiyKR6O2dyLy99OD7wEWSKpBoIvqzC5HBigAFsCujCIG2fS5vE0d4HdDdQBZeSy2/5D7Uii1Q+o0rjQA+mPeMxCBueSpouemiyxw44Z3DWhYl5cwMZDGziCvjLoV3kpyEfP6d/qxMBIRoIym0+I6lsphMuCsWXJ+YBHnECLOR0YL6eWHVEAdeGwUqKiFSw3eAWFWucAUNWe8lJamXLp+lXGvAs2Idx15V/PS2vOyEnKlZsSwFx+4G6VFtQnmojJuoSxTbCiIQwLkLMpSETKHtFl1FiGUwEtlvKP3YsekietNySctakjboatzmTqNjrX1I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TUIvd1dzOWJrTFBUMUlLOWdzbDBubnhIdC9ROHRsY3FWOTlMU0lJOXg5c2E5?=
 =?utf-8?B?dHdSVnYyYnB3RDVyS29CUWcweFRxVFVYeTB0L0l0blNoUEM2UEcxVW1jazQx?=
 =?utf-8?B?d3lUdmFnbmc0UWxyb2xXTEFTeVg5dDg5bWVNaDRDRHc1M3UyaXlTNWY1WllY?=
 =?utf-8?B?Q0NLbkZUYkNYRUNOUHZUSnhqRXFiN3g0eUVTUkpiSlFnUVg4WWxEZzFtQW1Q?=
 =?utf-8?B?WGE1WlRuNyt6dXNkajNFb0ZDYXN2b1FBNFVhOGVTTCs1cEMxYzQ5blJwNWRF?=
 =?utf-8?B?Y1QwMVBrd2kvQlVQLzNkQW9NUkxhR2MzMWlDVWRYUHYyNFl4UE5RaXRSM1BQ?=
 =?utf-8?B?SzVEQVpnakFFLzN2enFmRmVFalpwY3o4TXI5VFc2V3czWFNwVEd3V092Ny90?=
 =?utf-8?B?bDlPYWJKZUh1Mmtlc1o0anYzQXEzU0FTUHhrc3dINWRROUh1eWlJb2VkUnFV?=
 =?utf-8?B?QVlXeWQ5QU1IMmpzVWZrZkpOMk1IVFR6S1pXVzRDZ0VaVVpic1ZEc2w4elN1?=
 =?utf-8?B?U2JKYkFUUmkvT2tsZ0lsd0VlMURCWTUvbUp5RVVON0dLRi9nWnlLbDd2VGM3?=
 =?utf-8?B?cmZDTlVRdXY3eVZIR3g4aVNSVXZhSGlCdldVRmhpSFZSR3E1NzBoRjRuUm5T?=
 =?utf-8?B?WU1DMmtTM3VMRVNWcU1GSjA5dy8xQmRNaW5VdVFVdUt3OXRMMDRkUWcyekxL?=
 =?utf-8?B?RVRIZVg4d3Vld3hsVDRWSFQvWmE0TnAvcDVGa3Ayc3ROcFEyZkphWGZEdHRv?=
 =?utf-8?B?VGliNnhzcWRoYVhjMnh5MC8vd3dqV2JVNEpaZVVKUEpvdk82NGZKb212cnBU?=
 =?utf-8?B?Mk03QzJHVFRxRWF6V2FvM2lxMFRCNXJxUzJIdVhlTlhPOWxuRUQ5RFY3NzdH?=
 =?utf-8?B?WW5QRHJmdFhjMlBnaEJTNnF6R2tWWi91ZGx0YjlCdmFGa2ZaWEdzSDhUcnhj?=
 =?utf-8?B?aHdJekQ5Z2Mza1I2clRkMXE5R2VMMDY3T0xrckx0YmZvakdYbXFPa3RMRXU1?=
 =?utf-8?B?M3k2dlFIcmJyRkRwYUlQMWhhZGRpKzNpTGhXUXk5WGhBRHZoRGpVTlJiNGFQ?=
 =?utf-8?B?RDVTYTlsbXA2RDlGc1NDbVUvbkZybXhsL0ZlN2lCYXBQYXpNN1ZnKzVvYi9H?=
 =?utf-8?B?R1pOTjVjRE5zRTkzTDZIU05IeVNqb0JkWEtYS2xlOFBPMkMxWXVRdEhXM0F4?=
 =?utf-8?B?cWFKY1hyL3REN3V3S3h0c2NleXUwYk9XaUppU044cXlEUmpxRGQwSGZYUHV3?=
 =?utf-8?B?ZjNqMStoMFI0THY0LzlUM0g5QUx5OXdGb3dNOEVuVyt1cHY2anhjbFM1c3hP?=
 =?utf-8?B?Rll0OW5uODQwc05NZ0ZadGpheElLMEx3NU03MjFEcm1HNGtIMzN2b0JTMFFW?=
 =?utf-8?B?NXVxMzVXU3JJam1NajdFc2ZCWS9YWmdoQU0xZXk1YWVyTVpvWmpqbWtzY1pC?=
 =?utf-8?B?WUdlTjg2WVZ1SnkrZFBqelFQK3pVVzVBT0d3SXB5ZVZEbkRlWnFjeUpDNWdL?=
 =?utf-8?B?QjQ0bmllMEI0dFZIaDRRa2ZQek13UGdOekEwUXRkSFo2bWt6dUFnZGlxbjFn?=
 =?utf-8?B?enpMSjI2Njh0aUVtbEU4RHZibUJyVmxTOHpicW81OUFmR09KZmErRVUxcDE4?=
 =?utf-8?B?d211Q1Q1RktkeTZoaHQwMUp3bDJETjJISm54eVNpTEhiQXFCUHVGMTJSSWti?=
 =?utf-8?B?TWM4b3BudVJJN3NaVG5WaTN5ZDUxdk4zbHVSYjAzNGo3cDQzWlJxL24xeUtO?=
 =?utf-8?B?Vys4QkwwQWI5aUxUVDdhNnhZeXJGby9pYTNycmdXRWZzLzg3QWpFTStIU3ZO?=
 =?utf-8?B?U1dTcG1ZRnV3eFNtTDR3eXpQRE1xakd4K09FSW5KcUdEWmhQYm0rYlNHMVor?=
 =?utf-8?B?a2g5VnZ1UzJpaDJlMXhWWEt3N0IzbTl4WXhaaTByY1VKM3N6QU81elhyb2dQ?=
 =?utf-8?B?ZFRlMmM0MktQS1FIR0JNY2FoR09QeVZ0SVNyQ1F4eDFWUGlrTnFmbXB3UDFM?=
 =?utf-8?B?WDJjMTRSQytxdDNWa0J4SDVNMWFYL29tUUpVVjMrMlB5QW9GamFPdUJ0WEMv?=
 =?utf-8?B?SzdCbXlPUUt5a3dyTi82aXV1OFY1Z2xYT1A4U29lK2FuSHZkMm9UVjJlVmRX?=
 =?utf-8?B?WHJlaDduaXV5amtWYlE1d2cwNTZhV2MwdFZ5T1JQOU5VWFRpem8vZ3JhcE5X?=
 =?utf-8?B?VE1sMTc2bmhKZ0VRemQ1ZVEwN0JpSy91SXRRSjVWY3FjMkFrUEV2K3ZCd3lO?=
 =?utf-8?B?c0FZR29tWTdNa3FBNEg1YjZrRExsbE92akpKSWJSMmtIUjFkaEpDOVoxbXhu?=
 =?utf-8?B?c29jaEhsRWdEQ2x0MWRoQUJMS0c0VCtzd0RxNFBXbEgvdzZxc0RwT2lMWkhS?=
 =?utf-8?Q?VqBJd0mfGOXkBH5IXe25HRYYRXpnBDchr3OH4f09SU/D9?=
X-MS-Exchange-AntiSpam-MessageData-1: MwpphVsNorB7Tg/kqJlHqhDEBflIYmAz3Fw=
X-Exchange-RoutingPolicyChecked:
	bsLu3YNzjUtsKKcgg03rfJ74tXnZ+oZEH18vqGRSj8SlwVBuiSTUPUgecM9P5H3Gw/tCYf3lRZWUeq1uF3HP25LlCl1Y7fOQBcjQhLdY6zoCgedginmghGoPJzCslIi55PIhlnW3F+BJiGXuckyME1VQ9IMSggdweQdEQtH9EbUBl8zw0ka6ak5chbC1gi7d3JwmbGqJOyuglEq4CA0KZx5/9eUn/eSLA2978VzVcdLrlxigY8gkEF1iIDXldYaoXeTtpF2CgSULAbJ5065DDjXD36Fvm4ggghxaDqChziv2r+gp2+aAIvGewBjXuag28MSmPmelaqbe/F0QPGH+RA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yT/98335yjXz1bA9bIumjh0i6WLGeNMAp5PVzrmmcE+Rl19FC5oowTBBaF+vGaFbjh0YjDj6JQMOObPrmQ28Qncee2k7HG4r6vCIQq7cRiBRn5mkjeHcCx5Q4j4L3Kc08tjdHVe7wv9hGmeSqxib6dFWyQ6PRunmGRcdqJJrNqjmrTQDXgUA1TkglO/GS57eZMv+2LDD9tZc3lu2sY1Bfjt5r8F7xunqeJzwHVdzENlPn5jQoT26JIvUOQhtqVN/Ibd7P9WlGvMNmKEDylMziQOqPmjKVMHN1488W4rmu5i7WePK+lsphPoNsVpNVZIRw7IIIinQmav78BgthxSoehit6z137D4BjtgVkbpWxKlqfgLefmqLshkDh34SaD55WUGYHAZTG0FjbGh9pQ0qMsxh8MO+WoZGdmHJiDobfyvz4y7uFPi8vAhtNiHFIoNKCb6CvmK+LCuNI4RkAnqPlfCrNCVo+Je2UB1HG+4qJXZWfzgMfaTSEsCj3cOAE+s9dr3TswQBGQnWqkBwSGvV82jVLfgklDAezR5wtlimrZSob5fbJmU8WwZmoiXXEV6ntrnRbQEmnBRk/CVmS8pO1Xn2HZQvYGhF8C1LfxkOwGlFX2dxq5Z83LLCnzs+ZP58
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c75134bb-d067-4210-d037-08df5a7b32f0
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:15:29.4276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B5o2MZLs6QnU/3ZnWcauCAjDtulJ2psQZYUIdLYpexx+LE6ObjQgwqe0TjjkvT13kHTj/Izymga76vvitfYrjY9UeIxCS3dldAnibm2V3fQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR04MB7620

Looks good,

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

