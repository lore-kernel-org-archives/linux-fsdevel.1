Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598013;
	b=otYGX1RnJ7QVm2asg0B3Py6aMV14gyvDWPin0P7lCr6bSQ7K0QVIcVI/n8mZkSEaqhHa
	 fVCvS1S6hmPTen+S32+qbaGRzsgyM5AcLRzSwPA1cBUcHYIa353pAmurrVZ/O6xaT/PAO
	 suuyfDHtbzBetbCqljZjHANS4IpTTk57tLtIi3zsEjnrTs1fsCmQ02HR8nPiRozhabnFJ
	 bqMNk4tQhThqCmjBuTzqfY/rvkTyfu6KIhCrktu8Qwa14Bau8zZ/z4mLgEBaAFVc1bk0b
	 SiWeY/IEDiWueCmdZoFgp1vYo5moElsJME3wq10jpqZBnzq49Adi8TfPgze5JRSXg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598013;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+ntyppE5FpvSLmt9i1mCA4OufhYD4hMqy9ScjI0z3RQ=;
	b=L5rX3WgW4Tj9yAld+Kh7R1O7IwwIj2cCRubNsqtrFl79W0K5lgygUOGvZZrFUmb/i/da
	 O/KdFsnJk8lDb/saq4ZMMDAzTf4QaNZ3R6u4uFWdGtHWnSiSmzTVuZRTAYasHmqRrRD5H
	 WPPkonsKK4cmwVBDqTz8oKIIPFLOe1122O61O7Xi+4Os5AW8TZWnENQVyPDzjcPrAJjRS
	 g7jecV1aWZ63gaZGClS3YqT4dCx5flJd0rJ73dMu6neZeUQQyiHwkK/OTtiw4vTr2OrXG
	 G+wGIfKG8CYq2xxv2RLGix1l0egr8XBikYxWZAVMmYzaQhllzSLHROsr7yRMD2dME/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lDBUEVYT;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB921606A335;
	Wed, 30 Dec 2026 02:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB921606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lDBUEVYT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798598000; bh=+ntyppE5FpvSLmt9i1mCA4OufhYD4hMqy9ScjI0z3RQ=;
	h=From:To:Cc:Subject:Date;
	b=lDBUEVYTVe0VZtXyP2m6JZ0NaR8APpYSUJLfMYtRVCaJuLm5t32qb5jxyJ5+7amTi
	 D719RQJcO22la+44O4mmZgH6mEF1Xma64H0WcFsNOcCQYk9mlUKKtWf3Gb/EIS3ug4
	 YiGCcTnnF14P+lr3ZaXDJQFjaDGpLGH1/rVPuTXE=
