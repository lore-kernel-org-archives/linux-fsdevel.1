Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437236;
	b=QAKBUpEtR2G9H7eOSPoiTU8d9Hk9mZhWpdwXwH5EISrt1iZnNApverebLHoR/XvwuKEt
	 ow7hW3DDSv6ag6SvEdTlxxKmyNpXFFdYE7VyaQCRNnJxt3qNXe3Jiqi+rZV36/0DEY6pC
	 KGN3pgp10DWFoxcHhAiqQ1/1odCGveqdCsyAVgb6Qtd9YpP5Ph9YCdHbAgq0Q2LALZb1a
	 QhsdesdEdN3TSxVg1OG13SYon0Lt0BOWbHAmJ9ahHyti4FmbyMnsMPZGYEFZ6wxvaalrh
	 CJS6egeSLE0NnohG1a3Z1uqmX/XmLqB97jTJ18p0OxAFNfv7TBRMalL7MERS797wSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437236;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I9zFpp6tuGWGa5oW5nPrwiqRb+FQYc2/ybCoI/E14Fw=;
	b=aOZUAtWfiUMTZDo2n65Uu/W2zkZdgw0DQGPB17QABx2ZQFx9mJrw5UGPZUFuIJTV3mJM
	 7irEiIUp/NlfLHo+3oTZotA8J77mil6bSzBu5SB0Ksx3mx0apoAK0YFMekyjdFsWPVbea
	 iKr1X7fPqfvEHlOjt453Px5fAtF2jP/VLDOEEwPQd5P+vX01kE2ZczBYkRbBFPJquJnU4
	 n1fWlT2s+As96jfKs6Iid6A7zBJxEoFGXrN4MaKlI1wK0SJ7KfiHJTz/THtQamfFJkCim
	 m3TF/aJ6jaQvHwWU7U6bvyp0bi+LCrSH/UW2+G6dzW3bEvUxfOWZnGPTl4V05bAyoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NXb5kClI;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PCVAGabQ;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96DD606A6A6
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 16:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96DD606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NXb5kClI;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=PCVAGabQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797437227;
	bh=j9Bf6bitj3jyad/ciIxjrrAIhaLfzf4WJuFGjaRbHY4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NXb5kClIUH1Rn73dHWzkjAhPF+e1GE2z8pKl0B2Va5ArahN0VwjyopydgVt2RBOwR
	 yxcMlrsjZa1twnAmUsuoWu/CNVmAxHh8+vHnSiAXHlhvvQ+VNxZq5cHU91dtetpyXq
	 kz1SFgKMBK2mlzUmxxb27OcDikj2Koy/Mhlj2b9Oe2UDGTl6qP0ZIpktfKz/Vns+qQ
	 Mmpq3Wb2i96dkUlcY51XLci8rt5+XPXTGGEpyCdebb18XdnMbIVW9O1uaT6RTp7aqy
	 7g2p7XE5ow0hL26JXYRB2KPr8xnLecaiP1tAeb0BrMMM2ZnRi0fVsm7Sh5CrKBqPF/
	 pV1OLcbND25lA==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id M0cZOofoQCapREvf30u5-A
  for <linux-fsdevel@vger.kernel.org>;
  Wed, 16 Dec 2026 16:07:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797437227; bh=j9Bf6bitj3jyad/ciIxjrrAIhaLfzf4WJuFGjaRbHY4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PCVAGabQEfv/suozxHP4ENPHZINB4ZqWf4MJfKt/HwbsOD+n8tCpPVjh9kG430TFV
	 Wtguav9f1e8WabwllFgkMonp2hFRP9xD/gi+sdmlRQ3kTbkYs/ikiRZdc+XCUPV36o
	 PzW8inN7tjlFJuIyQkKt7w4glx5mygDn/x01ciQrydm5lqi7D1HVtjeL3BKlMX3rbT
	 YdGZZnnWc/bamtxOcuR9qbCSM8eMAYtJ8E1uWuzzQ32xjtObcm7yIJOZu/nIzo/KJQ
	 VQ2z5tAzji4KEwWqXnuztJz+s/KpYY/HxYfyPwY/O0LZgnKoPyG4VEwetj4peDHlON
	 1nBl7VHqH6wmQ==
X-Session-ID: wKzYknjuSZStPWl4RMw8+A
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdKmFAblFqJZ+HmrKo2d+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id wKzYknjuSZStPWl4RMw8+A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 16:07:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND] jfs: validate directory entry name slot chains
Date: Thu, 17 Dec 2026 01:07:06 +0900
Message-ID: <179743653918.1705249.15836874269447013909@skku.edu>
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

check_dtpage() validates sorted table entry heads and the free list, but
not continuation slots used by entry names. A corrupt external directory
page can give a long name a negative next slot. ciCompare() then follows
it outside the slot array:

  UBSAN: array-index-out-of-bounds in fs/jfs/jfs_dtree.c:3462:34
  index -128 is out of range for type 'dtslot [128]'
  Call Trace:
   dtSearch (fs/jfs/jfs_dtree.c:3462 fs/jfs/jfs_dtree.c:642)
   jfs_lookup (fs/jfs/namei.c:1464)
   lookup_open (fs/namei.c:4536)
   path_openat (fs/namei.c:4774 fs/namei.c:5013)

