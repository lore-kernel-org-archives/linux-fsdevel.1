Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331686;
	b=WDfK9NNcz9hrQzDUPegloA5LTbM6CBsBHGrQAm/NppMwoCd8iOiigD5UMF1QGfr8clx4
	 cql5B8NvAFQlkm0E4CbSpxN1jwiknrQBkGwClfappmDWuJEZtOzwqKKEMu5jYU0Ji7yCa
	 c+ynO3C37roSb/IjWJniZMVnZyP7SSYe0UB2shWjMkYqtDCIn7r3GDtkyasgIouAAVfLz
	 PuoEUZpwAHZzZKYRSb0E29IFI83idwIsM2kD2cnmLXi2LTZK4VBWDQWeBlHp3Lgq90O3e
	 c9lPC+0xXKGC1iaHT1ReFSk4EHSKfT5o5ZY/3orzAUXdG0ZrgTr/PHENbIF/xjg9/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331686;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sTOEGVstPhY4fQNOgQDxek6wkPLg21h78ATR0DvbTX0=;
	b=2pQLgZRIQ8EeGLGHjeEzUwaIsiG8xfVjQDXQuaTonKFPgph6SLkr04F0NouYkTChXN/o
	 z0lq4WmvPwf9Pkqqi/LsJDitVn8xiiInpXKiqnvlVLfTLqrvKtG69NtGI39/6TAwTudF0
	 ChL8LqDdJoVotBeHZRBGOIJBhEL7b98kGvPDMBXEO0Agzsj+ZU7WuDOt5lYf4VL9RipAu
	 B+Ffrily/HL/v//6luseKsZC2vWDarSuKOLZ+I3EVieGfg2Qt5mBsDrYCwXXCS4p3X8FK
	 axTsLTg5ZFCqmdU/NA6JnszaH58fZi9qS97wQt/Bk3PuyT8Ov/VyohhRtvsduJQJ5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=I1LfKAnJ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FlnWjc01;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F34606A6B4
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F34606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=I1LfKAnJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FlnWjc01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331684;
	bh=pacpSKG0ubK/oYXi9+IhQucjxG1Jd5MmUmrGwzIn7pY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=I1LfKAnJTqUIX7rLjLr9JLloQUsxkUEL10wQy5ZjlWY1v3e36ZrstJxGWd6TWRm0/
	 CuhxOmWtoXNzN04gkK3VQTHvg4u6TgkLbCuVihytefudpIbXkPbRaa7Q0cNt/kA/TB
	 30UQjI9jxmnPA4/cfVEOZjVOgyzk+FxtaBet1n8ajNGMm1WEt/bMrSUaRXvYiILMOT
	 0dkPgl+ULG8M4qEAbn4wFqtIio0xiR3N4GgL5IRFaOoTJcGgMXmKl0BaoCY9ogRpkE
	 n5Rl/uoL+cTpiuEFTrMzL2Y7TIRb1fvNS3g+P3+jhy+Jfmpj75LBU7ca6ovB5mvdXv
	 xxNBdFEhRK0bQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 7-XY6M8PQi6IW5dOoRmtSg
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:48:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331684; bh=pacpSKG0ubK/oYXi9+IhQucjxG1Jd5MmUmrGwzIn7pY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FlnWjc01scZjn3gU3Mquz0itVnB+AJ9PxU5F/ENSRE7d4DJE4oGlZtqTWSXcuDZRN
	 TsrNAl9GZomjrPODLA4GIX1lLKKvU6XKsIofME5BlHwZZH/gDNldts2hEwe1Oi5Ee2
	 fJ0UxfB6EMbIVQxHAiy6xQkPDn7OpBpyQTY1oSXvmIyFibTsFvkmrboFxff738w/0c
	 8A7fDAqMiPq/V5cRG+fy2DXgecqboNxb6dDwguY/oGFF51Hq9VZUxeyOvPRWxnE7ID
	 +CRyRqg3mp2sgCRu4SEcOsaEDCqghY8KWwI27HQw+0cOcWs1sAmAgfg8TCLTYT/UG+
	 ozOIkF/EkAtFg==
