Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269890;
	b=mBbQCkENLmzVU0RhblwYZxULPHrOnzClOq2eeAxdUBLOzy2LXzthR1jxpGqINK4QZmQg
	 qO9sO3uai38iqBtZ9XqqpOJKOI1cAQi/7FhCuIDrj8GUZlLPLZfaPcdWKynGcxNNHDJ0t
	 a2noeAAmPaN3/NtJRhn0lN8DFa30X3wXhfi6kV/stSXPcWCGTt2tW56WQ7Ij0o/sxOi3O
	 r6krbVunM6Hg1UnmZfDn453ak1YIcrtZu06hBSXAfkp5LmfavCFNuSKVFeHbYnGlYBXn3
	 Stof+26GOwSeEnaG5crA0b3K85FNLvOddxeBhbuYqLFLHZ/MyaRxA8Wr8lhaf4HDa8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269890;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=9fuS/F06sAVk80Y/NPp6a38we4o3aZdbOvDOa5t9kqg=;
	b=GKWKc8CHGZBC7sRf5WxZ4ycjM3WHzL5x86Mrl0AAhJqm6006OzRvS7Bhv9T2Qtz8mNZJ
	 ZpCPeHc6toeayNCo/2xbQzaBCdu8Yz85+zucEArtz1f6WY6gIN6i76OtD30NjY7khBEIg
	 tM8zR1rFbsKZzoekq8CPQAq5MgMm849UZx/OMlbn25G/AlVEVKCNz/+krwUlq1Q9hWGzE
	 u8YMRM104A1NDe4kbVj1UxUuIJsGIscAHcsnzb9gzPDUzT1R6bA31uB+2AVw9QbNDQgGZ
	 eiCukdqmV+h5es8zrZALi1cg2bQV0wjnZFNgVcJPYBOiyFOeIJHXXlc4BRm2JjU8YTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=vqzfjkYh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HwN3Mx7f;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA62606A338
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA62606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=vqzfjkYh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HwN3Mx7f
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8DB4B7A00CB
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 22:51:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269887;
	 x=1796356287; bh=9fuS/F06sAVk80Y/NPp6a38we4o3aZdbOvDOa5t9kqg=; b=
	vqzfjkYhXUw+5+HI0Mtvt11gi87pMQ5UQ5KahHbTqVdeXWrVTNK+cYLQVnliA5oM
	p8MbYk0bllvLonJ7gTwj+T0hmYOqkVgZuHF+Uasr6awkEYrCeQ62mO/LEFrqwAfA
	okMVs2+z+ATxsp1EuogYF2ZZ+RyeKjPn0Km+x2fY5bcodJ3GxMRy5FyyrgvVHGF1
	AmVYbJM5PnWbxCPwrjIiMwvGrRgMk9JhvPXeZg/1DYYRuu5jtGc6osxsBzFp3DX9
	TaL5NJAhb+CFOwQsTI9KyCrnc8tRcO7Y6BLHSSuKpoxK615xks1Oy7To0tgqXX3+
	qiMhczxHKQYXoN8Oj5FWOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269887; x=1796356287; bh=9
	fuS/F06sAVk80Y/NPp6a38we4o3aZdbOvDOa5t9kqg=; b=HwN3Mx7fewhauj649
	zqUae7tL0ec04VYahjk/KEc9YQypY2Z3tXWEs1p5Xz/c5pzMVGb3n0wM/mYYz+Ab
	shtymHFKvJ3CD9zI/hdQMY6OdOUUsbUlfqB4efllxSP8JRMeBWjcBk2XB6UedfJF
	LgmSRairv+exGKxK3KUaYg2z7DiRf44353EHowXgU1PKM5TuUUyFJngnBuQHh1EH
	xCfQ9GAZ/6XXojXrzwbW99N1/Fe9FfcTOXtrC/2sn7bcruhobh6/roYkSYUV3Vl/
	/fLJXGmnq8cpKZh1sQU+KWLTajMA0TncLi63VzSF1euwiYp7YVKPNH2FQLitUgA+
	caK8g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269887; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:p0jM13jvZ2qRvyilKqyXOLHmCbSwYHfFgQUyfYaTl8VDM6K
	7tauic6zrgERJidm7HwSdXdH85NIwU6ZTxGuH5Hq/1qnvxjBevdCZ1wrXGmjO6+w
	LKNIWuM+nhTcS2NuNNWdt2lKYeq/Ma8Y6uOak1/bKyanrzqvuJjdVZi8InTX/u+A
	iIcEzDf3WZ9To+HK9jsYjT3k622jME3i0peoHZNEQFEdAwxHOKJ56MkV0dBhMBtF
	vQoaxcIZOjSaI0+z8KkoO6fJlmGj4bEIdi8fOAzmxsW8TpzEe9smQ7o22yIQojQz
	9Zdh7AHtB7oAV0u+OczdRixiQg99NBM6aghgG9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:n1u+H64KnmVtWY+Q5jeJ+6nD5oWeKwppKqzgqx1VSCk=:pszPgL4GEv9uiHVkRvJMLCyKVx/q7V/Kh4HPnPP473E=;
