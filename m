Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134720;
	b=UQuxMRGxXVjV5QF1ljqneah/RQZ+znyb3xeZOSz6EoDwCYfEK1BgFLLM/46bnSuSatPK
	 fp7Eyvx7e2DYxs5yDSppNhpGGNpu7zRj/GERRUrmSqd2TgrF+bPYmJtBr5bJEZviei3Ou
	 xE6CpsmWcNfEwNbxJclm1Q9qstgI5uA/t3j+gWzt+bQYLrQ59uyRdcoF6lELoBRX+DPOQ
	 kO/c0uAPdgZ/7DZ3wg/hOxwO3mOnJwKJyuAconnsNl4cIBosLzhCvfOeBbFbc1oxUpeUm
	 Fauc4M5uvMBWRaDo8RvWs7HmcWKZIuN8vpb5iEbKaimZnAQUOnEhTjfBRcq1yWmIatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134720;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=tJUQ1tYTPFLrSYWH4ZbPtyRet2SBeMwzw2zvSMVcA3g=;
	b=s3XPN/4vWoWKvr9xhrBQO26xMZhtpeI4eXSXZuPoHuf8SmdxZie25PYF/xO+MDknUVPZ
	 7lJEfJPRwjEWd7iXqXItTnNeCyWOGCB7akhdPKHU0H38EC0p5vqexkEseQk40vs8hyJH1
	 h5huL/Y1C4SP5xsa9QARrK2wzMehCVe76IWn3fJmSXLvnJbOSGcZhREqrEBysV6nd5YHy
	 whjWVkgeP+iqVA5cH7ZsXS6brnTi6Dx4S+0MFvcCHGvAN3h9JlB33K8AQgD8+A7QaxTTY
	 kn6f/9aWbGKd28KdOwU7zKnerOSaLmykhTtE4Af1mY/wlgLlQzSQ29nEJ28Wl+R/xkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTVEBn5A;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E670F606A327;
	Tue,  1 Dec 2026 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E670F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTVEBn5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=tJUQ1tYTPFLrSYW
	H4ZbPtyRet2SBeMwzw2zvSMVcA3g=; b=nTVEBn5A9Bx8DAVteQQqxMWpznCWzeM
	/vQ3h6dX3dQGIP50Op2OPS8HNgw/FcaKBmj2Y8Y5USONME7c5brDM3wk69+sFjGR
	+LDCX16GgqANu3AELc76Vfb2pwpcGMqVuQtxvCO39Prs9Ql3MlsqItB0lo59OizZ
	Iz6ATX97Hse0=
From: Shawn Shao <shawnq1@163.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfs: validate B-tree record cursor before arithmetic
In-Reply-To: <fcb208044e60bbeb29eb8a6f7eeb137fd83227b.camel@dubeyko.com>
References: <20261130065609.2165939-1-shawnq1@163.com>
	<fcb208044e60bbeb29eb8a6f7eeb137fd83227b.camel@dubeyko.com>
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.11056225505429771913.1796134695.5-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF18urWkXr1kCrWDGF1ftFb_yoW5ZFW3pF
	yayFWDXr4vyrn3CrnrtrWUZr97JFWFkwsrXFn7C3sxJrZ2vr1fGF1Fg3yjvF15Grs5X3sY
	9ry5Xr90kry7ta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-nYrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwtebGsO1yslTQAA3H
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hello Slava,

You are right that the v1 check was too late: the loop condition had
already subtracted the record cursor before validating it. This version
checks the record count and cursor before the arithmetic in both traversal
directions. It preserves the -1 cursor used when forward traversal starts
before the first record and avoids an unsigned comparison when moving
backward from that cursor.

The cycle image now returns 48 bytes for `.` and `..` on the first
`getdents64()` call, then returns `-EIO` on the second call. The control
image, which changes only the empty leaf's `next` link to zero, returns the
dot entries and then `-ENOENT` promptly.

Tested on Linux 7.4-rc4, commit
7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU 6.2.0.
The x86-64 bzImage build completed. The initramfs, kernel configuration,
updated patch, and console logs are collected here:
https://gist.github.com/shaos26/06dc92e4840aef9766cd82b8c644fe16

Changes in v2:
- Check the record cursor before arithmetic in both traversal directions.
- Preserve the initial -1 cursor for forward traversal and handle it without
  unsigned arithmetic in the backward path.
- Widen the negative count before negating it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Thanks,
Shawn Shao

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index d56e47bdc517d..92dab12dff40a 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -185,16 +185,34 @@ int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
 	struct hfs_btree *tree;
 	struct hfs_bnode *bnode;
 	int idx, res = 0;
+	u32 move;
 	u16 off, len, keylen;
 
 	bnode = fd->bnode;
 	tree = bnode->tree;
 
 	if (cnt < 0) {
-		cnt = -cnt;
-		while (cnt > fd->record) {
-			cnt -= fd->record + 1;
-			fd->record = bnode->num_recs - 1;
+		move = -(s64)cnt;
+		for (;;) {
+			if (unlikely(!bnode->num_recs)) {
+				if (fd->record != -1 && fd->record != 0) {
+					res = -EIO;
+					goto out;
+				}
+				res = bnode->prev ? -EIO : -ENOENT;
+				goto out;
+			}
+			if (unlikely(fd->record < -1 ||
+				     fd->record >= bnode->num_recs)) {
+				res = -EIO;
+				goto out;
+			}
+			if (fd->record >= 0 && move <= (u32)fd->record) {
+				fd->record -= move;
+				break;
+			}
+			if (fd->record >= 0)
+				move -= fd->record + 1;
 			idx = bnode->prev;
 			if (!idx) {
 				res = -ENOENT;
@@ -207,11 +225,30 @@ int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
 				bnode = NULL;
 				goto out;
 			}
+			fd->record = bnode->num_recs - 1;
 		}
-		fd->record -= cnt;
 	} else {
-		while (cnt >= bnode->num_recs - fd->record) {
-			cnt -= bnode->num_recs - fd->record;
+		move = cnt;
+		for (;;) {
+			if (unlikely(!bnode->num_recs)) {
+				if (fd->record != -1 && fd->record != 0) {
+					res = -EIO;
+					goto out;
+				}
+				res = bnode->next ? -EIO : -ENOENT;
+				goto out;
+			}
+			if (unlikely(fd->record < -1 ||
+				     fd->record >= bnode->num_recs ||
+				     (fd->record == -1 && !move))) {
+				res = -EIO;
+				goto out;
+			}
+			if (move < bnode->num_recs - fd->record) {
+				fd->record += move;
+				break;
+			}
+			move -= bnode->num_recs - fd->record;
 			fd->record = 0;
 			idx = bnode->next;
 			if (!idx) {
@@ -226,7 +263,6 @@ int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
 				goto out;
 			}
 		}
-		fd->record += cnt;
 	}
 
 	len = hfs_brec_lenoff(bnode, fd->record, &off);