X-Session-ID: j0ajJ0RcSvikfW41qi1k4Q
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: AdnlKoblFqJZ+HmqaAUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id j0ajJ0RcSvikfW41qi1k4Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:48:03 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Sergei Antonov <saproj@gmail.com>,
	Hin-Tak Leung <htl10@users.sourceforge.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] hfsplus: descend to the first leaf for a key before every index key
Date: Tue, 15 Dec 2026 19:48:01 +0900
Message-ID: <0a0d37fa3c501dfd58756b92a2ccc8ccba935601.1797302738.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797302738.git.kyuwon.cho@skku.edu>
References: <cover.1797302738.git.kyuwon.cho@skku.edu>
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

hfs_brec_find() stops at an index node when the search key sorts before
the first key of the node, and returns -ENOENT with fd->bnode == NULL.
hfs_brec_insert() then inserts the record at the start of the first leaf
(tree->leaf_head). This changes the first key of the leaf, so
hfs_brec_update_parent() has to update the index key above it. But a
bnode gets its ->parent only when hfs_brec_find() descends through it.
After mount, nothing has descended to the first leaf yet, so ->parent is
0 and hfs_brec_update_parent() returns without updating anything. The
index node keeps the old first key, and every later lookup of the new
key stops at the index node again. Later inserts of keys that sort
before the old first key also go to position 0 of the leaf, whatever
their order.

This happens on a valid volume, after mount, when a file whose CNID is
smaller than that of every file in a multi-level extents overflow tree
gets its first overflow extent record. The next extension of the file
fails with -ENOENT, reading it after a remount fails with -EIO, and
fsck.hfsplus reports "Invalid index key". In a multi-level attributes
tree, the first xattrs of such a file are set without an error but
cannot be listed or read, also after a remount, and fsck.hfsplus
reports "Keys out of order". Once a lookup has gone through the first
leaf, the same inserts work.

Commit 98cf21c61a7f ("hfsplus: fix B-tree corruption after insertion at
position 0") fixed the key that hfs_brec_insert() passes to
hfs_brec_update_parent() for such an insert, but the update still
needs the parent of the leaf to be known.

Keep descending through the first record instead of giving up. When the
key sorts before every key of the node, __hfs_brec_find() leaves the
offsets of record 0 in fd, so the child pointer read below is that of
record 0. Errors from __hfs_brec_find() still end the lookup.

hfs_brec_find() then returns -ENOENT with the first leaf, fd->record ==
-1 and the parent chain set. This is what it already returns for a
one-level tree, so the callers handle it: an insert goes to the start
of the leaf and updates the index keys, lookups map -ENOENT to their
own error or check the key they get (__hfsplus_ext_read_extent()), and
hfs_brec_remove() is called only after an exact match. The leaf_head
fallback in hfs_brec_insert() is now taken only for an empty tree.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
A reproducer is available on request.

 fs/hfsplus/bfind.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
index ca9813f58a6d..1a0d6a4e7f67 100644
--- a/fs/hfsplus/bfind.c
+++ b/fs/hfsplus/bfind.c
@@ -192,8 +192,15 @@ int hfs_brec_find(struct hfs_find_data *fd, search_strategy_t do_key_compare)
 		res = __hfs_brec_find(bnode, fd, do_key_compare);
 		if (!height)
 			break;
-		if (fd->record < 0)
+		if (res && res != -ENOENT)
 			goto release;
+		/*
+		 * A key that sorts before every key of the index node
+		 * (fd->record == -1) belongs under the first record, whose
+		 * offsets __hfs_brec_find() leaves in fd. Descend there, so
+		 * that the leaf gets its parent and an insert at the start of
+		 * the leaf updates the index keys above it.
+		 */
 
 		parent = nidx;
 		hfs_bnode_read(bnode, &data, fd->entryoffset, 4);
-- 
2.43.0

