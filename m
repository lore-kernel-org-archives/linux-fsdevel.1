Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798436582;
	b=RpPOnNNIP+Dh9RrqxaLt+s5RFCtzcoMd+V4UdKlgOOuWAq+R39IV4vcQv6qqz7Q595Pl
	 1QVxDktzPUMDlyqZcb1HhYDKFgn3fTwyZwfmv4U3BRSKyH9UXKv/ImbwsemNVc5SIqEup
	 UUJjy/Tima/obHFz9y6klwq/xOv2bfBqJBYc9il8JPvyyc3ZP4Nhbn+UkrhUteVWOzWid
	 yqZo26Nm2aO6FHSDB04bIxkBu/t1jdb/CAKs/lMP9moDeLtxZaQATyQHPIS/+NUhJIL5Y
	 Op3dEKGOG1gwar+RIKmeNUJR5qYItpWzNcpoepGd1MNQBevZfGgOAMYaOHuWHY1lN3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436582;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TMi4wEir9HP2CB/pZ4JMzcDcygVviVnaklYNAOXLivY=;
	b=Go3DgCQJSysjUDXuNA78ykoZSyvRm8/YWoo/AziTD9CQSEFeY9iUc8sljO7zC1i9KRsO
	 Lnf08+WOjLQhBdM6/JX3p3Gkd88O6brt3iTaDKGlTa2ShGl8F/DHkDRDFh5ZKH9h3ALpo
	 gLuT4V7Mh7dx8XWQBbuzHvPuOXtyP6J2WWkCxcvGrxvHRwuE1fMmhMiZJqGT44iwBcxFf
	 C1aHBPVYjzTrusNdYfMYlTdUItwW9QkvPHp4pMTv/2/8zVqu5fIeNIWMctVhiJZ6hBxjq
	 eTakLlOHRC6bnVMQJ4xDQ2+KNHKZ5Cd26k5r/zqIiIwPAQ1FKx13VXejMxUL6rfc3eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ptJMwgfM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.12
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010012.outbound.protection.outlook.com [52.103.73.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CEE606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ptJMwgfM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUkZr46PToYkfVGqaev8oLuf9Goldse4J2BGNHrtBmI0FVh/X3Iy6nXZYxGpwCyVJ7nMm/2VCmlOZ3ssPqiTjnls1XeQbNygGED6NuN5g5OJRhG6zkU7H2zJSC9/6g8ciYPdvq6V5+ppGchpbppqcqkaMwljG/+vU1g/2gWdz8VJlQhzSqjiswLhRxYCnA0Kl1O/Z/IlB/ipwe5qjAkCyqkHI1NZaQqnU0kmNhSs3jcVyM6irfXYmWZFOoekWxuDKZQ6qvc/ve6R7VGlGCyXglsV3dg6KHn8Ri1hqXZ5CJzvjYaOXVrbKdsXDDtlY+acU3ekWWTdUHnraAESRqejag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TMi4wEir9HP2CB/pZ4JMzcDcygVviVnaklYNAOXLivY=;
 b=mrfVOXyGkmdXoaaRAv5AEK6gybcsmaZqbzBrkYwLajDjEk2gxFpD3yOYhq0U12JzIFUIGh96c+As4fnLek43wEr9pmqFWoaEnbwHuF+f8HDfb9eRdOrWH+L5ZumTRLAaJDlLE7gAefq5MHXHvtmBFGZUhQT3pSI3Aa0xaGP5llsZq5Id9ydtqsuBx6SyZF6yM/uE4mxAlaVmikXpMfBkzD4bCxaLdgmckebLA8X6dv9mLvH5FR1dg+tnPS3VdTrnDnabq9yd+pH8/FSeMT4q1m1NhgLdzWYPxkY2t3ZtsAQVQVrYm7n8kTfsWieQ0Px+BCNnncCQZClmtqJTkmNyhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TMi4wEir9HP2CB/pZ4JMzcDcygVviVnaklYNAOXLivY=;
 b=ptJMwgfMMXiCfL9j/ahXEOKbnNMYFd5pL4oOYfwCr40PCTHsSpaCtXHBWmJRRz5RCBSQmYeUbI2UbMXlVAxfppeByGDX5Go2ulw4tcl9rnuRviX1tnVmHmIUxXMypPlJK7NBIdzsxZWfqioikyNc9hrkbLimU1cU2qlErE4psZF5n02p4fgyd+cXFOqW1YbkmY86yFAoSn0B4G1nX8Dxzerjj4EgoV5sb1z8o+WRyNHeWq4r9KYa7R8/EMGrt1TUDNSv9BeuHc7tK3b69Chv/5aLAYAjKcWyVONDY+l/c9xZuQt+A8iJyQxM89npgFXyw8TS/nxz5TbcAs8oP38icw==
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:235::14)
 by SY0P300MB0674.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:283::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 05:42:58 +0000
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3]) by SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3%4]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 05:42:58 +0000
Message-ID:
 <SY7P300MB01988A660966BABE2CFB4F99C122A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Date: Mon, 28 Dec 2026 16:42:54 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: Feature request: Revocation of supervisor-granted open file
 descriptions
