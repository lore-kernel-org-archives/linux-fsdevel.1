Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065034;
	b=Us3gwDaGxFNpJXYfFuAOiJQoAigF4zwe2yeK46pDxDy7q/bQvQYW1ba7XcIpF2eJL15a
	 oD3OA2wDscaKqGEEYOeo9ugIb37uN+tsSUdhvirVXhB4ua+Kznn/RAbqtb9+9Tn73RORs
	 yzDn68KURIp+U76Ib3d1SCFG0qlTRkx6wZzz31cpo72xrbmFB/u3Om8LAX98ZMiVnUeL9
	 Lv+3OCCfoeJrWqoVC4NzjvJgxp5jQmeim0Kcfo047aA3z9ZhI6NbH9kh08IUtOx3InJqA
	 836yH3oKZ5wSylD9lgRpFV7c40ekg20guXa2QVqF/uWK90+cTWk+hXjVR0efZIWLFdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065034;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
	b=RxDArPlng7eUgIT3wkEsIyNM4fEXlv9FidTqQVmeE4wZGiqSaZp9vEuqFRWvfhZ1QeH4
	 J4c1E6CyS8vu4MxAF2k1XwK5kps0BGo6XeIqXvDmi7ssCE/6XsRZEmHjEZ4r1Xvsl66lr
	 C8QJPBaE3ooANqm/qCPmaTE3m3xlbyRh+2smXHg0bFQdLSYCYvqc8MNca8DEtlNsiELJG
	 AzxKxwnknmcUfXoUO/ZaRN8f65q0jlyxhW1mZUZmh6dmLmiw2iGY/0VGJ76BXWJQ5hunh
	 tFPKh4V0GlfZesZ/UXNJs7/WFq1EKFt/hjr3epKs7o9XOQgkD2b6JZo20gtQ29U8g/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=coeG3mZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.129
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022129.outbound.protection.outlook.com [40.107.193.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDCB606A31C;
	Mon, 30 Nov 2026 18:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDCB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=coeG3mZT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6HPXtiPUOcAHvjx/EKM/m+vtabr/lrqAc+TKukJ27gN/hrUKAMq29NJg7vKBDnHSDi97mQaaBjPsvP8KYr5nUA1edl72G6s16hI9JoMr6Y5gh0bDcNVlEMRHzLj1k1tzitazmYPJIKYM9t0uEEa4htr8UPS11635mCsKe019Q3vg0M3F5rJ3W5oJl4CkUbpMYLFSJ/cgUleB8nkIzty6dZITAa4EcMhWYaIcA35YzP504JfqBX4ZkGHRtDhGkIHjxukV5Gv/jZYmqGijKNZHHl/t5jAA9/RqBDl6EK+ZEz6jeu0J7ibSytN/b/P++eP07XvBUmTyQOX5r1NNFm/eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
 b=MWCyf83L4QBJLv24Vbx20/nvRGSwHrHRgd3Qbp0ds5B8GMj2y5Gh/c7EVW28v3mK9cK+qPjeb6ATpBJXh8LsD12NkAAu71ARCncUjlMEALcuCt4vDL2dx3lYSKnEYvUJJcICCaeQf1rtNsvbreWFtyzzg4cfhrVNA8yLG2yYd0Ov3o81k9PWGrxtpoueQgTEchRS1L8GDe2z2+PladWcLPqsFE0D7HIrtm8Jc3FPjwl5Y8U3T8Kac6FvqcDL4PtnRGnKawt0B5UlUrVFx/iXK3yXQZ/zpPuVjg0BvydPlynTEzzcOmaY6L+mTGylHG0gUFspEO449YIAx+IAvRJbQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
 b=coeG3mZTo77pMUY3PIWHfjY58XYbunTYK4yO4PArZfMbmZtRtma1w4geP7rY/rWV750q4uh5Oe+qo/Bsn8DiONoX30k1hqTYIHc8GxtbTUqngiHVoP56qesPobBDD3kj/65qm65q+HtS4J5Mk1AyqS4m4AE8yn0EJvQipNY0ibtdErVMvaWccHCUw6A17XpdIUoB6r3Aq9Mbf2JJrUeFuvvdQO0gSPABwC+ss2v4FdsnrqjnKjPH2fS1N2kyC/i918wgim8wydpILSQEBCX+OwyVY2i+jEQ1D6A/a3Lxc1TIec0fsfEcJ7WpDr3Zc0b6H5Iit78m7yx5JFKGfZJCww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB447994.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:10e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:57:10 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:57:10 +0000
Message-ID: <e2238131-dc9f-4799-a853-f43cc00bf37f@efficios.com>
Date: Mon, 30 Nov 2026 13:57:09 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] sched/mmcid: Give no concurrency ID to user workers
To: Thomas Gleixner <tglx@kernel.org>, peterz@infradead.org
Cc: linux-kernel@vger.kernel.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org,
 shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com,
 xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
 <87y0abqp5f.ffs@fw13>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <87y0abqp5f.ffs@fw13>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0366.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::11) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB447994:EE_