Received: from DESKTOP-6LNKCJL.localdomain ([2400:dd01:103a:4062::44a])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 850A2629; Wed, 30 Dec 2026 10:33:16 +0800
X-QQ-mid: xmsmtpt1798597996t0h1g62z2
Message-ID: <tencent_EE4C85A7903C3C23DA508BF3E987FBA1AE06@qq.com>
X-QQ-XMAILINFO: MbJWO7vLYgc1cV3FbS+XJ97Yb6/t9EYmS4Q1Cbn/rvjs8a4grGRxAfFANOwhGJ
	 SB7gmMK28ivepwas17jOsgokyNEYlOpMovE/q6aO+QVOE/XC7/IdBCHgzPYMJztOL1SCnz1BVTlS
	 TIi/R2WgOQe0bgDtMiQytrb3XT+JQuHVPATpmkulNbFQareN1cCvVMO8tynTdf3NujuQbOVPmyxs
	 Zl2tY6LdmY8/v2S/cFyra+hSCJYsrlDQ9tNuYElNC2Udr/uDMKCeH3NtN/qPAvOu88bVviSPSrtj
	 wn8p545t5wlDzqDjN3hck/wWx9BmMIKBDdSKqwuwhzfQH5VTabT42p8adZphD6Xoa9ZpaB08r+bs
	 wzJwKQ6t+NipiKUBmvD+is8kmf0tuiONh3jZpOcmGY5HVlHfzo61i6pZWKWuHdxTXwmckQjkyCOf
	 xXGbmu3qoK3SNyululkRocXPCUVCDUJG3Ed69ojfEuYgpPktZQ/qWA0J11IzN7cAr+bGSuJKM/sr
	 SA9gINL7tCCrh3yu6bchubrSChpprzH83+rkgkrPbxrPbGCb/+oAiJ2ae29GG0Nu0LzVhgVCkibp
	 LCcwsQ/Lcvt3kujdJaYFz+hketAi3c9nva1facia7xGNr7P+IUTxKgYj2ucmBqyc9NA2iXeyF8G0
	 m/WZq3c8zumop68aUdWYw6wzR4yhenr/N0XP4Cnb6e1HVU2Jb1PpPHgTJRuZNogwuUCG6ktCG0JX
	 Jwwa2Qj2gKBkUclfrSoKnjJkAtdEzDOIYjxvIuRXlF3RiW7QrA8RZq5B1vjkbZjdQ8liqxXk44ua
	 RXagZ642KOVo+Pi+1EgmR66UqPlnaLHQZrDqWVrZYiPjLAk5ZT1U0fRkuasHP1EdoGU2DwsaGvzg
	 jE0xN9Pv0pk/myKrZPo2YypbAZ7vzc3OUN8E9ZepSYRw1HFmcXYYfb9iQB14SP0ZkOON+RsFjNBx
	 idNA0aZd1VBxXBmIeYpJhfMHRt04EBNaOYyq/OF1M7+7m/sLcpsGpnhb8BbXJ6Ln9nsreMa6s2Ko
	 FKYHTTOVxu3XkxfIADiV0254tjy4RUX2p2ENv2WdOaCCM43ukTRKVuHEBBklw=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Jingyi Sun <1045704958@qq.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] fs/file: use !IS_ENABLED(CONFIG_64BIT) in alloc_fdtable()
Date: Wed, 30 Dec 2026 10:33:10 +0800
X-OQ-MSGID: <20261230023310.13858-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

alloc_fdtable() intends to enforce a minimum capacity of 256 slots
(1 KiB fd array) on 32-bit architectures, skipping 64- and 128-slot
allocations:

	if (IS_ENABLED(CONFIG_32BIT) && slots_wanted < 256)
		nr = 256;

However, CONFIG_32BIT is not a tree-wide Kconfig symbol -- it is only
defined by five architectures (loongarch, mips, powerpc, riscv, and sh)
and is not defined at all on 32-bit arm, x86 (i386), m68k, parisc,
sparc32, or xtensa. In fact, fs/file.c is the only user of CONFIG_32BIT
in core kernel code outside arch/.

As a result, IS_ENABLED(CONFIG_32BIT) evaluates to 0 on 32-bit arm and
x86_32, compiling out the nr = 256 floor and causing alloc_fdtable() to
fall back to 64- and 128-slot allocations via roundup_pow_of_two().

Use !IS_ENABLED(CONFIG_64BIT), which is defined consistently across all
architectures, so the 256-slot minimum applies on every 32-bit
architecture as documented.

Fixes: 1d3b4bec3ce5 ("alloc_fdtable(): change calling conventions.")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/file.c b/fs/file.c
index 628ca07dc4b1..4a1e3333853f 100644
--- a/fs/file.c
+++ b/fs/file.c
@@ -180,7 +180,7 @@ static struct fdtable *alloc_fdtable(unsigned int slots_wanted)
 	 * 3.  on 64bit don't skip anything, 1Kb fd array means 128 slots there
 	 * and we are never going to be asked for 64 or less.
 	 */
-	if (IS_ENABLED(CONFIG_32BIT) && slots_wanted < 256)
+	if (!IS_ENABLED(CONFIG_64BIT) && slots_wanted < 256)
 		nr = 256;
 	else
 		nr = roundup_pow_of_two(slots_wanted);
-- 
2.43.0

