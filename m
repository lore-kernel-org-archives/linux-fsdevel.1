Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951451;
	b=DzMiOYNVPQczk9u16m6GM9WWU3vawJoZOT0VbgwKOmrF+MjnEyCiNjVPq3um4FsHWT95
	 U0TXyeR0lHYLHz9hYpu6kZENYdetE/Kqv1w1tCGxbQgbxZDuUK6qWjnrn8qU/z3b8Qzwt
	 EbRiHOZLnzxWgU19y3c5xixmf3FxqHKfe8x7whVXHNFwpU2j3N9K01Dc2mpPmbEKuhBAc
	 /I7PCLuil0fiBm5CKJcCuT1cyvnnWKC6IDGsNl1IpSYgstFnI7v07FpQ64usJ+TTH1AdT
	 t+o2OyqvVNi8S5tl3/736x1vnyJya1wkAcilaTDe1nHGDM0BBbLYNZ1zNxH1j7MFNPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951451;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DgGcv1DFEC2ZSM968nWxDiwMhaY4FVpnxBXdSR3xI8M=;
	b=gSFpvQVmdFx5ohJeAtM1buie3qmjbYyWklEJuGJxqJZiMRRiTkcKfa/NPJ7w8srBpKtc
	 3fPpeyEPAq8zflECOXl0rQ6GxK6aGhqzMcmrhFIzbu3lsHBcXFZnR/IRzVbg0w5oPjOVo
	 Qnx7xmTxyUcM1nAnrko26++DbW9wpllWPLxnUdDuctmDkB5tc6ulk6Tp3TKKDxy0n4oZF
	 +HSK9+s+xLrD1FacOUdwG5uFLQwvXPkXz9PokvSQ4IdNB9zRNQAZIWmmzTRiOPl3Y0kGr
	 +BMW2nizNDLHygTuo6X33Aoh/v6xthLoOjGxeaqnnWahaiJX5NF1bfAkhuxnlBbxmAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=FC+uWFkp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013048.outbound.protection.outlook.com [52.101.72.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C488606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 14:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C488606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=FC+uWFkp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F9Z1fVZerHsPTDaeSNHOEmIgjzFye5SMYRhi2dvHQ+Q8mUfRkvenpvb5pOOnDaHZruKmtlYdLoar37LteZ6ciaUkx5Qh30dflEzhzaddyEKPU53XSCKyVS42EfdECMUWODhNhhdywPrbv7Z8dUaTI5ca3EPA5p92u6nRAPBX0mE8+v9TjDbeiHe9sMCJwd+xOLWQgGI34lOJC2CWcDdbWLjyQY+EgtFzfROnCkoS+Zei4jFpiqftt5BlC/3lm3nyVeaf8sGNuh2BWA91U/LohVZa6N6G+2uH0ILZdFFVHXlwWxhOsLVvh92gac2Ozi3RnDTbXz0v9wlIECbAiXhpSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DgGcv1DFEC2ZSM968nWxDiwMhaY4FVpnxBXdSR3xI8M=;
 b=EO5x5oqazPuvNAtCzXwjaP1M1nUabHOa4rQ9cftoLBUqdEY0M5GLiuPc/EcdfaFU9nrIBUF98/ze67k+f5C5A6Biul1v28lZkEDQ3CgIqRUA7WjUxz0WtfWBgW0OFnvUrzQssnOPADJIOlRTv9RkFiJFSl6UEwppdLYTrjxlmdaZGBnHA8mMO5uaG+A4R3Mg/1dKEUXBegwC7yiFq0jcHQrjtnBbiBj8V4txD0FZamCI7M8UXNFzByrtzaalKLV/TV47KvxleNNoB5U/6QFhQQLpeT26Xf2pRNN54yUqWTOkziX+63iwMY99iVSMA2/jFtF5jlgBCBD1dhuasVRgMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.26) smtp.rcpttodomain=kernel.org smtp.mailfrom=nokia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nokia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DgGcv1DFEC2ZSM968nWxDiwMhaY4FVpnxBXdSR3xI8M=;
 b=FC+uWFkpmR6JA5c2OFpsPsgIWCASv/rnuUHcjONT8hirfL8WCQkJ/+MuEtYJsi28nKcdno76Z+l9QyX7s3d9Xbw1BGF7r5xMzF+i0uzZXRz4vmcjIzgrJM8KcvcOe39iOkkydm5YfMtk0I0sUe7bBA3oDRP8d3+rz1Iu9vB1hneiyliSqu0SnQW1e4kKDVzNaO22gqblQnupCvgtiTkToYz0Q+Ns2RMKcUyN7k+xDhnN9b9QJjaI5r0QitpGqo7tV78nNUooskRtWuOga/9h1OdXCmq89cB5oxcUH81eqS1fHaTF0WuzUjFqp4nPMV5Q1yxedFoIOiw8L98o6exH1Q==