X-MS-Office365-Filtering-Correlation-Id: 6611b959-e8fa-4c17-6383-08df4f13bccf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	6+RRfSiLQ5ZueCAOKE9MBVtL2GfgVqxa40qt1TKaz0tZrofqtEgUTmvNojHFdyL/mno5t4qnyqvaLi27FWANrLBNudwDtkTts4pP2Pph0weOopT7G2jxGYR5dG6TXxRibn5Qq8m4Cap4ATGbPv44LNo9jyJFJKupc8sSCDjD/ieJnMNWu0rNVioYKZNlIKpDlaTDI0bh9q1rravkiDU+1ctvgPnTq0T6ehUrEP+r/MA8kBH+tPOguxpEt2nCi3BNZXcpncdiJrfUp7uY1WQIw4hTKBJBhDxmf72uVtcQVH8hvsDaSL8FWT0J8RZ5YyHd2fNxOSBT6wHYnpUJ3MQUQn8g0CNVOmhhBQVdcgwLGdZXPW+615MUc29KCRQqKoRAsl59Gm2L9WS19Y99zVDKC6pu3T5n0BYmoN7gF/Y/BklO8Ugy3iNhReHMjZjP0oDJ4RVHHiV9etCuMWXpLucOBV4z9v5B3FJ05wKjMDVV61UI0zqPjYFGxesmHpCQTWBcmolFuOoczBAcGjEEzsve4T/gDyNNYAxCXz13Zwtrdj8vgQowCUv4tCoIrV13tcOn/eiiUafR2VWLDUrhQProNsT+Y+W4+zIO35W3TRLyKCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTJqa1lBQTU0RHRndXR6WVRWNEVGd0U1MGdEMWx5dFNwNjZYQ1hodWpjeE1J?=
 =?utf-8?B?V3J4TUtvTktsa3lGd0ZaMkpqOFh2SXA3RVpCUXVXaENKTDZORmtuc3NwemlB?=
 =?utf-8?B?dXRRZmo4Wk5JRURtRXFVVmpHS3VpdXdWME8vWW1jbjNGQWE5S3lxQW5BbkpZ?=
 =?utf-8?B?UkF4ZXpjdkUrdndWazEwOW43c3NJTkhZbklrSThYOFAzK3FxY1NwNHpqRmlv?=
 =?utf-8?B?M3ZtU21TT1BqYm54WFdWUDBMejJYZ1dnVlkra0R2VjZJelVjRFhBVHJyZXg1?=
 =?utf-8?B?MXd3Y25Ic2RRMUhCdjRHa2xqZXhUYUhWMEpXS0g2OGxZUGxqQ3F6bzgrRkFC?=
 =?utf-8?B?US9QcStYNHh0aWpwVlV1SWhTZ1dqZ2tlMWFISVJ0Vk96OTNMWFBoSmE1L2Nk?=
 =?utf-8?B?VXBqdDJ6SHNVaGM3cFNiTEp0OXF0dDk0aUgxTU9teGZRcExuaVF4MnZwSmhh?=
 =?utf-8?B?TCtGTnJNVTVtL2x4RDlPUVJVaWRsYzcxQXJrMGl2eGxCUnFPTG9EamM1NFhU?=
 =?utf-8?B?RmFZZU1MSkpPNHQ0a2t0TXdUYXdKYUJ6OGJYVkk0Q2xpaWhQdjZGdGIySEE5?=
 =?utf-8?B?M21JL1R2elBjeFQyRzIxbU9iUXc1L2FkZnJnb2NLMDkxbU1wVlJXNFRWamNi?=
 =?utf-8?B?Q0ZQYVlNa01wK2F5OEdqK3NpRWNhUU1reDVYMzB2a1JUaXFYcmZYd0ozVi9G?=
 =?utf-8?B?NHM1MXhnYUpaRkpCZFdUY3BwdHVYRzczeGpmUWdQclhtdVpaSG9mSkFmODNy?=
 =?utf-8?B?KzJEZjk2ME12NmlMczZLOWdMNjdBRURvWXV0d1lpU25VQzhLUWErS0xMVzJw?=
 =?utf-8?B?NmJ1RFhieS9vQVRZWVNLYUs1ZnVkRUhhRE9sS3lwTEoweU5VWWxkcC9QbHBs?=
 =?utf-8?B?TXAvRmgyYjhpaEdtQ1VwcnViamxURGR2dWI4RUxLekwxSGRXQ3YxQ1dZaDdl?=
 =?utf-8?B?eVR3YlpsUVNpYWVycDlVcXAySFU1WjBHdmdEb09PUmVmSCtPaWVRNExZUzRo?=
 =?utf-8?B?eGZvUi9PenFvWVgvMHJBMFJTa1l0eURvT2NITEQyMXJ0Yk9HQ2ZCTDlQVER5?=
 =?utf-8?B?RzRyU1o0Z0VzRllRU2pVZU1CdmVJWE5EMk5QQmQ3N0hCcTBVRG5ISHNMdlg4?=
 =?utf-8?B?ZXByRWsvZU4yUlNkRHRSMTZnMVBoaS8vWXF5VkdXZ05aYThHcHhKMURkbmcv?=
 =?utf-8?B?cHVaeG0rSFc2MUwwYWwyQkpqSUUyWURJcWRjUjlXbGUwU0ZPTit6RnVOVjZI?=
 =?utf-8?B?cWk2VEpXNXBTaCtvdnVwTGJVUExJcXIreWdSQjhQVm5PQUU1QzZaaWhseVVV?=
 =?utf-8?B?K2xJSHFvVkRMSll3ZmVwMXY5cWtRWFBKOGY4VlpRbHBTL2dGOFNFdWw2WkFh?=
 =?utf-8?B?OVlKbnFOWlAzbEZXTmNmN2tCcjdSNngwaTR3VGdCSWFIUUx1am9qZFhsTXRO?=
 =?utf-8?B?dkpqV1llbkZYa09YeWhEQjBONUthQTNoS1h1emtIcUdVcldMSlpYcEZlUUxE?=
 =?utf-8?B?cUk2ZzBKYVBXU1VqU2tBNUx1TGdJVEZPejlUQ3BmN0tuM0lmbXFuMEhhUVJV?=
 =?utf-8?B?SG9VNjZNbGtiUlhxT002cmJPZHRjbE5YYzlSZGRHL2xwaWRzb1ZuNGRYNGM3?=
 =?utf-8?B?NnhJMnBuTHF2UG51VldRZ2hOdlpsd2trNUw0U25zVS9XMGhLejRqTDhzYkdU?=
 =?utf-8?B?WTZhVW50R2FnTUJhT09pSUdjc2l1M2V5YnErTWxlVVhwbWRQc3JuL3BPdkRm?=
 =?utf-8?B?SmRMQzEvUU4yZ0VjWDRlNGVQTTRYWkpIU25Gb1JYYkVBcDV6N052TlBDUE9J?=
 =?utf-8?B?M0lUeC9lSFJRL1NQZTcxK3ZqUTVJd2RoOGlMKy93VFRpaGdMQ3diZngyRTdC?=
 =?utf-8?B?MnVNUmpLQnlxL2lqdjhCUHlkbEJhTWJhZkMwYUx4YndoVlBTa2RDc05Ta1Bk?=
 =?utf-8?B?d0lXcmdpUVZnQmhoU2p1REkzWm9xWldtV0lOcHBPQ3JjaEgybHd4Q2lUVERt?=
 =?utf-8?B?bTZsd1V6Y296eFRJWWNYUVF6VjQ4M3Y2NG1jQ29oRTZUR1hRVG0rd3BDMnl6?=
 =?utf-8?B?MWhZdXUyRmtseFl3d01RMjJ1Nno3K1BaYXFJSklDRmlhM0JCaEkreUFPckFG?=
 =?utf-8?B?a0hMeVl6cFo1S2Z5cDhvRWhjbFBQWmxIZXdHWlFCVS83ZTZUZzdjN1dwbnls?=
 =?utf-8?B?UnVlK1FBWjhEbW9mbWtDZWVUajBDUERSc2haUTd0cFRVaGVXZ3UzODBPeVBq?=
 =?utf-8?B?am5Kakl3VGdPSzNqWWFaVE1VNTVydUxjOEpCRXc2NlNTM2hOdzM4TEJ1eVc1?=
 =?utf-8?B?a3JNZHAyZ2NFM25tRm5OcXNjYlVvRUpkUlZzaG9SOVRDMEVtSVNtQk9sazMr?=
 =?utf-8?Q?Z8Q0Y/xyhb7cSPgTh+LbrDByl1+wy5ChzBrhc?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6611b959-e8fa-4c17-6383-08df4f13bccf
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:57:10.1590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nnp5F7lt9UMnoWeoDHbycGzPK78d6Xv+q8JsEEO1b4fetGCoKzxgobimPr6jib7fYVoyxgZWgjWuYD2QtFnwEZvZoeZoO+qiglAIb3SCxdQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB447994

On 2026-11-29 16:54, Thomas Gleixner wrote:
> That's not a fix. That's an optimization and has zero impact on
> correctness.

I agree. I will drop the Fixes: tag and the Cc: stable.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
