Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360662;
	b=ApsrDat0wqYr6W1Jh8VLrQ9hxaFc0IBDCGmHqF6ql+lOKaGBEOvrvbpwYO/UnF4m30zz
	 PKgPOBFJIhtYymQDMkKI9RE0vFEwzDh46SvGlNRHMOTr/ifP7fX2KKEjhTwomKQZ4Vhxt
	 7Ql55nP+It8nv/bE7fG+NJXyY4Q51M1Apbzjh6hcv+U3pgMtPeDPtiG30WE9uKDCUTKMg
	 WVq3VKXSXpvhTjDwB3sSCghdxO1VaJndSB7ccukhWu4RWN9pJzmEivEz7er23rvezjByr
	 CzhejTiLBOjgOVj8EBTN6ph5M5SFGKj7NrhpmMTwVnvb7Foxj7yK0/FZPWAAfYqLEdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360662;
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
	bh=fM0I9dADRD4unBaGoBW4cp/gNfLJIMiJIfFmyat643c=;
	b=NjgtrbAd+OBguwEYk3cnW3S3GU9iX848bQQ+4XtzPrO9mFu/Mj0a3dosUHXNqjdbcijS
	 WQ9HHGESfgxJ7rtHlFBuSwm1Jxq3a/g0K6MoWuzUnIZXhZZD2DL90QLKdinFWNoqgoaWg
	 rkffKU1/0D03a9Opj1vxgK457S6IAf6VBKPflz/rAicRZAL0EtkSi+DpgpienkwCJRUZM
	 WVP+jJOODWyO9fO/qLYqwsgTLVUVVc7NBLws3F2f7NUu2aHoakPBtuOKmN15nrAGFCTUM
	 KejlIvqNSaB/Yt1puNmJGg7CYlWLgpkHRC8gm/0jWQClRxYQvYY64GUFzPbxv3Lcytg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=Xxj9i4rp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.85
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020085.outbound.protection.outlook.com [52.101.46.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54B2606A322;
	Tue, 15 Dec 2026 18:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=Xxj9i4rp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AkfLyD0qIvdfKwGRTE2PeHisk+Q1GL/wP4+aF2jOkDA63i2aPXsmMcWuMVZrjiTja6p3s9ZyATjLBHGL1zFfKQU/OLgmjJoT2+Q+pMjwejIgKm8KJ9+L7olsfEWwWdPnWlc3g1Y481sSvaXLu7fhnmke2kyLdQhcochAR5kKaVdHuisRM5X/0qIY/hN8xtvq2oRSRMOqhym2AJ/C2ioR2HN9MEln94x26p7WaJujy+xfXM9aLLOme1WFxDl8yv0cFm0LIbqL2ulZvl79n1za9nkQDJMUQF4+f1jAedrC91LJWEOHTNG4XCifuEy8rvLRHexVHJgzfTvAsN498wjn4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fM0I9dADRD4unBaGoBW4cp/gNfLJIMiJIfFmyat643c=;
 b=ZNMYWFxo+8/tpzKMXBB/cDzdxFuaCGKmw5g/xMLBMtKf+10ihLY7Znqk73xxEW1uqcDbzR7AsA1WLlocswIvKXZOIrzYAYFkCvzRA/xv5abheW6ifT5brh8tnqtbTR3pffrq46XZ+mmFGi1/LxJOiBCBKyyoUomrAP61NCf2MXGnG125iLVEGFs9AaQdKWZevvbRetdlL16QkI6xRqTsR9QSH1e07vGSNGXQL+pA/hDiALiDu70iaWhGa1Nd7ONf8+Au4tVH/xUQabLRYAXYkPTOeBSn3hHqqg73GdaktyWYE/RvCQrkZ8W1+0f4mfOr+jRdve5J7HfFeVWJl3MbYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fM0I9dADRD4unBaGoBW4cp/gNfLJIMiJIfFmyat643c=;
 b=Xxj9i4rpIJzl/skXxL5retpHv53RqD5GEX/YskDfYh5kLVvlQpRsknTBSeWFk/QOgMsM8aNllW3Nj+2wPwYHGhU9f9apzG9GpaO7FtvojPaEkNi7ko/RHK4bJz5g/q0iKOfiQwP1KkTH7Bit/znjXJDZBIDyWr44oR6b6JOp3tjg2k3hakEhnQvE/nAsCWDABib3Tui8CkgRPiRJPIKaNfGvY46vAC3qjN2etS+5jxpbFZKecCV1peH/2I3Coxhdv1KCb6TY27KMcPrfG3NSOSlOE0LNxjJml9zuxDwK5SOMcvcRLA/bVvKJZya9ODwTBUeuS+J9Fkf+dTT2i9E7gQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by IA2PR22MB5612.namprd22.prod.outlook.com (2603:10b6:208:4b8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 18:50:59 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:50:56 +0000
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
	Julian Sun <sunjunchao@bytedance.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 6.12.y v2 1/2] vfs: Remove unnecessary list_for_each_entry_safe() from evict_inodes()
Date: Tue, 15 Dec 2026 10:50:48 -0800
Message-ID: <20261215185050.4064372-2-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215185050.4064372-1-jday@21sw.us>
References: <20261215185050.4064372-1-jday@21sw.us>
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
X-MS-Office365-Filtering-Correlation-Id: c0fddc3f-1d53-48d7-0e47-08df5adc5a1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|56012099006|261009223027099003|22082099003|80162021|18002099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ZcGE9il6U+PErQEuchRX1h6aujiFITN/JcKbQ8Yy6Afq+WWsZZqtn8VeSYSFKzaAe+BUB5Ff9Nz1Xsz5X9GkPLXcz9SP+llYsO95YYhE1aRqfBPxz4Ir5u4KQ5g2X21wDSk4OAQo5CCF/P1voYLpCGbiE1sD9mHMeuaR3tf+t9AlhjqiEPMsH2BEVOwQ/MyOGSNftiPlYEdXPvxvHGVII6WsTIgQMQRIdO5rtLbXuYFNyINixSVNsanftvXzG61Ln+juyZHcUaOln6YAA62Zv38S0TiaPsGFqdk6yKVBlitBv0jKnUxDyDrYCqdkVLE/jg+ffLzCjOyw7uvI43wLoPyjSyghGO/E+pOFiFTC1G7cJ+/0JvGvBPCE5QLkb8hl7vRcOV3DzaNLNgO4dIt/o+SgGNPsU8nw5Da7zj4PkvjpZ2LK0w/Oq/yQHs9X+NzjNbTVnlqloS8LOotGDW5IqXGWuH3l2h1FrHMG1DB2z7Yh3IXmxuPy6c2t+SZH5h7BeepPRbgaZ45RyAMYVgFE4ljdBn7edKgW2qYq+9dMPTCw2/ytf03WqWRj7uatocJ+casSTxjOIJHPnaEUYwCJwXXMrs5HrZmzFAHk828diCqX6N4mAs8d1WqJiuST/E9/+6nVJCzQjHA/UiKyvLufN3RvICUZt4LEwT4JZtoS1fA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(56012099006)(261009223027099003)(22082099003)(80162021)(18002099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uOLgdsHD28uMr0FqpdYI5ZHyCymOLY8guAHGNLjkadvJlUG+0n2RGr+rHyo0?=
 =?us-ascii?Q?WmcZONqSQgWhyk7Qq5c9udy5zFZaUwC5RRoKYP/6gCftcoVx0Cn1s4JCZEXQ?=
 =?us-ascii?Q?BwlBRrLyUesSBjxeoAJmsUfau5WIRWvCSgqu8tcC6TeQ8+YceVKyMasdZBka?=
 =?us-ascii?Q?PQyaOwne08cI05qH9oDlXLjdKLq7eBhVcNskHfv08twDG8taf/yrBlUt808d?=
 =?us-ascii?Q?CUtx6NNfV414/8rZQUX845cBexStt7Y+PJr7aZfEd1FkPIBZRigan5okU5XS?=
 =?us-ascii?Q?lfyMuRTVn6An7GJEOPh+cpDW6wipODzifhnudy4vwJv2+YWjDxiTrNzhE/St?=
 =?us-ascii?Q?uIxR1q3TSllaiwgPKybtbBpXAitPSMD/q2XfMwsJzoGxH7VQkYsaDFIhu68n?=
 =?us-ascii?Q?sSmbZtDbYK2E0xirfL2pdFZNLDupgydqubUX6AWPKSmyKDuieJUK7hSzK9i1?=
 =?us-ascii?Q?iY8ICek4N2JY7EpTEEkksrvwT+Ztg1VY8vCe20sHcGNU2DOxz6u3xTTFdpzt?=
 =?us-ascii?Q?jyU/Vjk8NElPm0icNHh3F54PzEwFRWO/UZQQ4545kblGXpu5/EIb0pZtX6tm?=
 =?us-ascii?Q?fkqxjXO6KY2jfPfNqMKwTQCLT+udKkiOL1c+b/JIHe6dVRq7MAnY2uJeIm3b?=
 =?us-ascii?Q?EWUrRuj9ENYXHM//lRcb4douA31BEgKbt14fvaKwMwLd1iFX2zhKyI/o5sms?=
 =?us-ascii?Q?gGPRhtfLFEMrj4nwFFwjZhV/bgOahS9mhJp/fE3ktTqmlgrMSK3jnGUFk8Pk?=
 =?us-ascii?Q?KIQ3UqdGsIv3+ykwg6ilQDcQS1civ/9MXednNUnqBEYhDG3E8NpOagSspn/D?=
 =?us-ascii?Q?VpBTlbqdoH7b3KHUh2JqfUERkqCS2aeMDy0BVDzWCRRrPAoG3gbIZ7T5gEdd?=
 =?us-ascii?Q?ekVJmIWowjG0EJLa24OPq1xgPFlfIpRWRcITSl9R4MbPnyrY/jHPir91lQhq?=
 =?us-ascii?Q?/Iy9hj+Iv/MmqOBKJm9Ynj1+J06ICNCoPr8UNPG8P5En9jMMuyoEll1s1M7p?=
 =?us-ascii?Q?f5ZL6gsHp7lUL42gpaRzj/ylNrUwyGl0g88b/pfBxkxPhkYcoZdOa3CpZWSb?=
 =?us-ascii?Q?KeZyUO06L6IFksUphoeUb4m4h1pqvla0IZvMHDNGkJ20Ov0RQnGsr7K3EiFM?=
 =?us-ascii?Q?FSciYTpSqQddJr8G3rG6DHc6nKWgPaIQQiMgaFzgtSUjhqroJTwpfPV2V9CD?=
 =?us-ascii?Q?bPHd9bZoVoTYA2ZmuA6k06DoA5D5qp8M4Lw6ynHZqmdMJevKlET172YZwan+?=
 =?us-ascii?Q?hmeOS7DOg0SF+DWs6ygFBIPZiR/0JEs9bcbqh0PXTVnLn69MVM99XYMqK18p?=
 =?us-ascii?Q?/3tvsjP9DRZE0i4gGCCWRtwl57Rz7ffPZ0BLxp8XrYCNWXhi1g4/T0kxN5PM?=
 =?us-ascii?Q?zIREYVS0yjYFQtkgM3ESHI3JQaLQH6DONF79rO05BmetwShTItFEA3rdEHEm?=
 =?us-ascii?Q?eFpCc/x1KtOVtzI60Al7mP9xCuOVy9cOD2Xg5crtT5KNeODa5x2U8eFeW9J4?=
 =?us-ascii?Q?WbQ8E9qEeBq5i7J+8aZDeic0NdFzHSK8px8TRqGuJxfsy8fYunmyrz3/nBOX?=
 =?us-ascii?Q?OwzG8VgJAjk+klDMcZ1tUywNuJ92mUq+PNhg2XyVrjkZCPgNeHrC8EpP3WLE?=
 =?us-ascii?Q?/BSz+nhM1bO35pzKWa0wbZZsJ+2Xyu47C30XwSjrN8Dl+/+axKqguHO46EGP?=
 =?us-ascii?Q?X9DBeEJCR7WVfCle7+YwfF+6XN/v3cdIamnvYcZOgs3lqRQM?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: c0fddc3f-1d53-48d7-0e47-08df5adc5a1f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:50:56.4739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HWeLw2TNT1N4ymvgiM0Pl1qBT1QD4fnJkZ1Cd3dFPmbak6dZ+m92AUyfTIg53c2s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA2PR22MB5612

From: Jan Kara <jack@suse.cz>

[ Upstream commit 3bc4e4410830d556b0f40dfa6671bfcaeacc1599 ]

evict_inodes() uses list_for_each_entry_safe() to iterate sb->s_inodes
list. However, since we use i_lru list entry for our local temporary
list of inodes to destroy, the inode is guaranteed to stay in
sb->s_inodes list while we hold sb->s_inode_list_lock. So there is no
real need for safe iteration variant and we can use
list_for_each_entry() just fine.

Signed-off-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/20250709090635.26319-2-jack@suse.cz
Reviewed-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: John Day <jday@21sw.us>
---
v2: Added "Signed-off-by"
v1: https://lore.kernel.org/stable/20261215183406.4039478-2-jday@21sw.us/

Notes:
    Backport to 6.12.y of upstream commit 3bc4e4410830 (mainline since v6.17-rc1).
    It is a prerequisite of the next patch in this series.
    The upstream commit applies without changes.
    6.18.y: has it (upstream since v6.17-rc1).
    Compile-tested on arm64. Not runtime-tested.

 fs/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/inode.c b/fs/inode.c
index a9a038c863d3..79f5f39a6ec2 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -783,12 +783,12 @@ static void dispose_list(struct list_head *head)
  */
 void evict_inodes(struct super_block *sb)
 {
-	struct inode *inode, *next;
+	struct inode *inode;
 	LIST_HEAD(dispose);
 
 again:
 	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry_safe(inode, next, &sb->s_inodes, i_sb_list) {
+	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
 		if (atomic_read(&inode->i_count))
 			continue;
 
