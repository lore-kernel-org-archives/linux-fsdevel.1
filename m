Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218248;
	b=DPkBvCB2ir5WmHapIAIE0vOU7yYFsPwd6BFGLJ7t7MqAK95wYPi/O3BfCbDKdrZzrugx
	 QCzf/USlHTKLACroNY1695LW35Nq10KLZ/ceXGFKtenUL1/fap/AL0+PyHJDhI+lT+PCt
	 4gBhy7V9PthRS2Pdp0Lh1IhE5RaRszwHQKOjDYKu3NN8jNxKuXshOeUt/CfPcmCMELpdl
	 RlZq6rwBQOj6YE9B/OEjZvSj/OliyelUz+VcUZGqIIrE3+ByNqwpmYFg+TJaCQ9FMjEMw
	 wBtyRd8jNh3Sh/PF6FrOTJS/QGGn+EEJ5gZK3s9TnQQVIU/pvmpqb74Df5XyAt3KaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218248;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dmY5n1TpuG5tm+/WlAKv38cGrgrND2ox5Hz7EZElkrc=;
	b=C/n0Ut25QgcTQxW8GWZxv1cGNgHSjK3/qKbJA07oA7FrFE7CZfesa1zq2IZxuQXejxUK
	 cDRzjP1fh22RcIVcAbU40oNNlD5/iGk3dMwaK7vo46fKtJ3qmoR96ShFKQKdAJRb+wi0Q
	 KavhxSF4wOSDQ0reJqNlyagb82arTTNLVuR0gbPT7+BNfX+nNN7izbRQL6IprBqpQfzq0
	 EaxDnzTDMae9okb/+1EuF1DMREr+25lg319QsEIu/jOejug8HC8Ai9yEtEEOwN1Swtrer
	 DyweeImLVGtYxgCcq9xVFD9KJ54LpuFEtf9zt8EmDllDLgq2+MR8T7alleIx1VAsIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22E6606A327;
	Mon, 14 Dec 2026 03:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jnlhS0M6bz1yZK;
	Mon, 14 Dec 2026 11:16:40 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 3DC1240561;
	Mon, 14 Dec 2026 11:17:17 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgB3YZi7Xx9rW8T+Aw--.30033S4;
	Mon, 14 Dec 2026 11:17:17 +0800 (CST)
From: Zizhi Wo <wozizhi@huaweicloud.com>
To: brauner@kernel.org,
	jack@suse.com,
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	yangerkun@huawei.com,
	chengzhihao1@huawei.com,
	wozizhi@huawei.com
Subject: [PATCH] udf: Fix buffer head leak when LVID is corrupted
Date: Mon, 14 Dec 2026 11:06:51 +0800
Message-ID: <20261214030651.477986-1-wozizhi@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:cCh0CgB3YZi7Xx9rW8T+Aw--.30033S4
X-Coremail-Antispam: 1UD129KBjvJXoW7tFW7XFWUCF18uF43KFyrtFb_yoW8uFyfp3
	WFkayayw4DXw129FyDZF40934Sk398CF1DWF43Jas5tr4YyF90gFn8ta47ZrWjgF95Wr1j
	qrs5tr1UCw1DJ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyCb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UK2NtUUUUU=
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/

From: Zizhi Wo <wozizhi@huawei.com>

udf_load_logicalvolint() leaks the buffer head reference obtained from
udf_read_tagged() when udf_lvid_valid() rejects the LVID. The buffer is
neither stored in s_lvid_bh nor released, so the reference is lost when
the function returns or moves on to the next indirection.

Release the buffer head on the corrupted LVID path. nextIntegrityExt
has to be copied before the release because it lives in the buffer data.

Fixes: c8f1140cb82d ("udf: Avoid invalid LVID used on mount")
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
---
 fs/udf/super.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/udf/super.c b/fs/udf/super.c
index a81a8509524a..b41642936c73 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -1721,10 +1721,11 @@ static void udf_load_logicalvolint(struct super_block *sb, struct kernel_extent_
 {
 	struct buffer_head *bh, *final_bh;
 	uint16_t ident;
 	struct udf_sb_info *sbi = UDF_SB(sb);
 	struct logicalVolIntegrityDesc *lvid;
+	struct extent_ad next;
 	int indirections = 0;
 
 	while (++indirections <= UDF_MAX_LVID_NESTING) {
 		final_bh = NULL;
 		while (loc.extLength > 0 &&
@@ -1744,24 +1745,30 @@ static void udf_load_logicalvolint(struct super_block *sb, struct kernel_extent_
 
 		if (!final_bh)
 			return;
 
 		lvid = (struct logicalVolIntegrityDesc *)final_bh->b_data;
+		/*
+		 * lvid points into final_bh's data and the buffer can be
+		 * released below, so copy nextIntegrityExt first.
+		 */
+		next = lvid->nextIntegrityExt;
 		if (udf_lvid_valid(sb, lvid)) {
 			brelse(sbi->s_lvid_bh);
 			sbi->s_lvid_bh = final_bh;
 		} else {
 			udf_warn(sb, "Corrupted LVID (parts=%u, impuselen=%u), "
 				 "ignoring.\n",
 				 le32_to_cpu(lvid->numOfPartitions),
 				 le32_to_cpu(lvid->lengthOfImpUse));
+			brelse(final_bh);
 		}
 
-		if (lvid->nextIntegrityExt.extLength == 0)
+		if (next.extLength == 0)
 			return;
 
-		loc = leea_to_cpu(lvid->nextIntegrityExt);
+		loc = leea_to_cpu(next);
 	}
 
 	udf_warn(sb, "Too many LVID indirections (max %u), ignoring.\n",
 		UDF_MAX_LVID_NESTING);
 	brelse(sbi->s_lvid_bh);
-- 
2.52.0

