Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331687;
	b=OCnj+0kGWTfbRAQeotQ7SyoXlnSHFENtosHYLgRbnqRkKZiR9I6d0JyDdyPgPTfk1fES
	 AR9I8dNHiTH3kZF560ee4/r2hPxrrMzDi2Zuj/IDmzOdPnX2A9XVfX8wWsEEFnWuRLtDx
	 LjQmOynr8+vDB/6FJBdixTceS3u6OPdGv1p/RueCnnek7jr6ZG3c7rdOooZyHCUyB0woH
	 JppsPgE0SruZruECg/tryIHCczd6C+ybmA2doeuGGYtKS9ZyWtsmvktdkAR/Gm3R51BWF
	 hca3Y+X2G2FUFSevhZIsH5KhxUk/M+afsPhyEzCa5KJByJmHwbRaBNIRjc6tFYB7VmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331687;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dF1KCKxhcHgHTZ9JhPKEK7Z2UEeZI13J6Cke2d6QjxE=;
	b=tdDf2HAGkyc4hBI5nNq4JfjCPO0zHTDGU25U4Dx5a3W6uRGSl/ysRUU3Zb9pa1t6k6kJ
	 O9NOWqLWt0fvDPawMbqajFyi0DBddHgRpxGQfniizIQdXcSQN+gYtIJdAgre6k1qyWkaA
	 f387qsvnt7Pz6FebUI2eyJyEw+pjG0GGUOkHikcwyZokEv7M+foRA9Iit425ilHPqIoz2
	 DGowl50S77cShZLwBJ8vzoSOzTNbj6wrbAJLUcmRMWrbS2MfK8SDzqQ6DJNJ6TKaAtitL
	 PRRH8y4b0eat8udMxY0v6rT8mHq+cJ2x06yKGIYAgCyouZGYJebNLJb6/4DWVPyr20w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=u+IP39I+;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fhA2r7AL;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253FF606A691
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253FF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=u+IP39I+;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fhA2r7AL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331684;
	bh=FOZT5tWgmA75y4hsk7pf7QdiLcN8gBod0kJEKEHBuKg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=u+IP39I+cuMVFw1fHaTjVghCxzf03UdhJCCTkxEw4d+cU1wBMxNmUQXpD/dhbSa6J
	 L5YsZxKs3xdji43WcAnz6DOIvUDVh690wAPKafvqcjJehegSzg1z6ENwkeQYO0t300
	 aPtv10e6RBR4S7Eu9vgPNE9ysH94T06JsWHBLXBCv0SDuROyv2VdHJYH5SJAErcWM8
	 +6BTzPJ2kNmiLYC3qPD11MJk/oGM9mIfBpC0+70aerd7/h0dPly1aQKRpOFX46hr28
	 jUT1TEul9nhU08CYFQwE/BDs6uwqN71azRxGgYUuuapG/E5Ne0L5gaZrebqMmhoC8h
	 fs16Fnx5+dsWA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 6DQilLX7Taqxo4Zx7oTBXQ
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:48:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331684; bh=FOZT5tWgmA75y4hsk7pf7QdiLcN8gBod0kJEKEHBuKg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=fhA2r7ALdEannzeTIXsWU5XEDKwQ4jyP7g+UnwY3+JbFlJOcTjgHHU8A+wrP7kcqV
	 Yx6EgpmdHVEIIFo4Qqt4fKBU4+4zvLvtRUb9qjRiCec46ZE72PRXiiukIkHRCcLM1Q
	 2TZLmOMmKLwxDTOV69s3lQVT0xdvA36TlnTQcpRGDlUvCgv+PUXWkV/yDEpw9ZJ1Kq
	 aP1UuwkCT/cE8zp+j/+ITduyNLxWlZpySFIGAOB5MvC8uTUniCiMJjmAFPtNjrCNY4
	 PjGQWnAXUHnLR64tVicGef8BwHX5qRJCyLmJ+lYTPS61fj3X/6FzS+6WOMcGoDcrut
	 wya73aLNMcA9Q==
X-Session-ID: bxCiL3avTcihpXa6TotBxg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: AdYlKoblFqJZ+HmdaAUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id bxCiL3avTcihpXa6TotBxg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:48:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Sergei Antonov <saproj@gmail.com>,
	Hin-Tak Leung <htl10@users.sourceforge.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] hfs: descend to the first leaf for a key before every index key
Date: Tue, 15 Dec 2026 19:48:02 +0900
Message-ID: <76ef69d3edc5beab4f218243adce0f25e6d257b3.1797302738.git.kyuwon.cho@skku.edu>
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
(tree->leaf_head), but the leaf has no known parent after mount, so
hfs_brec_update_parent() returns without updating the index key above
it. The index node keeps the old first key, and every later lookup of
the new key stops at the index node again. Later inserts of keys that
sort before the old first key also go to position 0 of the leaf,
whatever their order.

On a valid volume with a multi-level extents overflow tree, the first
overflow extent record of a file whose CNID is smaller than that of
every file in the tree is inserted this way after mount. Later
extensions of the file fail with -ENOENT, reading it after a remount
fails with -EIO, and fsck.hfs reports "Invalid index key".

Commit b4cc0efea4f0 ("hfs: fix B-tree corruption after insertion at
position 0") fixed the key passed to hfs_brec_update_parent() for such
an insert, but the update still needs the parent of the leaf to be
known.

As in HFS+, keep descending through the first record: __hfs_brec_find()
leaves the offsets of record 0 in fd when the key sorts before every
key of the node. hfs_brec_find() then returns -ENOENT with the first
leaf, fd->record == -1 and the parent chain set, as it already does for
a one-level tree, and hfs_brec_insert() updates the index keys.

Check the result of __hfs_brec_find() instead of fd->record to stop on
an error: unlike the HFS+ version, __hfs_brec_find() does not reset
fd->record when it fails, so fd->record does not tell an error apart.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
A reproducer is available on request.

 fs/hfs/bfind.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index d56e47bdc517..391f25ca41bb 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -147,8 +147,15 @@ int hfs_brec_find(struct hfs_find_data *fd)
 		res = __hfs_brec_find(bnode, fd);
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