Received: from GVZP280CA0062.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:270::14)
 by PAXPR07MB8031.eurprd07.prod.outlook.com (2603:10a6:102:15e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:57:24 +0000
Received: from WA1PEPF00009B3D.eurprd05.prod.outlook.com
 (2603:10a6:150:270:cafe::3c) by GVZP280CA0062.outlook.office365.com
 (2603:10a6:150:270::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 14:57:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.26) smtp.mailfrom=nokia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nokia.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia.com designates
 131.228.2.26 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.26; helo=fr712usmtp1.zeu.alcatel-lucent.com; pr=C
Received: from fr712usmtp1.zeu.alcatel-lucent.com (131.228.2.26) by
 WA1PEPF00009B3D.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 14:57:23 +0000
Received: from uleclfsdev02.linsee.dyn.nesc.nokia.net.net (uleclfsdev02.linsee.dyn.nesc.nokia.net [10.47.240.2])
	by fr712usmtp1.zeu.alcatel-lucent.com (Postfix) with ESMTP id 382911C008D;
	Tue, 22 Dec 2026 16:57:23 +0200 (EET)
From: Stefan Wiehler <stefan.wiehler@nokia.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org,
	Stefan Wiehler <stefan.wiehler@nokia.com>
Subject: [RFC PATCH] init/initramfs: panic when unpacking an external initramfs fails
Date: Tue, 22 Dec 2026 15:56:20 +0100
Message-ID: <20261222145706.3217125-1-stefan.wiehler@nokia.com>
X-Mailer: git-send-email 2.42.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B3D:EE_|PAXPR07MB8031:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 2a775252-980a-45bb-9f4d-08df603be32f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|56012099006|11063799006|18002099003|6133799003|10067099003|261009223327099003|261022075727099003|261022105027099003|261009220027099003|261021123027099003|261009221727099003|261009223027099003|261021135927099003|261009221227099003|261022115727099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	2eNj73oGRIE09++a1R2ATcIoAv9h5QGFtC4OoyB6oh3SW1SxxE1OruG7r5je/B4nAliNYyv/hJ6rydBA8zKJcF+MTpJOLLUUrfYlXVFh+LPnQvWX7Q/zQpfm7WPNUVg12eDUyGbbXKB1pEz8U2Wbl92y/kl7VSgPO2/CR9aWeQEYRctMH70kv6Frd96wrcIfEDScDbSq8yr5+xV23z7skZSiA1WgAbyNqMHp7Wv2uOw/FcwXIUmYD3Z1uIz3clmkn4oTrGj88JmTBZJoOczW3wQhWRD9xA76Vgqrq8upmvR5McpF3UNmNC0u27eddLX8EjjabKtOSE7/+NEm/ekvtmtAQ1Zg50ji2PRJM9wkdU65YHGKh9Y+OSptBO1WzGOLqfFBK8WT+eL2vn/EpurWQ0dJaRnCJlKCsCBCadyGL/rxrfWSewCh2CYj9vasRBthKAmm8RQBFppDwozIKFqb1xC7uwuaMjFvfXg3E4v4Ex0KfK5sl0L9IHgpuwrn7f5Qh2uuPu+RMK3grfScEikxJslRfHcDn7DlgxUbYP+tpV1b13zajaC2b5xsNaBY7AVuHZ094CDuhLJkUvVon0pTLbaqbWIo7joDQPM7j3IyyUw34ozL3iWh4DO+hsZ+5QyV6t8nm2pvsj1PO58BVD10enejyp4rHTJ5J6x7rvE+2l4=
X-Forefront-Antispam-Report:
	CIP:131.228.2.26;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fr712usmtp1.zeu.alcatel-lucent.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(56012099006)(11063799006)(18002099003)(6133799003)(10067099003)(261009223327099003)(261022075727099003)(261022105027099003)(261009220027099003)(261021123027099003)(261009221727099003)(261009223027099003)(261021135927099003)(261009221227099003)(261022115727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2o2++yBRgBDrN63g+KRWhYVc9aN52OB40VcopTkWfUSiEGJkRK0pG1+U3SCA5XdF1gfAZ7BrRfmpC+0T+q+/6uhDukGV0YsAU1RUWjVug3K1Xd26AgNjHmW5i2RlYjIl2YC0gvv59jiVb9wqenIDEM+updGK10OtYCDCzfNUTuio19vD4BaRI289LVZsIm8gK1S1qKD9oxXDBHC1RKpoceXQE/q7UCKLmsUJJOPJq3pfAubbfJ2mjUHOw9ug3pFEIu71HJM7taGnHRN3stBeLNzlE76BRC64o1nxX9ETvD9uK0WFlqcnJ618FFqMH7cPP0fmcRDTmMSkZTA9vbJ0beuVrM2OUpQDRDkqqm0iMa0QfFZ97a7Jb63zB7LUMrvdRMSK5cNL4uWUf7Vy6OE7Tyt3jO/cn/6YnVNpuQ336q3tpJSdTAPFloHfaCjCTSuS
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:57:23.9685
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a775252-980a-45bb-9f4d-08df603be32f
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.26];Helo=[fr712usmtp1.zeu.alcatel-lucent.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-WA1PEPF00009B3D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR07MB8031

If unpacking an external initramfs fails after extraction has begun,
the rootfs may already be partially populated, including /init.
Currently the kernel only logs a KERN_EMERG message and continues
booting, which can execute /init or load firmware/helpers from a
corrupt rootfs.

We have experienced such a case in field, where the initramfs was
corrupted either by a bit flip (no ECC) or memory corruption in-flight
between bootloader and kernel extraction.

External initramfs errors used to panic with CONFIG_BLK_DEV_RAM=n
(commit 340e48e662dc), until commit 73310a169aeb ("init: make
initrd/initramfs decompression failure a KERN_EMERG event") changed
them to a log message after the January 2009 LKML discussion ("The
policy on initramfs decompression failure"):
  https://lore.kernel.org/lkml/20090114103727.GA2913@elte.hu/t/
In that thread, Ingo Molnar objected to panicking when the kernel
simply lacked a decompressor for an auxiliary initrd, while H. Peter
Anvin and Theodore Ts'o noted that partial extraction into a
booted-but-dysfunctional system is often worse than a panic.

A later attempt to clean up the rootfs on any unpack error
(commit ff1522bb7d98) was reverted in commit a841c673f135 because
bootloaders such as U-Boot may pass an oversized initramfs length,
leaving non-zero trailing garbage after a complete archive.

Panic on external initramfs unpack failure when CONFIG_BLK_DEV_RAM=n
instead of continuing with a potentially corrupt rootfs.

Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
---
This is primarily an RFC to be augmented by one of the following two
policies:
    
1. Add a boot parameter, like initramfs_error=continue|panic, or
Theodore Ts'o's 2009 failed-initramfs-decode=panic|partial|allow: Avoids
changing the default for existing setups if panicking by default is
still considered too intrusive, at the cost of keeping the unsafe
default and maintaining another permanent boot option.
    
2. Replace the rootfs instead of panicking, which preserves recovery via
built-in initramfs or root=: Inside do_populate_rootfs() (before
wait_for_initramfs() unblocks), mount a fresh tmpfs/ramfs on /root,
pivot to it and MNT_DETACH the tainted rootfs (rootfs sits on nullfs, so
init_pivot_root(".", ".") works as in prepare_namespace()), then
re-unpack the built-in initramfs. Requires no guards in umh or
firmware_loader, and allows fallback to a built-in /init or root=.
Downsides: mount manipulation from an async worker while initcalls run,
and root= with rootwait can still hang if the initramfs was needed to
set up the root device.
    
Detection and error classification improvements (distinguishing an
incomplete archive from trailing garbage after TRAILER!!! or an
unsupported compression format, plus detecting truncated uncompressed
cpio and closing leaked file descriptors) are intentionally left out of
this RFC and will be posted separately once the desired policy is agreed
on.
---
 init/initramfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/init/initramfs.c b/init/initramfs.c
index 11030cc1f35d..5ef68e2b071c 100644
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -739,7 +739,7 @@ static void __init unpack_initramfs(async_cookie_t cookie)
 #ifdef CONFIG_BLK_DEV_RAM
 		populate_initrd_image(err);
 #else
-		printk(KERN_EMERG "Initramfs unpacking failed: %s\n", err);
+		panic("Initramfs unpacking failed: %s", err);
 #endif
 	}
 }
-- 
2.42.0

