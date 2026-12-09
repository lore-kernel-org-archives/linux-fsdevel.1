Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796777;
	b=nanv13zDCApCsBDBwRjU7wufy1qA47Sad3TAjzCDrmHN7+t3wn4a+mh/ZO3d+PwJmMw3
	 QoNIg/F7PmEDfYdONyh9DXtEgam7mDjiuDFkzCQ6sI6aVNj9o37MOMPGfXeD12uQym7yD
	 8CHkEmkQi89XbZdE8QkrLxPnN4ge1SjUv9ygfOmqm3zhhog+fOI2FKqvybPLEjOh7KtWC
	 LhY7plp73iPedqSXJVuqTIlfY02bzhkt2kxvcajZhmeYwT7FAPh+BLfhdQlW8cHv4Qbdi
	 2WeLuHlPOL9et7U3CW+jILKkEzrDb0qJheIIr2hjQFDbzuYyRUGcsooRsUJ+YDn3lrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796777;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=zhns9t9I4tbpFPtK/WSxTJW/uY+ITl3SZjEdRYsJhcE=;
	b=yzC61Mcy8WO7m3UzeG476i9miu0rzeABWvu9a4w6lEX1fBSeJCSC76o12/WML3etbR5G
	 GAtQnsbpY6pVehpJY42HzX2bkmp5Dzs54xdFpNockC0CxG/xsV5MbXyj8o0fhtL/+a+U+
	 ye3RLmU6vqMxfVTfXU0AuMKtzaZ3pQL3+Www51Rewyi7FAgcBLIq4Pe7AnXz9ztWvQ/It
	 bsefD2EjMfI3H3oVeQtjw/T6NfOuospuuyD3Pq9+pKjGnbyll2vziofRyF+RZbKS9CTKA
	 Y8GDzM3Bdb11FhhgcVIx+kXRuvjLIroQftNNX1lwFMUMhVrYLU5FgAN8lzvXMxMHVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Pt2sCDGt;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=xkRMWUXh;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F11606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 06:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Pt2sCDGt;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=xkRMWUXh
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 7C56320BD284;
	Wed,  9 Dec 2026 15:12:55 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796796775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=zhns9t9I4tbpFPtK/WSxTJW/uY+ITl3SZjEdRYsJhcE=;
	b=Pt2sCDGt7Tz1o5ExwFh6A+KDflxWGLJMmZeZgdBYW75TNOWzrNp8jDaNFsiDW8UhqIg1bO
	Iz2IuTN80DKiD/L4bhrp39xOVvPXCai+WlJ9p90cQOoGHX1Nf/zMahrz1jXqhJGn4Uz0z9
	kX3mkcqjafB7EC1l59bUSRvhFY6B2+0E2OdjdSak3aQIoVQTnilmxnqUnRPMIE8Wz9IEc1
	uzdNVimd4OMX8rUzJ/gFsPMT8Zt4qZQaA0EzT2YxdOj7rNcvKXGu7akbENJA7NYGWY3GB7
	J4oH0qgs90VSQOWLNNej8MqQyAzfS3vUCpNRlzTPzm8eQKd6asnVYO2N90Fn8w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796796775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=zhns9t9I4tbpFPtK/WSxTJW/uY+ITl3SZjEdRYsJhcE=;
	b=xkRMWUXh4pd7YuLpHOI66OX2NYG8XE7OlY6byu0299qtcnxFZ0Ldfeu4Ac3dFxYveiwb9s
	0yF23mCf/51wN5Cg==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 0B812E00230;
	Wed, 09 Dec 2026 15:12:55 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id EE249220014B; Wed, 09 Dec 2026 15:12:54 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org
Subject: [PATCH 7/7] fat: Fix write the inode without applying ATTR_HIDDEN
Date: Wed, 09 Dec 2026 15:12:54 +0900
Message-ID: <878q1zt21l.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi,

You looks like FAT's O_TMPFILE applied to vfs-7.5.misc. Please apply the
following fix for it.

Thanks.

--------
There is the small room to write the inode without ATTR_HIDDEN if
inode is already dirty before applying ATTR_HIDDEN.  So this prevent
it by applying ATTR_HIDDEN before fat_attach().

Signed-off-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
---
 fs/fat/namei_msdos.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fat/namei_msdos.c b/fs/fat/namei_msdos.c
index 14ef5d4..84b706a 100644
--- a/fs/fat/namei_msdos.c	2026-12-09 14:12:21.046020511 +0900
+++ b/fs/fat/namei_msdos.c	2026-12-09 14:13:38.763572163 +0900
@@ -471,11 +471,11 @@ static int msdos_link(struct dentry *old
 	inode_inc_iversion(dir);
 
 	old_attrs = MSDOS_I(inode)->i_attrs;
-	fat_attach(inode, sinfo.i_pos);
 	if (is_hid)
 		MSDOS_I(inode)->i_attrs |= ATTR_HIDDEN;
 	else
 		MSDOS_I(inode)->i_attrs &= ~ATTR_HIDDEN;
+	fat_attach(inode, sinfo.i_pos);
 	mark_inode_dirty(inode);
 	if (IS_DIRSYNC(dir)) {
 		/* FIXME: this sync should be done within msdos_add_entry() */
@@ -588,11 +588,11 @@ static int do_msdos_rename(struct inode
 	inode_inc_iversion(new_dir);
 
 	fat_detach(old_inode);
-	fat_attach(old_inode, new_i_pos);
 	if (is_hid)
 		MSDOS_I(old_inode)->i_attrs |= ATTR_HIDDEN;
 	else
 		MSDOS_I(old_inode)->i_attrs &= ~ATTR_HIDDEN;
+	fat_attach(old_inode, new_i_pos);
 	mark_inode_dirty(old_inode);
 	if (IS_DIRSYNC(new_dir)) {
 		err = sync_inode_metadata(old_inode, 1);
_

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
