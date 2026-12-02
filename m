Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223848;
	b=URGIYs/rnaarKqoWpza3UmyzD+R0qw0juAQZKnv1ZdcXUTW9OUVZZyQShgfdlMSOMIHl
	 YlbtEXhsgQw+/YvHmjW7kipEYCRrtq9JwU5SAH/TdSoCpBP2IlJfP7OZoINtnlvklnr4s
	 ur8n8fGb/PVWGDyCAUIuvX/K2kCNXwuTSFygiEMKf/+LivtldC5F5K7MCPHOBRxRrlrfy
	 RLucIPVNqM2ZihpeIJVUtC3XpRpXVK7omS8/8M+LkUd9XaiWkwsuQohX2qKt1l5x7qF4k
	 wXmbkr7Z1rtR+0o8WfxqLsjhYLkTR58Jsk8LA71sKg5lEX7exjPiCgJxHonHHSuNU0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223848;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
	b=dpY4oVLLPmt+H4ZDzRUwQHl1ALZwhOn9YaMF64Hr0G1YuJzxbs8hJR6dWLTKY/FxgLlL
	 yKFmI8H9dvuyOKcaBtRRZPbah1k0gj/dj9FCmWYSJ9R2Ftu6UUi/xgWrNjPzCOKb3mQfj
	 J6FifkotWFPJct4jxeJC0DUXgQATr1t83E8GA/ircVK6j81tqIqEhXBw986ZEvz6BAYrd
	 g5CxtTK9x33vvtWyfwfy7crMKPhGAnBfuv1TOYzHfn3cFdIbcn5hl5H7bxGelZm8pj0TD
	 4How9Tcg+bzQx3U5M7piwIHYgGBpo0bckKy7qEpDwvXkhHMA7Os5MIjhDBlorUk5YYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NRiByvYY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.26
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010026.outbound.protection.outlook.com [52.101.85.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35AE606A31A;
	Wed,  2 Dec 2026 15:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NRiByvYY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m+wSFaOXIEfbqqN1PZzJrooh7ICDs9g1h1vBMmOFQpRmpRfAdW8l2gpRM55GtgBZ45Oif8EJHWZAkN7U/9zzqL0Qd+9/hGsOFovfO4TI3e59bLsPOnOCHLWElROzv0ZTZMIzioK1cP/1IFWHSlO3CQZvPlgZecTI+33KfvPSyxuxcgIbziAsZMOOWjkOlVAon6CGL4G0JQJZlYyGR54TlOWSaFD3pLIcUTTh9kbnlQ0C7E8x5Uonni5TVpXCm20NAU6oh3xeh37gB3YCdC3zan198gWSH1DUxKlnRzfIclIjBO/Ywr8LTf4dicPK1hKlWsWsq3L+YezwbxelYrwqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
 b=g75OjPvs6K2SZPP6tQs8HACR/VxcC7fQk+iQHEKQ5/Qv4IptCHH+cw2j0O8Thi0x6Rbt+Fy6dI3VWksGiJLbOBBel2rP96Ky8+etvXICofsfBy3HJu0rXGFcw8FpEUxMmfXrTMbChW66Lk2HlMXpyUhCw6tT1hWLKtE+YguzsCGm2usLYDRd8SSd5gYPHgWkwz9SPd3kohWMHhJZVEoKoYUpE1XuytAQ3Tv2Tq76V+njd+RBOIoBV6WMWJ4wFXm/nbW2Z+LaibBc2Xxk98v8g0c5lFC5Pi/mOQjYSvOBU3uLdHm8h5Ijl3GIdfyby+KDWQ1kEzzq1N7Rui2XL7IUuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
 b=NRiByvYYNI1XRbJmFlDd9+36+wVFQBpLggAKdfjAqlCGdHhSG16e39KRIrGa00ssEzJ4wAff/m8diUrty66/kla3OMWTfBzuMBr+ctpkPwNsFfs1V1APPJ2ZbFWmonY6i87go11rOguFOHBNlTu/6a2ijzLtgUITB5auSsWAprPw4zmuVUsNjoAB6LlXosRm5PzUy0mxmtGvWoqAyIDzz6GJV44U6CMUTen6DiaPtoLXEuxpWJNimpNagkEXYMNvYxhzJrmUqIRuYOLZD0L2f/H2dal6iU5CSluhMcFKJk6j9tOsEyhfOnKjHfAPJJ+rTMOavDtGwZFoKVn3xLrzlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LV0PR12MB427133.namprd12.prod.outlook.com (2603:10b6:408:608::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:04:02 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:04:02 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 10:03:59 -0500
Message-Id: <DNAC7KC3R1HQ.3SAT54TD49G0W@nvidia.com>
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
Cc: <stable@vger.kernel.org>
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>, <willy@infradead.org>, <jack@suse.cz>,
 <david@kernel.org>, <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 <hannes@cmpxchg.org>, <jlayton@kernel.org>, <brauner@kernel.org>,
 <tz2294@columbia.edu>, <ritesh.list@gmail.com>,
 <chentaotao@didiglobal.com>, <bigeasy@linutronix.de>, <liam@infradead.org>,
 <vbabka@kernel.org>, <rppt@kernel.org>, <mhocko@suse.com>,
 <apopple@nvidia.com>, <byungchul@sk.com>, <gourry@gourry.net>,
 <joshua.hahnjy@gmail.com>, <matthew.brost@intel.com>,
 <ying.huang@linux.alibaba.com>, <clrkwllms@kernel.org>,
 <rostedt@goodmis.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <kas@kernel.org>, <riel@surriel.com>, <shakeel.butt@linux.dev>,
 <kernel-team@meta.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
X-ClientProxiedBy: YQZPR01CA0154.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::13) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LV0PR12MB427133:EE_
X-MS-Office365-Filtering-Correlation-Id: c8216546-6484-41dd-1612-08df5085801f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|18002099003|261009223027099003|921020|22082099003|56012099006|10067099003|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	qLWn7nwJNK2AoousVrenbyyotOT0DB2x3eXOj1He0iUMItmVjEexUbBv+hsGAB88JPCA2Om2bphOIJ67w+6zzL70qV7XclNNX2wT3KODwxqe9XpkGzIyhWbE33t+3zW0MjqdqSXgJ4J+WVDoVPCMLsjIzC50gRhdVqhoMVMmUuljyvb+R9iYdBLXW9yjCx0KCX9mP5KdoIEx33V9JT3cCD4NlBrnNxqmPuIML6ocUXHjYMOGLyrfY8tQnuXIXoNvLuAQceMBGLeIiJ/g0ieAgCURnD/8msmCCILnaV63CvXVrWfhsVMmmEXkKbRjoYOgCbSF7pWaC6ZuYkDE5nesi2rO9IEHc11iyz+rijJv6aDCAg+su9ccaP3f8K0G/cUHu0CckN53lBDpzIdW7aYZwm1rWDsoXAJbnxl6J1Gi4Sb0WzAi8xOjsNrg5gsN36WaCgohQ5P6zt9jH1M8kBdHXcpXMqECtBqq6KO+eY6GoUh6ny4oQ6U1MXqLNWocL+kPco3ZcAAP0/yl7OSxW/TJtgQsPasJxXoXv1HIBZiC4odtAibBuTql8EdB3awH7/MGKyjBAoeUh9yX7Ys0pAztMeUuEd9kHX5LaDxYX/SYPcqOijeOSqEHgxXSxkLc8DeCF/yZ2IYrwtg7DShxGYvNVxYacxEamHtkmoPTiw5xqNBna62UOxREiVvEJPAdprqOL2yfGfb8Cxhgh6jAfaIMVw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(921020)(22082099003)(56012099006)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGc3R09EWWRVUFFPUG5RcThyWG9ZSEdHZDA2YnJ5OElCczJ5R1YxbU1VZnFy?=
 =?utf-8?B?c2x0a05mZzlUNmxKVExaL0k5Wlg0MWxsSXBDTkhtU1RNWGR2ZW5yLytTakU3?=
 =?utf-8?B?bXpqL2tUdWNiS2xETU1BdXVUd1RnYzRQd1pQWWllUzQ1UGFkRzMxZUJBYXpM?=
 =?utf-8?B?Q2JGcUdPZWIyVmhkdzR4bVY1WWxlMUFnYXdOOUJpT2VBWG51Tm9BL0hqQkZ2?=
 =?utf-8?B?YSt5ejFaRldGR05uc0pFNmc3aTZVaVB1MDFyQ1d2cE9PdjVQd1lGdXZ1NzJl?=
 =?utf-8?B?clQzMGtCeGkvSGhGbk8ybjM1Z3FvUHk2ZktuRGVoZDlQMVJueERJdWRqS3hl?=
 =?utf-8?B?OTRScFVQUFNtS1RKamhCRjdreG9jNHpKaDlXY3VuUXQ5RnN2Z0VLY2w4U0lu?=
 =?utf-8?B?eEVkSDlHMmFva3ZyRFNyTHp4TktqZXdPQklldjJqWENJbk1qWUVkL3oxcVZ1?=
 =?utf-8?B?dGdBSGkvcGwreGd4OXFJTEZDelRQanAxOHJEZ1RHMS9xSmVJdWNUMXdyR1pS?=
 =?utf-8?B?d0VGWER4T0l4OU1DSFZpZWtkQXR2bVo1ODJra0t1N2RMeTg1MGFxUCtNb0Iz?=
 =?utf-8?B?bU1RRmdQSlFnTWRuNng2NjhJRGdTUHQ0L1lpMy94UmdzUk9QNWNIS2thTk1Q?=
 =?utf-8?B?UGpOaHJqeXNzUHhycWw0MFBhQTliZFptZFFLM2xmeTlUZUMyd2Q4QllocHJY?=
 =?utf-8?B?NG94Qzc0ZE1jaTVaa1U4dGo0cmdQMndzTmw0T0pUdGdIVjEwbFlGL0ZOd0pP?=
 =?utf-8?B?K1FHM0xMdFJrZmQycVJiY09WYzQwR3N3OXJCcnRDTkRtSVR3R21kMUhIakVo?=
 =?utf-8?B?NjJYNDNINDM1dTlkQ0tzeGFWRkdvUkdoOEEvcDY2by8vclYrWHZJY005RWx1?=
 =?utf-8?B?Z01oRk95Zjhpd0dKYkFUbCtyNHVnZWo2bXNTTGptSUJCMTM1NE9IRWIrTlpU?=
 =?utf-8?B?NndhWWQ1UjVBY2tJanF3cFE0NVIvN1dFZzlyT3Z3VTlwd1hTbkdOQnZmMjRV?=
 =?utf-8?B?ZHh3QmZKZFpCSEFSRVVjMm0yU0s4c0l6dTc2cmNQeVp2K1Jid3FwYzE0YVgw?=
 =?utf-8?B?WEdxc3NHUXlxWFdUWExPWW4relZlRzJnVVlaMjdNM2k5QkZDL0ZXVUlTdWlV?=
 =?utf-8?B?RTVMNy9MUlBaY1Z6eS9meHYzc1lBdHZqWjZJL1N6MHNVN1ZJaDdYSDNFMnRz?=
 =?utf-8?B?Ri92azhtVWsyODhyUWY1MWNwSFhWWDYwNXFJWldDMVpweTdzTVlNRmlERVRq?=
 =?utf-8?B?aloyckUzcUNNVk5PemlLT2N6OUVNVlZYV21mUEpWWVRFaExYZzhVM29yUmRl?=
 =?utf-8?B?TEF6WkVTY0YzaUFrY3JLbVU4RnBmWkwzZmEzQ0pYZ0ZZT3djYU42OVRTZG9l?=
 =?utf-8?B?cHZBZ1l2TFpFVklMcjgvcnArSndtYTRsaE5Vb3RhaW5HdmFaUWw0Y2VGa3Vp?=
 =?utf-8?B?OTFweGJHV3o3WVYzbkp0TFlGaUFMMUQ0U3dXQ29LNHNOaGJCVEdaaUJOTnRK?=
 =?utf-8?B?eGNZTVB2L3ZUek5VV3lONEJ0VE1INzk0ZFVYS3JXQnpUMDg1L0piZHpuaTJi?=
 =?utf-8?B?eFVGdkloaENsNkU3a0NLMnhFS2tJYm9ycFlIVzFVaU4yTG1sTFdQT05MSUxM?=
 =?utf-8?B?RXhVTlBtdFVSL0hiUTV0TnB1TWdHZ3NtOGFQUzlpRyt5akFNL0JoZk1Wa3pu?=
 =?utf-8?B?anQ0eWtBYUtlenZBYS9tR1pMQzNJZXovYU84S3JkMmVYdjZtdHlmUjVzOHdK?=
 =?utf-8?B?dXZnU3NXdXBDeDRyalB3S1B1cHlGNjZ6dFZPLzhwL0k4TUp3WWRCOW8rS09R?=
 =?utf-8?B?aTFwK3d1RVprRFo3ZzY3YkdmbGJtYWZncCtxNkpaOEhKd0tYdWgrNVZqcDBa?=
 =?utf-8?B?M2VZbTkxZXVpZFlEVXFYc2gzZ011ZkhKUWYrd2FpdHJEcnQyR3VDV1JLVU5y?=
 =?utf-8?B?RU9TUk5zSm15L3FMTFdFMDMwZ3RZRVBEeFVVNE80dHA1bmdTaEU4YVkyVy9w?=
 =?utf-8?B?UXF5QndFaU1jNkhBMUgxaHNNZTBYUlYvQW1YSGw5SGJrODhNeEpCSXJZaFU2?=
 =?utf-8?B?U3MwQUpVcTBwUW5HMnA1dXFVNi9iUHZtOUkvUHZnMFRiSUV4eS9MYnNNa0py?=
 =?utf-8?B?dGw3WWRSN1JrZWErTWRLeG1PL1VOTGg2Y1RCekJXVG9ZQUxzSlRGamJYOVIr?=
 =?utf-8?B?RVU0dGtqVHZvQVIrRU1IMjdtZlUwYmRpbDRoUmFDN2xwMmZmMGx0d0tIMHZW?=
 =?utf-8?B?YldtU2dzbThXdGZlOC81cTBJK0t3N1JsOGFtOG1HTCtoSmlqQ3JNcFY2SjRo?=
 =?utf-8?Q?4kZig2zYS+HqrD4/5b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8216546-6484-41dd-1612-08df5085801f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:04:02.1678
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RFTUZ482oBSQty4A77WpfPSUdRm6wmuJ2KuN4Vpp0koyz9Mkhva1CWXgYSaETSVl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB427133

On Wed Dec 2, 2026 at 9:24 AM EST, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
>
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
>
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)

Makes sense to me. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

>
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_spa=
ce *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind *=
/
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);
> =20
>  	if (folio_test_swapcache(folio))
>  		__swap_cache_replace_folio(ci, folio, newfolio);

This "test then set" pattern fills the most of
__folio_migrate_mapping(), I wonder if we can do that in bulk in a
follow-up cleanup.


--=20
Best Regards,
Yan, Zi