From: Heath Luke Sims <sims39@hotmail.com>
To: "viro@zeniv.linux.org.uk" <viro@zeniv.linux.org.uk>,
 "brauner@kernel.org" <brauner@kernel.org>
Cc: "jack@suse.cz" <jack@suse.cz>,
 "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>
References: <SY7P300MB0198C8483E7DA7F33FB629B2C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Content-Language: en-GB
In-Reply-To: <SY7P300MB0198C8483E7DA7F33FB629B2C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0156.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::7) To SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:235::14)
X-Microsoft-Original-Message-ID:
 <3c9f84b6-537c-471a-8e92-7e022f308901@hotmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY7P300MB0198:EE_|SY0P300MB0674:EE_
X-MS-Office365-Filtering-Correlation-Id: 693cac49-01c1-4125-19ea-08df64a56d9d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|37011999003|5072599009|6090799003|41001999006|261223233016899003|51005399006|12121999013|55001999006|24021099003|25010399006|19110799012|8060799015|13031999006|3412199025|26104999009|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MVRkZ2EwRUxDVDllNEtaMkRTUm5xT1pmT1FDMzZBV2IvdzlDQnIxOW9QZDNj?=
 =?utf-8?B?NVh2WUV3N3Z4T3IzK0x0U2hQcEliWHNxN2MrSnB5NzYzdWlnbm9rY1h4MEEx?=
 =?utf-8?B?YzlENjA0TjlSczBWVGxwVnp0UWJ5ZjE1Q1RLaHcvQnBCY2FjK213T2o0SW1p?=
 =?utf-8?B?QnpwU0hzb2N6YTEwQVFYQm9yNlFmMTF1Zk1RdVlDK3N1cEVxTWd5bmYvQVFP?=
 =?utf-8?B?QzRLY0FPTkFHS1kxRlJXamNKb1AvWlFBZTF4Nll5UmNTN3VnYjBVN2xBZnN1?=
 =?utf-8?B?c2FLaXQweFdRV0k1eElIMXJYMzhFcFp0ejZma2oyaTNHWDRqVXVwSWg0VHVR?=
 =?utf-8?B?MmxHL0FDaGY3cUk3Y3cvS0swTThDT296N3JYV1JwVloxVW5MWnR6MHlYaGFX?=
 =?utf-8?B?ZkJKLy9LOWEzUnB1UDRMd0FUdHVscDAzSVA2MEhCMng0TnJCWkwwWXVTM2pX?=
 =?utf-8?B?Vzl0bWZBbUg1WDhEZVJ1WmpVcDBYT1VuZlY0VVBNeXltUHF4bzVoTzZrNEY1?=
 =?utf-8?B?dmxMdGpCRG5TMUFadzNKZkR1NldIMWJFeTIzQldvMlB0YmN2RFR6WEJleSs3?=
 =?utf-8?B?K21Ib1lscGcvQ1lGNm8vOU00b25CUGZDeXl3VTV1SEZUa3NKMkZSMXB2VkdX?=
 =?utf-8?B?N0NaLzZnRTJrWWFuTFhpa3ptWmdoOHcycVhUenNoeDRzaUUrN1dOeTRXTThn?=
 =?utf-8?B?R2lmTVZtdkgwMWROeFhIQ2RrWUlqVVduVmN5RmVCM3JhZjZsVjlPUm0va3FJ?=
 =?utf-8?B?bzZuZWRLOCtla0g0Uk5tekEvVFptcmRaN25XRmhxbGFwMDRUSUVrTDdMc2lo?=
 =?utf-8?B?ODJUYkx6MUx3WVh2QnFiRDRRdnBhb1NWRkRNb0U0VUt1MEk5Qy9UZjJ0Q1Vj?=
 =?utf-8?B?VTE5MXVyTDhYZFNVNk5kQTFPeDRwNGxObHhZU2FidXZ2Rm5meTJuRHpicENt?=
 =?utf-8?B?MlhZQ2tkNGltMmphYXRjdlVRNVczdy96SEUvbzZQdjdLQ05SNkNod3BKaVE2?=
 =?utf-8?B?dTIrNEhnZG92VVB1QW9DakdwVDIrWlJsWnpUVDlpUUk2ZWhqVFdWNkVoejgr?=
 =?utf-8?B?WWgyN0JQY0FEaFpYUXpXQjA4aFAxSkNvOENMTmV1b1lTSURKTWVIay9FYklq?=
 =?utf-8?B?TEFIckRPT3VHNTMrZFJXYUNQbk9tZ2ZQN2JaNXpraGh1RFVqSlpQcnU2QXE1?=
 =?utf-8?B?VSs4RmVnRGNYQThMSHNVdVF5disyRko1cEc0a2JWQURyR3RRaDd0TmNuSzZ5?=
 =?utf-8?B?L0xxc3V1KzdWZU9Qa2RzWXRFNC90c2htM2wyZWVROUUraTA0N21kQksyclFG?=
 =?utf-8?B?UDNSWWdYUzdpVDFQYTg4MDlBOVRSOExrSk1SYTJ2MzQyK3pQUFlhb0hTTjlU?=
 =?utf-8?B?YnAwU09wczRPYitDNDhqc2lESjRlaHRIWCszRm1xZFZQV29XOElXcC9NbEtU?=
 =?utf-8?B?UFBWeWJWbWN0UmUxNlBsaGcvOFh4V2UrcytUQ2dUMFpWTW9PemI3VkhHT0ZQ?=
 =?utf-8?Q?OeLRYv5XnmnSxYDXfrm3JE51meY?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M3N0eFVKOXJnL2tOekpDcXRBemp4VVh1aGlxZlVPaEVjSEU1N1pqWlNNTnY2?=
 =?utf-8?B?dGU4UjRBOWorcW9jRk5hMXRlRGNvTWxKUzdFN2c4QkNOWGFGbHBGQUE5b0gz?=
 =?utf-8?B?MHhmTWtmNklFbDdEeDZQZ2g0NStIRFFSenl1dzdPcEtjbGNpWnE4QkhxOHYr?=
 =?utf-8?B?ZGxVNXBoNzJyYzFiODh2Tmh3Y2xISnhsUUVNamR4cnJrZVlUMDNTTGJBd09B?=
 =?utf-8?B?MDh3blJLdnBJVFhnMGhSMWMrakNocitFdm53MHlwdnFCYTJ4bDV3dU11Wlds?=
 =?utf-8?B?bDM4ZkZURDhzQXdDZUtvNDZKTk01enIvMjg4QkZiZHFQcFZRRHBCSkwvbkZL?=
 =?utf-8?B?aFFadVN3QzZyaTBldzhONDI3cURQUWcvbWU5VmpwRmNHVDUxRWlKcExuT2tm?=
 =?utf-8?B?YW9NS2pCcDdzQ0lQeGw3T1Q0NFdaTXBTVHVYc2MybmdPUmhWQTE1Y3VCVXo5?=
 =?utf-8?B?L0l5bkNobnBzUCt0QmczM0hITkd2MzJXVVV1UEFDWTNkTU9NaFd0L2xZekNT?=
 =?utf-8?B?cTFpNGlWR3dEd2daU0JxeUVHejRwRG12eUQ0TDBCdE5GMlpqaUFaREUzTmFH?=
 =?utf-8?B?UUdselg1MmZKL211L0w0VEc5K0dhMlJNY1Y2NldlRzFXM3g4VjR0U1RmMWM1?=
 =?utf-8?B?M0ZTM1d1bWFmSDdSZnIzV0hLd0NobnVJaHBSNHVtd2ZOZXZnbmZ4NHloOStv?=
 =?utf-8?B?alEwemRCZlhZcVU0ZlFtSExqT0JuZzM0ZHlDSEVLUlc1K0JTNld6dnZqeEdL?=
 =?utf-8?B?V1luWVdvb2VzRkF6TW8zTStqdHFtTTQ4c3EyRXZJZXAyMnhpbVdxZEUxNDZS?=
 =?utf-8?B?VmYyTTM5ZDdxUVZORUQzYlk3d3JUdjJGUW4yN1JIaVUxcnJLM2xRcFhYM0xM?=
 =?utf-8?B?VDdCSFEwcHZESmZLZUxKb21MRGw1bGtpQmNrN0dqeTlSa05KYnpaeHRBRjFW?=
 =?utf-8?B?SDFzaW9xZG1OU1p3d2x3YTBPY1owMzFTcjhUeDhYOERQdW1NZGY5bVQ3bG90?=
 =?utf-8?B?ZFZDM2tsVmhIdU1QNFRuQTIrOU9Lbmw5R1JRbWNGckRNcnd2QzNwTDR3VVhl?=
 =?utf-8?B?OGlpS0JmN25sU2FwVlRlY0N5TVNTcWpBV3dtVWJUR2p1dTVvLzFXVW9YWUZo?=
 =?utf-8?B?VGl6RFkyWlNZTzdZdHNHNVJNWlIvQkNwSHl4dmprcmxWSzhiZGFRZ01wOVFP?=
 =?utf-8?B?aE1LeWJOWXdpUXRybUdkelZTSTh4Tnc2MkFvUWR6VEU1VzVhNTVyVHNqUTZi?=
 =?utf-8?B?dkhsRi9TWENUMkM5VUtZaWwwcFBIbGVISGZIV045MTlsdDNmUHNJa1VPc0Nr?=
 =?utf-8?B?dlEwa0ZwNVN2MHBXNTdYTWZMMTZvdVhCSFlkUi9CSU9CazJEMVBoYkRSNE0y?=
 =?utf-8?B?ZGlOMlcwZGl5MUZaZFE2a2JWaE9WU1pNVmMvdDB2SlNlQzlxWTBVYWc1WEti?=
 =?utf-8?B?YTQxS2xjMHdxL2tvRCszTGpDNVZGSU9HenNGcE4xT1pPdS9tZ0RVYXd6NmtU?=
 =?utf-8?B?Mm9XaEVIa3hnNzQ5OVZ0MlVtUHV3RFJVaWg5MU5wWlZYNWZnVEVNT29UcjA1?=
 =?utf-8?B?VnZvd1E4ZDF3LytGd1ZSemRPMXhKazE3RFRwWnlaanZ5S2h4VEJVaG9MeHht?=
 =?utf-8?B?dlgzQjZZT1BBVEYwMzdoNzNIeE5Sc202QkVyV2h4clVrbVpWTkVhRXkwbkpJ?=
 =?utf-8?B?YVR2MXdRU05pWEl2VGRxdXg1M0oxOFA0RlozUnVNV1E5SlRlV21ER3pnaU5C?=
 =?utf-8?B?OVMvK2lxUHloenVyMzh0WXUybnRQWjA0ZzVMaGg2azFRbVpINTV0NldZVnBM?=
 =?utf-8?B?cnJXaTZMZkQ3NXhmYUVjSS9aYlhIak5GSjYvQnB5YUsxc3dBbnNSOElTdkh5?=
 =?utf-8?Q?6gD/37277Og2r?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 693cac49-01c1-4125-19ea-08df64a56d9d
