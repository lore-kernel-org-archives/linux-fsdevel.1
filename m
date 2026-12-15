Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359664;
	b=kDwHueP22a5YsuRR+4hXbUh/WVSSUQiARedme9m3FZJLO1ezqqNoGH50dxJNMgXEepCe
	 TId9hL3EsopH0mxn9Rrg0p9QsnEBBt4XscANj6oKvW0Qh9hg2gb1fQu1tARHn4QWEup1T
	 2leHVvnH7B4SRg+ZIBxbShQ/iLXuIXkNFjgkYMp0Md07GNltCXf+PEDSK5VuFw1/qae2O
	 AY88Kzgx+VerWZZOva71+nck9+eujZOCsVClQ24Cl359ljbWUaRT01nBkRiG+ls6OMk3g
	 I+XsP6kyi+uVjUSvT9OyYAtmcKydcZIAXIGdqahtzcwMctJ5lqBgaCAjEqAHL/ZjR6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359664;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=b16rsuUGMyEPTkVASBG2hkRyEyh6s0968yPW6Dlc84g=;
	b=XrPAJSetU1t/PLCghD0Z+coQwigdiJhF82uZC/AE69BFUGX4Pj7djNWou4Z4rOLrHzUG
	 i/02XqqFWyzxK1jYVoNHpgl3G62ucEQdmfVYdh43MAedfIGXdbGTE5BnlotQe+cVCm5TU
	 0noI6AHucITxB62xrQtEW42sPwG27STSEi6sbpD+WvU3+RA6IdlnADOHjfyCpZpJ0jxtH
	 YOYBQLTdot7d+nKwcs4cI3SLF2J8+wd2rYRVD9ek4VasciktBHSbZhRmzohIoMsyyOIET
	 kZpQiu59S9JfGuQ42Ywh6EYpUR3d32t8c9b7CnYINssgokcdnO3TBmn7fez51IXDsvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b="o/kGfevk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.121
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022121.outbound.protection.outlook.com [40.107.200.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383D3606A69C;
	Tue, 15 Dec 2026 18:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383D3606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=o/kGfevk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oIwwJFA3Athhu0c9LCNrKotcO3D14t7ElMWWkbVt2EhY2pyt48lNyVdJzylcVrrIePpSzWSD5ID28VqgcDYHhBII2LITcsN1OoKJo0yoiE/3iWFWKIK9RBOJ/oMcUihkPgCG5O51qu982OiedpWvDzz7J//tHzi1Kkfh1+8M5/fo5BnIvnRgkKHT39OPf8YMi0qz2Tw6QILgGjagAGr0AL1DIBpsc047c61/4rEzkMhBVOlQnEeYmgSm2WSiTp1en0IT1WQ/AfKjCEoXaKivTL6ycDvF37PqFl1n+V0Orr5Rya1fNVIuwx4jKeMd6r4exBgSsQrHxP7tSJqKFagY4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b16rsuUGMyEPTkVASBG2hkRyEyh6s0968yPW6Dlc84g=;
 b=wnsfntfOR7NzwFtikc2O/T7X7VaDCOFj5SufmjxOrEIoo5g7fIhQ0Ylw86Q24hlbjwN5xe5Kn97PV13ejXJ1+ZVQnecJnMKzLHSpcACucqgOWs25b1jXtHhQhafT7kVfdAct56IEOWBOnIjM5CWsiyWm6qKrH+lmpHYQOvkHiFcyayxWSL7NeFYu50VCgJnuE0/+HClBilT6yaJjA2OriXMLyv5Hu0V50hMvHXcXMpBVI7o5RO/ST+LoTqXPWRGiRMCudx4plTg8WB4pm5TpOWjcxM2mb+nuvSHnc6rEh2jLVmK7SM0QT3dHxvDRdyqe+38r1DOu48DfhpIijoCq8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b16rsuUGMyEPTkVASBG2hkRyEyh6s0968yPW6Dlc84g=;
 b=o/kGfevkO27b4oMuTNR9Og2jLeu/QM3T4VxdVDl9QhazH8x3fuYQE4pA8Eip3hYmlSj1tr6Di7uyGAJ9bpUMCyYbDiJM2nrsU9PQwYXNsfvtIFHtPtvzDb0f43jzT7PJQ0qww/n/+s4uk5Ief7KxURRh4tuaOrCkaurXuhIZCZ1VEU6ggNMYmHayXaZXMeBsgu1x9RYst2HveQVVRxD3wX+rku131WKHRLSmBo1QHR4GDc718iacLKAaM4eLs2SliDQs9dNNGxJ32jfY+xvga3JRHx41q4HYcdawF9DYUemXPSWG1wwekXuLIw232uaCll4CeOCJ2cDnUBOXXNR1Fw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by DM3PPFC410516CC.namprd22.prod.outlook.com (2603:10b6:f:fc00::e47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 15 Dec
 2026 18:34:19 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:34:19 +0000
From: John Day <jday@21sw.us>
To: stable@vger.kernel.org
Cc: majortomtosourcecontrol@gmail.com,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Josef Bacik <jbacik@fb.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Sasha Levin <sashal@kernel.org>,
	Julian Sun <sunjunchao@bytedance.com>
Subject: [PATCH 6.12.y 2/2] fs: avoid repeated scans in evict_inodes()
Date: Tue, 15 Dec 2026 10:34:06 -0800
Message-ID: <20261215183406.4039478-3-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215183406.4039478-1-jday@21sw.us>
References: <20261215183406.4039478-1-jday@21sw.us>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BL1P223CA0005.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:208:2c4::10) To SA1PR22MB4335.namprd22.prod.outlook.com
 (2603:10b6:806:386::16)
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
X-MS-TrafficTypeDiagnostic: SA1PR22MB4335:EE_|DM3PPFC410516CC:EE_
X-MS-Office365-Filtering-Correlation-Id: 77e51f93-d531-4686-0b2b-08df5ada07f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|23010399003|1800799024|366016|6133799003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|3023799007|18002099003|22082099003|80162021|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zd4KG6HaCqceaXEHekfNrEdOsZG8KnrFlBulVmu5aJ6LpvXwjmW2k1u22dEG2f+z5l43dhm22OCEr85xa5V5nX+ME8n6IAKeqF4ekPaOkiwIpLVTdCpEDrAnR4NqvW8Wpru+1LOJ8YBNIZW9BPd0IfK//31asdfWAEdvPBFiC6ppHLD1PL2oNASgsk2be6s6niWp4CvXxIlJ7/qFTBPSdUqF2LjhPNsmNWIUTMHkP92iGE7g2FQdYA7F452ouI4kVrcslYZtVKGsAPx537UKtC904mAboNR/o2UcFEJYxuu+woC40o9Gu7KJHWojbjgy5N2hVEG2Tk7u+qHlZL5SG+hPhUnEZf9xcdd2zuhnr8PNE2uhnJf/NzgJrAYoUKBiul0ZwEJHOYxEvBM/jgJPDL5P+l/AR7qA/kI6/ffW3hRs4JzSwqbvVJXjLCk9eL9wSjoCpDBwozKYLPeTP/1y4y5dBhpC0TjuxXGEfRMZF/rZAuhqqDjJw4zpCVeo4eTnFzsOH8ZUqPl8aJfBw6JcyV7p4m4/nRJ3gYSbrxQct8NRClGjo9OOCjesRyQtQ9YHgci1X33Dw2miASzLHd44IO5+RFCaySBbKsKdtr212qXXARfhgrPSIiwZNtDAKxD2P3aH59oQpJWkZ6nxboYtimbHLSmaF9u1gKmp3BhRpik=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(23010399003)(1800799024)(366016)(6133799003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(80162021)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hB5FBOaIxeUzltKKQOBkUBHoNNh2+8iJdU202i/v+oxRu7OQSG6uWWYCRlsy?=
 =?us-ascii?Q?a2roV3QmhgzKxEYeNnLgkUGA5QUcnispFP65MPVRGXI4EHWa/SwBl10vrehP?=
 =?us-ascii?Q?6/ehj8CKibjs+gCRHYgCsivOMJIQbJ177ghU2ulkhMTgxYf9psEDU5AiSEwP?=
 =?us-ascii?Q?KbLYZfPeUDDI8nBgfOMo2bA3ffxcJrmTvpfZUgUAMsOc3SlF0DgPdjdjMEqa?=
 =?us-ascii?Q?XYjHpYUypu4SvxMJZxHM2b1vLLGOzu+kuVOKAmKEfLOg35Q2vNXLCSSH9xKl?=
 =?us-ascii?Q?kS4/zWsCsg5U/rv6stqn7b4tjyKYpBtXx2AYKCvYOgIGVUE8DXLn/kyYo9ay?=
 =?us-ascii?Q?UpvCnoxM8PfnYUZUJCTzFZzyRBbhVjJZQDSKpm8yNifB+TGxBa2ouGRp0tI0?=
 =?us-ascii?Q?Ai9JyBWo/XI0E3n2SGPUr10kBDteRWEBa3RsxyxWnxQe5NeUPQ7Tt7PPGQSY?=
 =?us-ascii?Q?y4eU9WkD8iQGIMqvaOg372eviKtRlK4hc5QHWyO0IFMkFrYrQZxywDSd9gJT?=
 =?us-ascii?Q?4O406XxVgvVfQ6JQuemUCLa4IzFe4qT29Zf1bhN4MmBygGHn/n2KD+CvPlSU?=
 =?us-ascii?Q?HEjnqk1WkkRyzouV8EruZ1oWP0x+1M+CYUSCB/DnfowiBn3kjLm2akHNsv0/?=
 =?us-ascii?Q?4tL6LPkM05pc23UvNn5/+HFgh8pEnlo3+okyEXhbXjTBpcTWlerbE19uGxwe?=
 =?us-ascii?Q?NKAlnvCyqFLyPCSF1YIjpFDA/okUUL2dWTFpWCFibfEkEF0EaBEfCGvYPl7M?=
 =?us-ascii?Q?gpFNyaoVIXmJEux7pXAiy9avG56JOKiCqkTEpyXS6gqm8JSmU/vLBMQUNrFa?=
 =?us-ascii?Q?3h57vlcPLnTsO7o/0TIiQoBv1c8VnF4VzwOF8BIQlWZjcVRqg4YjuBbSbjqz?=
 =?us-ascii?Q?ReV0VtupochCKp+xouoF8CPpama+wSPfe9TqTnAkiya2Z7kcX2JX2PUHuxfK?=
 =?us-ascii?Q?/7WGGkeSYHgZ4r0MXlYXDzV85CKKunIdqLYnhZ1DdRXmpRequJQcLqqwcle+?=
 =?us-ascii?Q?fbtIWzSvbw4BMuXwrC5WJ8GSmoNDBTdR7B6I6TKLYStPezPgkp0OCTnazPGA?=
 =?us-ascii?Q?Hg7EwvTODwj55l7aTTfuvmsktWBywudVUCejsdjRr6MtVRFgYVzvHig1ag3N?=
 =?us-ascii?Q?iRLBcuHhdmJ03u+ABX2TiczgY12iGdQTH7zQbdAlHKjNIvgMwgFqGq/VND40?=
 =?us-ascii?Q?OVkyUQEihfsoUuXRp/xhqnmEm/tQJi0COpuQu/AzWyUI6GnSOxfFyzeYMJek?=
 =?us-ascii?Q?+/UCS7U8HfAu+55Vf0pVYrDxnGEMeX2LHiKGCiSpjzjCXFmBSogUc+8gIoZg?=
 =?us-ascii?Q?nhenhzDO3bzcPgX5SNg2B3SEd1oxZxH50FLP53bQWWCqVA5O4xX/T202n17p?=
 =?us-ascii?Q?fcl8+RKg/8pCKL0H74RQ6kvwjzS53qLeySc25F97JbKeLQ5NXzSq0aSAVZeN?=
 =?us-ascii?Q?/q2Br4slOOtjND09KzZxjMBbmD6PQHEe27O7pBJ7no54vozoEDPeHSzYKmAg?=
 =?us-ascii?Q?2R9zEsD1COkFfr0ljBoQVbG5QmyxUH/4SuYvaKoDlGeYPwVHfKh4/9eGUJCH?=
 =?us-ascii?Q?ueGKmJWto/loKTRltDZWmr9471WpXmd9klBn4g/yDiodepTbW+ZL3FmJCJFF?=
 =?us-ascii?Q?3yRRg8KqnHud+ww2j9+7BX/IGoLU1Cm/1EnQzGXgRNVZmYfDFLqFsLZ7z2Id?=
 =?us-ascii?Q?HawsNfK3TM63M3JLIL454vQJqfM1cXPDtZoB1H/OuVWMile+?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: 77e51f93-d531-4686-0b2b-08df5ada07f3
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:34:19.4774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uYd6esBnna7d2OuKk8HfeEdsVO2yjHvFvAyhWHK04Muyo1BMr/FUhJ/5+Yj4ySZ6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC410516CC

From: Julian Sun <sunjunchao@bytedance.com>

[ Upstream commit 7459c021874246c196f397686e100702f059b9e7 ]

We observed hung tasks when users attempted to unmount a filesystem
after its disk had been removed while still in use. During device
removal, fs_bdev_mark_dead() calls evict_inodes() while holding s_umount.

Each time evict_inodes() drops s_inode_list_lock to reschedule, it
restarts the walk from the head of s_inodes. With many referenced inodes
at the head of the list, these restarts repeatedly scan the same inodes
without reclaiming them. This can keep s_umount held for a long time,
blocking concurrent umount attempts and triggering hung-task reports.

Keep the current inode, already marked I_FREEING, out of the disposal
batch until s_inode_list_lock is reacquired. Resume the walk from this
inode and dispose of it in a later batch or at the end of the walk.

The zero-refcount and state checks under i_lock allow this walker to
claim the inode by setting I_FREEING and removing it from the LRU.
Other reclaimers skip the inode, leaving this walker responsible for
eviction. Only evict() removes it from s_inodes, so keeping it out of
the disposal batch ensures that it remains on the list while the lock
is dropped. After reacquiring the lock, reading its current next pointer
accounts for concurrent removal of following inodes.

The existing inode lifetime rules prohibit acquiring a reference to an
inode marked I_FREEING or I_WILL_FREE. __iget() requires its caller to
hold i_lock and establish that taking a reference is valid. Inode lookup
and igrab() check these flags under i_lock when acquiring a reference
from zero. ihold() requires an existing reference, which would keep
i_count nonzero and prevent this walker from claiming the inode. These
rules already allow iput_final() and the inode shrinker to release
i_lock after setting I_FREEING and before eviction completes.

A temporary __iget() reference would also keep the inode on the list,
but its release must preserve last-reference handling. Another user can
acquire a reference, update lazy timestamps and drop its reference while
the pin is held. If the pin becomes the last reference, dropping it with
atomic_dec_and_test() and evicting directly bypasses iput()'s lazytime
handling and can lose those timestamp updates.

Releasing the pin with iput() preserves that handling, but does not
guarantee eviction. fs_bdev_mark_dead() runs with SB_ACTIVE set, so iput()
may retain the inode in cache, whereas evict_inodes() must evict eligible
zero-reference inodes. The inode may also have been freed when iput()
returns, so the walker cannot then use it to force eviction. Using
I_FREEING preserves the existing eviction behavior without introducing
an additional last-reference transition.

The xfstests auto group passed on ext4 and XFS with known unrelated
failures excluded. No new issues were observed, and the previously
reproducible hung task no longer occurs with this patch.

Fixes: ac05fbb40062 ("inode: don't softlockup when evicting inodes")
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
Link: https://patch.msgid.link/20260915044912.3183440-1-sunjunchao@bytedance.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---

Notes:
    Backport to 6.12.y of upstream commit 7459c0218742 (mainline since v7.3-rc5).
    It fixes CVE-2026-98924.
    The upstream commit applies without changes.
    6.18.y: has it since v6.18.55.
    Compile-tested on arm64. Not runtime-tested.

 fs/inode.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/inode.c b/fs/inode.c
index 79f5f39a6ec2..2310ba055b52 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -786,7 +786,6 @@ void evict_inodes(struct super_block *sb)
 	struct inode *inode;
 	LIST_HEAD(dispose);
 
-again:
 	spin_lock(&sb->s_inode_list_lock);
 	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
 		if (atomic_read(&inode->i_count))
@@ -805,19 +804,19 @@ void evict_inodes(struct super_block *sb)
 		inode->i_state |= I_FREEING;
 		inode_lru_list_del(inode);
 		spin_unlock(&inode->i_lock);
-		list_add(&inode->i_lru, &dispose);
 
 		/*
-		 * We can have a ton of inodes to evict at unmount time given
-		 * enough memory, check to see if we need to go to sleep for a
-		 * bit so we don't livelock.
+		 * Keep this inode out of dispose so it stays on s_inodes while
+		 * the list lock is dropped. I_FREEING prevents new references
+		 * and leaves eviction to us, so we can resume the walk from it.
 		 */
 		if (need_resched()) {
 			spin_unlock(&sb->s_inode_list_lock);
 			cond_resched();
 			dispose_list(&dispose);
-			goto again;
+			spin_lock(&sb->s_inode_list_lock);
 		}
+		list_add(&inode->i_lru, &dispose);
 	}
 	spin_unlock(&sb->s_inode_list_lock);
 