X-ME-Sender: <xms:P-cQawnMYxdzDMtarMBJ8cm6iPy501cIXOLPnnvTAGwAXxRICSylJg>
    <xme:P-cQa7pgS0Jec_bLHFpiA1d6Hy--skqSeT2NlN44E1JNSxIqrKYI1ftqdIOSFgEJo
    BlC9M0Brow8VdIAY07SbszIZz6eKYOsWuupwWsK_yD-Xs_glQ>
X-ME-Received: <xmr:P-cQa6CEyDL_89UsKIVkHCwaEnldvN08aamTaJSYUovtaoiF0CiNoLPWyDf429HrnkCIFV0VEYf50_ZELqFKEvbVl9v4GiQ>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4gZ
    /69daYQGD9tJMboEAkrRKKwgRN4jVoqBGkK5weDmrAApGUfMnRzbG6BL2FR4Iq5e30ecJb
    snWhEzaYGdSbrD72xdJc3Yk19nIyKlq6uIkPC1NqZYYagBZXjAK0A5tTDtYbOjuZQr496Q
    0kV5fHBJA/Ys41yHB2VFgV98neuh5khmyB1Ls81nd4cBJ6XdaeXpKR/I7YKKRw7YQjYRbk
    WOfsBVGRCoNyAG6Q5xxEC0sBIbymzc3cpYtlCQ5aOWPVFf5QlmwAUC8SlKkQyrNbUGrVSM
    LNLc3V1l1h/V+ievAr3M36NV2sI5j8zABNZuOMIZ3OUvaiHDxcjLJtHx3k/w
X-ME-Proxy: <xmx:P-cQa2F1tvxlh0jj6CCvVScmgKBqxV8nI_NU9L7Fiic-umFv6cPLOw>
    <xmx:P-cQa822GyFZCQ2ICmkJ7ToeMCAruT_ONYk9WJT2-J7vXjChtDjpsg>
    <xmx:P-cQa_PUA3Xy6ezSO0RYjoGN8lNIQT2VKdPJSeAA5jA3chmkgbZ5tA>
    <xmx:P-cQa0YLkRfigZUeFoM1r8lrc8nUFS8Pj3LUxmc3S8vx-DI15ABbXw>
    <xmx:P-cQa9pDgEcKFl3tBdTCKaNxI45PYUyZLo6j86TRhQPTXu6nzoYZy-6z>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:24 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/9] vfs: introduce d_is_negative_acquire()
Date: Thu,  3 Dec 2026 14:43:03 +1100
Message-ID: <20261203035012.3171433-2-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203035012.3171433-1-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

As discussed in
Commit: 2fa6b1e01a9b ("fs/namei.c: fix missing barriers when checking positivity")
d_is_negative() is only safe when the dentry is locked against change,
either by d_lock or parent's i_rwsem.  When not locked an acquire
barrier is needed.

A recent change introduced a new use of d_is_negative() is a non-locked
situation.

To make it easier to get this sort of thing right, introduce
d_is_negative_acquire(), document when it should be used and when
d_is_negative() should be avoided, and use d_is_negative_acquire() where
appropriate.

Fixes: 98b6cf102b35 ("namei: test for a negative dentry the way traverse_mounts() does")
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/dcache.c            |  1 +
 fs/namei.c             |  8 ++++----
 fs/overlayfs/namei.c   |  2 +-
 include/linux/dcache.h | 34 ++++++++++++++++++++++++++++++++++
 4 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index a438a7de43f0..af67582a0a7d 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -427,6 +427,7 @@ static inline void __d_set_inode_and_type(struct dentry *dentry,
 	flags = READ_ONCE(dentry->d_flags);
 	flags &= ~DCACHE_ENTRY_TYPE;
 	flags |= type_flags;
+	/* release matches acquire in d_is_negative_acquire() */
 	smp_store_release(&dentry->d_flags, flags);
 }
 