Pass the directory-index mode to the page validator so it can determine
the leaf head capacity. Walk each name chain, reject slots that are out
of the data area or already in use, and require the final slot to
terminate the chain.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
RESEND: no changes. The first posting on 2 Dec 2026 went only to
jfs-discussion, which lore.kernel.org does not archive, so this adds
linux-fsdevel and LKML. It still applies to mainline 0f2b538a0e69.

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates and mounts a crafted JFS image, then looks up a
name in an external directory leaf whose continuation index is invalid.
Mounting the image requires root in the initial namespace.

The patch was tested on v7.4-rc5 and rebased onto mainline commit
693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs
disabled"), where it also builds successfully.

 fs/jfs/jfs_dtree.c | 50 +++++++++++++++++++++++++++++++++++++++++++---
 fs/jfs/jfs_dtree.h |  2 --
 2 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/fs/jfs/jfs_dtree.c b/fs/jfs/jfs_dtree.c
index 8ce6e4458cc2..0d64fcf491df 100644
--- a/fs/jfs/jfs_dtree.c
+++ b/fs/jfs/jfs_dtree.c
@@ -115,7 +115,7 @@ struct dtsplit {
 do {									\
 	BT_GETPAGE(IP, BN, MP, dtpage_t, SIZE, P, RC, i_dtroot);	\
 	if (!(RC)) {							\
-		if ((BN) && !check_dtpage(P)) {				\
+		if ((BN) && !check_dtpage(P, DO_INDEX(IP))) {		\
 			BT_PUTPAGE(MP);					\
 			jfs_error((IP)->i_sb,				\
 				  "DT_GETPAGE: dtree page corrupt\n");	\
@@ -134,6 +134,8 @@ do {									\
 /*
  * forward references
  */
+static bool check_dtpage(dtpage_t *p, bool indexed);
+
 static int dtSplitUp(tid_t tid, struct inode *ip,
 		     struct dtsplit * split, struct btstack * btstack);
 
@@ -4381,7 +4383,7 @@ bool check_dtroot(dtroot_t *p)
 	return true;
 }
 
-bool check_dtpage(dtpage_t *p)
+static bool check_dtpage(dtpage_t *p, bool indexed)
 {
 	DECLARE_BITMAP(bitmap, DTPAGEMAXSLOT) = {0};
 	const int stblsize = ((PSIZE >> L2DTSLOTSIZE) + 31) >> L2DTSLOTSIZE;
@@ -4436,6 +4438,10 @@ bool check_dtpage(dtpage_t *p)
 		}
 
 		/* The last node in the free list must terminate with next = -1 */
+		if (unlikely(__test_and_set_bit(fsi, bitmap))) {
+			jfs_err("duplicate index%d in slot in dtpage\n", fsi);
+			return false;
+		}
 		if (unlikely(p->slot[fsi].next != -1)) {
 			jfs_err("Bad next:%d of the last slot in dtpage\n",
 					p->slot[fsi].next);
@@ -4464,9 +4470,11 @@ bool check_dtpage(dtpage_t *p)
 	 */
 	for (i = 0; i < p->header.nextindex; i++) {
 		int idx = DT_GETSTBL(p)[i];
+		int next;
+		unsigned int headlen, namlen;
 
 		/* Check if index is out of valid data slot range */
-		if (unlikely(idx < 1 || idx >= DTPAGEMAXSLOT)) {
+		if (unlikely(idx < 1 || idx >= p->header.stblindex)) {
 			jfs_err("Bad stbl[%d] index:%d (stblindex %d) in dtpage\n",
 					i, idx, p->header.stblindex);
 			return false;
@@ -4477,6 +4485,42 @@ bool check_dtpage(dtpage_t *p)
 			jfs_err("Duplicate index:%d in stbl of dtpage\n", idx);
 			return false;
 		}
+
+		if (p->header.flag & BT_LEAF) {
+			struct ldtentry *entry = (struct ldtentry *)&p->slot[idx];
+
+			next = entry->next;
+			namlen = entry->namlen;
+			headlen = indexed ? DTLHDRDATALEN :
+					DTLHDRDATALEN_LEGACY;
+		} else {
+			struct idtentry *entry = (struct idtentry *)&p->slot[idx];
+
+			next = entry->next;
+			namlen = entry->namlen;
+			headlen = DTIHDRDATALEN;
+		}
+
+		namlen -= min(namlen, headlen);
+		while (namlen) {
+			if (unlikely(next < 1 || next >= p->header.stblindex)) {
+				jfs_err("Bad next:%d in dtpage entry %d\n", next, idx);
+				return false;
+			}
+			if (unlikely(__test_and_set_bit(next, bitmap))) {
+				jfs_err("Duplicate index:%d in dtpage entry %d\n",
+					next, idx);
+				return false;
+			}
+
+			namlen -= min_t(unsigned int, namlen, DTSLOTDATALEN);
+			next = p->slot[next].next;
+		}
+
+		if (unlikely(next != -1)) {
+			jfs_err("Bad final next:%d in dtpage entry %d\n", next, idx);
+			return false;
+		}
 	}
 
 	return true;
diff --git a/fs/jfs/jfs_dtree.h b/fs/jfs/jfs_dtree.h
index dfc87b6690a9..94dc16123c87 100644
--- a/fs/jfs/jfs_dtree.h
+++ b/fs/jfs/jfs_dtree.h
@@ -255,6 +255,4 @@ extern int dtModify(tid_t tid, struct inode *ip, struct component_name * key,
 extern int jfs_readdir(struct file *file, struct dir_context *ctx);
 
 extern bool check_dtroot(dtroot_t *p);
-
-extern bool check_dtpage(dtpage_t *p);
 #endif				/* !_H_JFS_DTREE */
-- 
2.43.0

