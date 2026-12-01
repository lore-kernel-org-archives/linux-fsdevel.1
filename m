Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093085;
	b=NDT+W+LLWoT6AyCgYCuZoet3AeCN9kwnozSk+MU8JTlX9ASDrHUel9WpkvctvldwfRx7
	 i7TISuxvGKI23mGJ/HK6W2Uo/HSdFnptGTuVcPycAIMB4ukihIlvyXNU5x+krO6QWp1w/
	 kj1QcXdYchb9TwSQDUhezVkck2ZLPG41+MrhVEUPn9WajVq+XfGyunNtg+B+Yhe+ZuSRh
	 fim5lpGi995QeumTnJHu+XCeq5MNcP6Gdk462VZy1kT6VsouqEliIqko97x7egPBUCxVF
	 im6tPgUYgVzX8hmcchaBy5bZ+LiMGq4l7aTN6EbtAyl2WbBfrZsUx8EOyCaw6t+EJHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093085;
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
	bh=r3WZoQQ/5i4Ot152GydTV5VU6rDT7ATawz5iYDs5x+8=;
	b=rLdZajFeD6eXZbfqyBTuIdGYeYaVRs7WsA64vB46QUCIzUheFRZc/Ecybw9rNPVE6gvA
	 Po/1p4v5A+ejJLDGF+3rt46C3QnS1zMJzfe15Ojd88ts5f3PnldTzrm7gEMtN+MYTtFZu
	 8UAbDDcFTu4xSJKPQRkpCJMDf0x9ORXHBOiHwBq5H2RvK6RCPHgWa84mATVGd9S6U3lpM
	 9yr7WpNPvs2LpwBQ3g59to4wqxG5V5A1YIwpT3IaCMYwP245bIUnrZwne1ox4FvlAN9JQ
	 tnB7a1McjwKfVl68Xe36iH/Yb2QsUnE3TUo+HSWiSBlwCBha/ZYpOUqZt+zpK7HsIXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OOEGie2r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463F7606A31A;
	Tue,  1 Dec 2026 02:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OOEGie2r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gi+g6FPsswcSDJw9/zek0kIdEyFA/7OdshKNN1hP5/NzbanwaZ96DiJne+zicxP3VOTOXq0rInfCN5wbQ82I/9sXwaQewY4qVL3vu8XXweEQ2awD1YV+cr8aRryWC4KCnB+McRrkiVYVF+cqwi1uT2g2DVYmcctf/Rq8Fm/CLRXTrjNHclco2qxl00l49e+15SZY0nRTfkDIr8B0ibptK4Up0l3rvabIpzRz+EZ0zPJrSHNAO+wtb4DSX7pY4B5SlaKedrfXy7WVlkeNrS59bf8jw7ghhMh4BOCAOB2A06ax/VWkvdqqp+8ipbMOPm7wegiL3k2lYsStIVsroYLhfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r3WZoQQ/5i4Ot152GydTV5VU6rDT7ATawz5iYDs5x+8=;
 b=J9ZjnU0c2uFuXWxwzx9jhNaEWMwHWB+BCUuBv73dv2zlBFDiuUeqNq/S+vL9KSBqr7WvwQpXxqdtdh4Gw1VH9rHYV1kbfuL4y9EoSJzitxff9PziDbF53CIfwjCwi2DTwgL86IAtj377b3MCuM64awpu6cGJ9uYqXz0oIp+g4ajTkBczjt7DfpZX088yxM4QNWa7hvRmcR6Ewune39dwBaQkk30fIKX2t1+0ckqcJB2iFYkNIcMF/el9lfV5PeZgs5OzfQ/xPEMupr7h0xjkBGrpJkrgbsWKN9DYY2QJZuswcrjln7rEvRJycc9NB6AiA7grSGtBzZAGkpu62Y4ebQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r3WZoQQ/5i4Ot152GydTV5VU6rDT7ATawz5iYDs5x+8=;
 b=OOEGie2rvIp35pwiMcVdgTMgsWuOVLotV/N2Z+ioOTC72+kbAjLlQug/jAn9Kja0X5phTuktIU8Y6RhUOhmhBowiCVsvuq0Uf0VHHhNiDyKZKhL13727nvDjiOyKXgrBRo8dnwYOFZKDwsUybIUGJbzaJZEwJmC9qfn7P2JEmbe567VWTzRu3Gjq6zroio63UoiH7j0HcLTsVa5pLpki3IeslEWngynjPL1+r3yum2cnhpPJQtbRZkoMXMBn+Zlyw79n1IwHS0Cy+WN3Eo8UO/cZfanVA99FbXi1T8f+9vkTduAEYjj6ft+3sI7pqV7WxoYF1vdLCXJed6riuIHgyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH7PR12MB7113.namprd12.prod.outlook.com (2603:10b6:510:1ec::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 02:44:33 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:44:32 +0000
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
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
Date: Mon, 30 Nov 2026 21:44:30 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <07568198-D562-4FCD-97A9-DDDA85454313@nvidia.com>
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-3-azpijr@gmail.com>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR15CA0062.namprd15.prod.outlook.com
 (2603:10b6:208:237::31) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH7PR12MB7113:EE_
X-MS-Office365-Filtering-Correlation-Id: c827e709-f61c-4dab-ddb9-08df4f550758
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|7416014|23010399003|261028144727099003|261022105027099003|10067099003|4143699003|56012099006|11063799006|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	P5d3+dqDGtyOMbRo4riusQrjQzUppKrCkzpvKmVdbZl0esNEekD4bV/1vf/8KuAOiV8DKVre+Vm/TsG5xuDWOv+HE2QySbZO2K7Tglo7dhWqMcSXRgRqYpB2tKJAg1PYn69tGge+IeA0q4mKRe/zBVk23J+8Guz2z0sPra1k1V7aRH1Yll4sLaOURNWzF7P2kJtkbZJlWdIUednoIzFJ9i1H7jrY1ts7lVqgF1CWUPkp5bbWUZ7OGqF7HhTfa67ITK73s6e4A+L6PZ1sOoLDgznKYdpELAsnR17mfNjZCtYVYHKbRmUFNL9nexhp9A6FcplNj7AVkLqJysYNIaU2taACmCgGMj3VwwVgBUucol4hGac0UDXRTt+6Jda2EOzJQZAThjc6T8YUEocMg9b+ybr84HRAS1wSEujUTK2+yRK4w8jb615A2iF0LoFyF+Bv7q7J8Z70BWH1Mdw9KzGxFzgHQFXrY1hSheYRSpPZOsnCD3f+RQqlUk037pVKcCSamMdGtgf5opTYydtaFeWW2/DGqIrDiqQTKdL0ZIOWCmqjczz28qSDMoCxfNy6ZFv9D/zfRNR6KUkU+JqLCvobYz4kB6B723l5TkGuc22U8742mTXpYbZFJ+PzzwVSPB3GZmRJV2haXS9F3srLRh9jQTH99qlijojxM+DRlSA4TxU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(7416014)(23010399003)(261028144727099003)(261022105027099003)(10067099003)(4143699003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BReGSf768CTpl/5NQ5V7BbbyK43p39qPiBd1V8j9VCvZ/khRfi+e4rIbLik/?=
 =?us-ascii?Q?0MCI3qgAuxXhuVnekGFaFmzkB+DR9a+E8jN3ZrLFVgKgohUrc9u1TigFpz3b?=
 =?us-ascii?Q?aAfC7SqqAoMkqxj4E+vageQKTGilPR9aGEK1TBDUgN5gDRDYBYiGeEOkcOXo?=
 =?us-ascii?Q?NE6tF0tF2K23A2wY2LxFuqQTamAEGGoU3QBc5QpnwucQ8TbX39klD2vqFT1n?=
 =?us-ascii?Q?Go0N9w8VoLfajtpeiZ2D3YdllnTt0igLlLyYIg++KYGIgwAqSgB/LSJtcB5s?=
 =?us-ascii?Q?Sh3ivIoyECZXuZknAfof8D0h+SdvZRu7+KFyi973mI+hV0OJXnLm9nCuj3m/?=
 =?us-ascii?Q?MJ0CRmHLYGrT65uAKSSTVtnVe1zpm7cgNT/kSfm50iE2TQCkrZp5/wgK/rHq?=
 =?us-ascii?Q?rkTQgCwW8eS8B4bWN3/pXKyFxXp1ZcpRjgt8gkZQ+RMoVcKE09rPtam/0rf4?=
 =?us-ascii?Q?KAJ1H/Hwc2tuGwVVR+bRF+GSc12HuxWI5JT96RjabUw37wY9I5RxbAx66AXf?=
 =?us-ascii?Q?OLLkcYv1EOUnID9nkJFouWLNThmUZ5dseuuynli4DMJ0rnTdfZpYtVcUEogg?=
 =?us-ascii?Q?WuctPHdRKjb7XYrdk5iRx5YVCAm13AXUCKgymyUgFtTb8pCZmG5Rg79ropB3?=
 =?us-ascii?Q?GgLsXzGyrzCO7CC1YrIGQ4Tce5Si5AbChzsMAnS0eosceFHb2Y2fLLMzq7mM?=
 =?us-ascii?Q?HxdOlYDejw73JsbWfsmfeTRP5ol5uUsBB0yqOgvtvstv0GGZlImcmfmZwVCG?=
 =?us-ascii?Q?62aP5iErF350ENmw+Rna3dOKLB8WGR6rabpq8lIqeDnMLEPuMqH04685a1Aq?=
 =?us-ascii?Q?ZNmyPbYInp2lvdPnLPBV2uc6bxHnmTPiUKq9kMPp3HuNWvy6BOaQZFv8TRai?=
 =?us-ascii?Q?gdHXW6ANl7EmDy/zEyV/n2fpoC5DlkdOBAbbl0boiMeGiSdyREIGXbmqdEkJ?=
 =?us-ascii?Q?UShAE4zD8GZvQeWK7GvhvRqwkyK+fP2V1ysBqQ8/XkJ42kPujwQ8rnRAGtx2?=
 =?us-ascii?Q?42J+y9Zb+qK6c5xFKif/NWGGzVbz/d0ngdXvb3OhwEmbbIFp2GCqQvnbMdgx?=
 =?us-ascii?Q?ingHnEN27SCkY8wzL2Ocx8eenJZLU3C0UGLGqW3+YKmPKe/aqPCxD3riufSr?=
 =?us-ascii?Q?91MLiCfdAHX53xPwzzV4EuD/tEUwLCOkFcQBJOhG3lT7cYOtQ6WxVIOwZmtb?=
 =?us-ascii?Q?L4TPeM18TvFzzoMQxI0wFlNe10br8bQdOToYIk+qF46orEbIGDtU33aYYK8C?=
 =?us-ascii?Q?S1eM1FyCya0os7WKRNraBA0PPgS2ri2QQMghI5+yzYpxqai+8BuPgUHl4xZ0?=
 =?us-ascii?Q?lKYfXcLH2TyWnIMf6/NlT1u2WJA7A7ptTq4XU5SjWx/Ii8eRp3DYt9/XGeoi?=
 =?us-ascii?Q?/tcRn0eymDqcQMr27yPD9PDaQ+Ie+7pPRCj6+E5lZhpvkFgKYO5Pvq5J4Csm?=
 =?us-ascii?Q?n8e4Zgu8+HSgdzZlBjw+bRhf5hjS7XpR/zTqnX3wKC8MsXAMbyTbLfGPH0g7?=
 =?us-ascii?Q?JHr31U8+wo93hkiiA6Ga/0JMN+F2XRa3CvFi2jO9DIfdfIGFgD+JxI4vbcr9?=
 =?us-ascii?Q?jZxffB2Hze58lML3Crt7JPFeumzHflwep1X3lu18k/Q0jNLMiIIjlVdkffcm?=
 =?us-ascii?Q?EDH97dfzsGMIJSZ9+gOTzE4Zr+dduEwqfV+NBMkiqcViFp54PfqWGuVAHtYY?=
 =?us-ascii?Q?anrp03yUqtSCaYzMx2PjIuMNSKheiL9e9KT81hJeeYCRdoYjWIr9Il+j0Ife?=
 =?us-ascii?Q?e6p4Ud8KlA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c827e709-f61c-4dab-ddb9-08df4f550758
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:44:32.5009
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K7gUDyfaWMsYBcQgEmZ7lyFByXYPJVCbQemU/xhq6dVKL5cc4g16bVsiXKY0JjDf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7113

On 27 Nov 2026, at 4:12, Jose A. Perez de Azpillaga wrote:

> try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
> locked. When there is no PMD table, set_huge_pmd() allocates the
> missing p4d/pud/pmd tables there.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim. For example, memcg reclaim on cgroup v1 waits for writeback
> that may be waiting for the folio lock we hold.
>
> Allocate these page tables in a NOFS scope.
>
> Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_th=
p() on SCAN_PMD_NULL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v2:
> - allocate in a NOFS scope instead of before locking the folio (David)
> - the deposit table is handled in do_set_pmd() now
> - new subject, was "mm/khugepaged: allocate page tables before locking
>   the folio"
>
> v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com
>
>  mm/khugepaged.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