X-MS-Exchange-CrossTenant-AuthSource: SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 05:42:58.4939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0674

Following further architectural investigation, I've determined that my 
project no longer requires open-file-description revocation because an 
alternative architecture satisfies my current requirements.

As such, I am withdrawing my request. However, others may have use cases 
for OFD revocation.

Thank you,

Heath Sims


On 22/12/2026 13:55, Heath Sims wrote:
> Hello,
>
> I'm researching a new Linux package format with mandatory application sandboxing. One requirement is the ability for a supervisor to withdraw access to a resource previously granted to an application through a file descriptor.
>
> Existing mechanisms appear insufficient for this purpose:
>
> - Landlock does not retroactively restrict previously opened files.
> - F_SEAL_WRITE fails if writable shared mappings exist.
> - F_SEAL_FUTURE_WRITE permits existing writable mappings to continue modifying the file.
> - close_range operates on the caller's descriptor table.
> - Terminating a process does not revoke descriptors duplicated into other processes.
>
> I understand that previous revoke/frevoke proposals encountered difficulties involving concurrent I/O, polling and memory mappings.
>
> Rather than general pathname-based revocation, I would be interested in a narrower, opt-in mechanism with these properties:
>
> 1. A supervisor can designate an open file description as revocable before granting it to another process.
> 2. Revocation affects all duplicates of that description, including those transferred through SCM_RIGHTS or inherited through fork, without transferring revocation authority to the recipient.
> 3. Revocation has defined completion semantics, ensuring that outstanding synchronous and asynchronous operations can no longer modify the protected resource once revocation is complete.
> 4. Unsupported file types can be excluded where safe revocation semantics cannot be provided.
>
> The intention is to prevent future access, not to recover information already disclosed to an application.
>
> Would this narrower approach be worth considering for application sandboxing and permission withdrawal?
>
> I use AI assistance during my research, coding and preparation of technical reports. The requirements are based on kernel source, documentation and previous mailing-list discussions. Native Linux runtime validation of my sandboxing design is still pending.
>
>
> Thank you,
>
> Heath Sims
