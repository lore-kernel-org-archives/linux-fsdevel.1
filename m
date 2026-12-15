Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360661;
	b=Ri+8CByE6e21p2Bq27RCChYdxnMuWsFYcO2gk12FS0JvIXVY5qIUuP/zgWGPPX98h281
	 uY8dr2y9HmkoViZpbMFDdHSj2rD6k7a+K2e/x/0EoznHcIUDtvzMNzGz4KcPB6oKLOvcV
	 fkXUrFF0sWCCF4b0An8teTY1E8F3V0QmjSwCglkfFuInfa38nOZyMezIlqAIDFfuF9TOe
	 N/sYiAzLKTVb7JTVt/4uDU8CXOFaO0wbB1SE+MYJcIf6zAwl1Tf14B3ifE0TgutgHycgm
	 bclzMeoAM3zzgtv7/Hg0I9h4R/7yY4h9BAE//JWIGQW/4M6916ziyHZU+36fLZONrIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360661;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+M+X2ag4R3VX0/cnqH4LHfatOduBtMFIKfMxAZznXas=;
	b=RI4OEo4QFCWhpEGZvVx5Q//IOB2+kUIpvPu2vA5KNRqWwS1Zh9ZPFW145QxF8mdUC43L
	 X+nN6Y/YQfiZuhKMnNzi7wLIv4mJF8UIthLrXw/To0LNEOAIiWi41oyJ2vwFVid9QuhzL
	 FQCLpgGEFI6KdqFGZ35V0VY2iFxorKJUecbuqV5ALScADdWCRLSz1DVsD2dxygCfRd3mB
	 qagpHThjdwbYzF13G+dk297q9poaExQ6LP6QeHxVixfp4yx3gC7W4JpYzJeqiIuDBiOts
	 Q6m2whIY5ltk76sotTjs1czr1Dru2QAgzyftWKM6Up1xaVsGzi7YWlMfLDCr+zFbhEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=ZMqP5TK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.85
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020085.outbound.protection.outlook.com [52.101.46.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BF7606A31D;
	Tue, 15 Dec 2026 18:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=ZMqP5TK5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YrTlNGiGECM5USyGq/WIle6YKv7PLlfvvjyx6Ag1uFhxPNYp5KcC39+JMmOaJSX8+Xax8TlQqvO4vm0jBEc1BGyJ5xkShetQMVVUIyI274lDCL1+x9w03ZPrEkx5qe3wM1Dfkw7c1SNMuNofV9fO/sCyQGaIk4y7uVAunb30o3q8yYZCtnPxRHaYMvqB/pIHcCyCFVL0wXCbkEBJJxT8WEAhSUatkOSVDo6i5hXQ6SNZzHsT8y39sqQ/LoeyR75BbXMmHDYW4moLx/00++ooTfUGhs28TjQm2R2xqQmT0JbXajDzTj24nVmIJ5q1fk5ggN+mbHdzSO3hZkMrRjV9Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+M+X2ag4R3VX0/cnqH4LHfatOduBtMFIKfMxAZznXas=;
 b=nWJGxPFDNtCqxBtkLV00C+0BnKIrw3dtLVHy9kmZXhl3tls1Q5WRdFTjIuZ20mfdTaX71u626B1JjtutkYkVdJQYMty5B+KJXUulY/x4DM9rAX5X008bRGek7C9OUXp/T+WWgAxdAJPkKqteQ3iCl8vpRYQO3rF0r9NxOBWeEKhwBCmcpEwUld9ekSyofuPkS0ggsR39wgtgkGDbd15J0uBUJGFdat6O+bR2uDeRNhKZKH797XcCGf0MMrS+0oz9O2C41cuD7R7NiW+RrmMfhofixQ72p6Kz2xxJNay/x7GlKOQKRjqNplV0uJcyqd7GOvqYgA6MPYX7PFFdGto3SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+M+X2ag4R3VX0/cnqH4LHfatOduBtMFIKfMxAZznXas=;
 b=ZMqP5TK5hfoPw2apLNPN0z4IsZYsPpD+a2cDTpD8k8Ovp4JAg3CoIvLqhUb7yoyryrHlpdS3pxs6seI4sVkxTTRS7UfSCWtQanO/F8VKBkl6LoSLXn9+47sBfhf333uGPQzaw3eyBab6ykwVcdf5XkrIL/L7L6Jlw6TXUmrXb+MG+BzebMFvCUMRiwpKWx1DGhBs0YtZJnycWpUv3JHEDcsqCmjPUR7Dzi3czoESziT74Zw3TuM1BRlrqEpP+FdTeJMMFlg+U5m2E1+Mg6APELJGdSGhKYCgvB8rYKZBPawmfHt7Mt+T91SA9KNWf0fYESQ74mu53qGtsznWk4mVEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by IA2PR22MB5612.namprd22.prod.outlook.com (2603:10b6:208:4b8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 18:50:54 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:50:54 +0000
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
Subject: [PATCH 6.12.y v2 0/2] fs: avoid repeated scans in evict_inodes()
Date: Tue, 15 Dec 2026 10:50:47 -0800
Message-ID: <20261215185050.4064372-1-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DSZP220CA0019.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:5:281::11) To SA1PR22MB4335.namprd22.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR22MB4335:EE_|IA2PR22MB5612:EE_
X-MS-Office365-Filtering-Correlation-Id: 734bda0f-32c4-4c9e-853d-08df5adc5918
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|56012099006|261009223027099003|80162021|18002099003|261102123227099003|261026121527099003|261021123027099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	xRLoGkZhkQR0U17hfIOH8hFOR20Bjr44mjyPBc/zm1ySOrISISC3ZN+J4fI9PSPXxaq87g1qq2C79nKG7isCuea5ZhcqFjTUweNKoWuEaBLXXctbT3+PFnLrQONqhepWhhU4AhMEtPg7pU+21E7Ys6YEdLfj9qY0Vjmz9iNs0tLM79EoiDvz5HkrAMc4/zCRGeWPa8480OmCDkiLrWCgxyEJ14eFcGnRWCtmZFLDs1X4wVBdlT8iWeOJcgGsu1M0UfX3JYsOaYMfepvNoPoKOim3GlXkmPdSlL/z3EUmbwvZEaiWSuhb6EhUaBA363asAqSQWEdgTOXJ8qxQZ74NtZycCfi2F9zfevgUq1tAI6CqWa5XQ5H9iXG894vc6PobUxWMhy+dPYDm2v1g5iwOgXD/7E0xWBpAhBQX/XenZL89Ec3PP/CQXDe8ni2/uMC/eR9RSanblTOGjX1Qkbl8QVVXVv0sbTOoGnSXfz8epJ6W2nM/CMDsjQw9Yd0AZiwdulV4EqupBV19zg9AotTpujiHjqbCObZiDIDUmYCI4NBNeTGvKEN3yHsaZlG3NBOhHehfAh575n5lrHfqGYcQKed7sHLm1rkaZK9uiKnMoS5tAY5Cx1DZLMg51ExZ3dA5gka8QgWgOFCVc+BRn8fr2lR7rZhyHiJ1du8rz6w4NTk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(56012099006)(261009223027099003)(80162021)(18002099003)(261102123227099003)(261026121527099003)(261021123027099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vk5OZfzqcXGD4JfoAHl60P/+o3jGh8enQ07eNzZ2+H8dTHxDk7k8nlUL0c4m?=
 =?us-ascii?Q?FU4MwTZp/BsCe3GgxmDaQVQsHUQio3MCxr3SVyRsWhMZyuH1VCaYx07v4HoM?=
 =?us-ascii?Q?3TiG6m7KA1ZQV05VtvBIlavv22Q7cldd5lW49Igy2JsfTLqEQrplp8X/2bBB?=
 =?us-ascii?Q?uwWrEg64I08LmFQwr4Kn8lInlUHlaDmbFfiR5JxR4vTyRYuWIbt0B8TOP92i?=
 =?us-ascii?Q?yMmuEfA58PTepbgg+Xs4CGFvAZCsnoNv0vdV5x5OkK6KpRg34iQJjyTkHpK7?=
 =?us-ascii?Q?vhnPIgdI2HmXj2sv7CwSFLNZEWf+HOH5xZGTf/KdRsSHwD17QPJjydoGbKKZ?=
 =?us-ascii?Q?NPJ8xa27quxmqaXUXurgxSSa7KwbqUHACY9q9UN/moIKx2pBl+yX+kgLK3MM?=
 =?us-ascii?Q?UB08hb5/jehe7dvy4H95OKte9rl8y62Zs3tBHk5z1xLLEeWd5jxVCbdYwdPI?=
 =?us-ascii?Q?SVcWIeGYL8j3IP5zsbIvSeKPUh+qbn8Bm1P/CMtwKoY56/PhGeaYVxAOgDH3?=
 =?us-ascii?Q?40wFkTYeL03wYpBkN7Jn9vd5zNNM+1NnW8EOdKx4Ik0eR6vvpaYDq0fncVNj?=
 =?us-ascii?Q?SK0jof5IE+F8FmAUlk5vztNIFZ0ZxYb9aDrM/Ryd8xLUjAx2HHPbIBRLreiC?=
 =?us-ascii?Q?J7vabXSYLjxFQVLItAak5htLdsXYX1hIaL9jubR76d5F4VdDE/gwbRCVvmTr?=
 =?us-ascii?Q?an0V0r1rrosH9fqNZy8F/m7rw6NzgrJdfLA/U04yCSxZ2tQtG0AjtUo5s4DO?=
 =?us-ascii?Q?VBLIUziHE6bP+JJii2EuPbIkEzDZd67J3YXugrN4DG6MnkQVk3U1na3ONqEj?=
 =?us-ascii?Q?DSmiHNzmHikulB2kOZabs81Wklastjj0cJKspULgDw3DZfBkZg8jzO72erpa?=
 =?us-ascii?Q?fxeMaG/iIxTlXouYayYBAuAzEnzgImadA5uTDNLJI34yxYMQJvvARiV4rsy/?=
 =?us-ascii?Q?MlBP+hnz9WkdX8PB8W3bM3rVP4A9duLLbvlQi01r9CUIBSVoZHB8vvb6H6YF?=
 =?us-ascii?Q?ZC3Kz9EPJt6yGiMI0MGdyrljYsRT1OCJDJA1OslFNgIq3CCUzYo8o6+U6Fve?=
 =?us-ascii?Q?Jp+xKsFNKvSdK94Jpej85rEYdUElBb67p/Ehdbe2LXxFeg37WpXwOtGYOTrv?=
 =?us-ascii?Q?ybGm2j3swrf/G1JubnA8K+xkwI28y5p5MKLKUyf1H6edKD9ehVbNmXXWnXa3?=
 =?us-ascii?Q?FUq4tdoXRYeS+EVkajfB5RkIv/BXddCkio143ZMiWmjjeBRuMEOxGDaEgiaJ?=
 =?us-ascii?Q?ShZ2t+5fx/TFTYb8cfLHYn3/t3BXb3TokMgS5CRdgUtp9V6nB8x8vygDqn6Y?=
 =?us-ascii?Q?++6Vw9BlAigDl5iAScPGAg9ZzxbMcHQjfWPAcPGadLoGbGpTl+sqv/1d1VNO?=
 =?us-ascii?Q?1DONmFBy9qP7wUjNH9JUgmbs4+w7shzqwXpPNvfB5MVzW4IA84P8xj3eIJXD?=
 =?us-ascii?Q?l2DGlVv9gn5RR3oMHWijaG10Z+JlWVDxCBS/b4GIAUrqKP462PQ1/HkpRUTa?=
 =?us-ascii?Q?IWDu/ZsjkUz0GMrImrmwjHAkfSvx0srdEETcx4AwhWWuDUs7xizfSF5LwDPd?=
 =?us-ascii?Q?eqfGMa2xbkz14GBztnRYWniIlPyxtub70KynPWg89LXsFyQjTyQCb69lEKE5?=
 =?us-ascii?Q?GUKyh3ZHmBOX2iJq/Ko0mC+NRH9XPXaxsQYnjHZOBwEln7Kv+95S+jLWJqox?=
 =?us-ascii?Q?DpldBXwcc+cGpAGjiD82gvezsMLUvHI+Uv8GZfqAXFFrVVa/?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: 734bda0f-32c4-4c9e-853d-08df5adc5918
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:50:54.7051
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cte24Nz7b7lrMLWco3WkvzzM9FPRd8lnmMRJOqpVEm2xaownAwpiu9rgyMbY7j7P
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA2PR22MB5612

v2: Added "Signed-off-by"
v1: https://lore.kernel.org/stable/20261215183406.4039478-1-jday@21sw.us/

This was previously attempted without the prerequisite backport,
https://lore.kernel.org/stable/20260930152422.027976780@linuxfoundation.org/

Backport of upstream commit 7459c0218742 ("fs: avoid repeated scans in
evict_inodes()") to 6.12.y (CVE-2026-98924). 6.18.y has it since v6.18.55.

Patch 1 is a prerequisite that is upstream since v6.17-rc1. 6.12.y still
walks sb->s_inodes with list_for_each_entry_safe(). With patch 2 the walk
goes on after s_inode_list_lock has been dropped and retaken, and the next
pointer that the _safe variant cached before the unlock can be stale by
then. Upstream reads the next pointer after the lock is retaken; patch 1
makes 6.12.y do the same.

Both are the upstream commits without changes.

Compile-tested on arm64. Not runtime-tested.

Jan Kara (1):
  vfs: Remove unnecessary list_for_each_entry_safe() from evict_inodes()

Julian Sun (1):
  fs: avoid repeated scans in evict_inodes()

 fs/inode.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)


base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