diff --git a/fs/namei.c b/fs/namei.c
index c79eecffe4ac..3dc2cf170aa2 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -3329,7 +3329,7 @@ struct dentry *lookup_one_positive_killable(const struct mnt_idmap *idmap,
 	ret = lookup_dcache(name, base, 0);
 	if (!ret)
 		ret = lookup_slow_killable(name, base, 0);
-	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
+	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
 		dput(ret);
 		ret = ERR_PTR(-ENOENT);
 	}
@@ -3364,7 +3364,7 @@ struct dentry *lookup_one_positive_unlocked(const struct mnt_idmap *idmap,
 {
 	struct dentry *ret = lookup_one_unlocked(idmap, name, base);
 
-	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
+	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
 		dput(ret);
 		ret = ERR_PTR(-ENOENT);
 	}
@@ -3424,7 +3424,7 @@ struct dentry *lookup_noperm_positive_unlocked(struct qstr *name,
 	struct dentry *ret;
 
 	ret = lookup_noperm_unlocked(name, base);
-	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
+	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
 		dput(ret);
 		ret = ERR_PTR(-ENOENT);
 	}
@@ -4830,7 +4830,7 @@ static struct dentry *lookup_fast_for_open(struct nameidata *nd, int open_flag)
 		return dentry;
 
 	if (open_flag & O_CREAT) {
-		if (d_is_negative(dentry)) {
+		if (d_is_negative_acquire(dentry)) {
 			if (!(nd->flags & LOOKUP_RCU))
 				dput(dentry);
 			dentry = NULL;
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf60254888a..8fa8c168dd50 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -216,7 +216,7 @@ static struct dentry *ovl_lookup_positive_unlocked(struct ovl_lookup_data *d,
 	struct dentry *ret = lookup_one_unlocked(mnt_idmap(d->layer->mnt),
 						 &QSTR_LEN(name, len), base);
 
-	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
+	if (!IS_ERR(ret) && d_is_negative_acquire(ret)) {
 		if (drop_negative && ret->d_lockref.count == 1) {
 			spin_lock(&ret->d_lock);
 			/* Recheck condition under lock */
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 1d03b3c6e081..7c03a862f675 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -498,6 +498,16 @@ static inline bool d_is_file(const struct dentry *dentry)
 	return d_is_reg(dentry) || d_is_special(dentry);
 }
 
+/**
+ * d_is_negative - test if a dentry is negative
+ * @dentry: the dentry to test
+ *
+ * This should only be used if the dentry is locked against
+ * change, either by ->d_lock or by parent's ->i_rwsem.
+ * Outside this context use d_really_is_negative() if the sole
+ * purpose is to determine if it is safe to dereference the inode,
+ * or use d_is_negative_acquire() if the context is more general.
+ */
 static inline bool d_is_negative(const struct dentry *dentry)
 {
 	// TODO: check d_is_whiteout(dentry) also.
@@ -509,6 +519,30 @@ static inline bool d_flags_negative(unsigned flags)
 	return (flags & DCACHE_ENTRY_TYPE) == DCACHE_MISS_TYPE;
 }
 
+/**
+ * d_is_negative_acquire - test if a dentry is negative, with barrier
+ * @dentry: the dentry to test
+ *
+ * This should be used if the dentry is NOT locked against
+ * change, either by ->d_lock or by parent's ->i_rwsem.
+ * In a locked context it is preferred to use d_is_negative().
+ */
+static inline bool d_is_negative_acquire(const struct dentry *dentry)
+{
+	/* acquire matches release in __d_set_inode_and_type() */
+	return d_flags_negative(smp_load_acquire(&dentry->d_flags));
+}
+
+/**
+ * d_is_positive - test if a dentry is positive
+ * @dentry: the dentry to test
+ *
+ * This should only be used if the dentry is locked against
+ * change, either by ->d_lock or by parent's ->i_rwsem.
+ * Outside this context use d_really_is_positive() if the sole
+ * purpose is to determine if it is safe to dereference the inode,
+ * or use !d_is_negative_acquire() if the context is more general.
+ */
 static inline bool d_is_positive(const struct dentry *dentry)
 {
 	return !d_is_negative(dentry);

base-commit: 84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
-- 
2.50.0.107.gf914562f5916.dirty

