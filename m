Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827207;
	b=jcBRIFjBGQlZPmdZTQlnUY4JmssPK3S5lGk+PNSe/VB0/KVswpK1cn8Xib4dTfeVeUXC
	 3NM906yP7YoxbBBl3GYXtpmG8RxXexblNYiP62SjgD8e8kjs9r1SVYGfn7FgHTjIk3gcP
	 wAM5z/i5bsOrBfiMrrC2lDxBfYjlfDq0/W6M84htOj2tUJHybMJrHTfQS77j2LfaAE4yA
	 ilgdyMS3pGL5prSGN4YCePdC2DRHTsyTOQbD0pbtZN7yuYR8k1DM/LCAg0ZCJaW2so4Z+
	 6sUlUdlPKi/huyG5FFOfZBJJvTYC8xm0dnvkm7ZV4pqJOSSE2BjCy93zu1ELf3zmQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=ZnF2+D3b1/SlQ+jiDwrZBikfXvTP70gktKz7nEuFIQ4L4gQ98TfRBmmG15QbI+kXiRMO
	 9exMQMG9yGZLIPbtG1NE0H1vzpD1dIFgUM/YOg3rDkeVPHdPhLrGmclaHbC5Def1wkpUS
	 Dr6sAb8W74GdHE+lC1fTQZYG9SEj0aJSbkqRZU4GE2a+P/D07dd/fE1Sx0nCNaJLJZrm7
	 D8VBEez16lcyQIQK6QCYepXza6uFb+FIoOMlEMXH1Tv7IQZT3xFL1GMbZ8Mz1vQm5RvoZ
	 nozCMaNL5r4MOxiszq9CQLsX1IhDGaTuIcx7uDMxONDJI5T5EPgnN/tDkfhgmu/W9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1160606A69F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1160606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14082525e9.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=CUhTfBsHG5WOQisiVQhKuGk8NR0JcrMAW71BFWGbwf9JBHI0qK5PWPYd0L/pJt4BDI
         n08jKMa+r4vcCKkVsIUg2IHm56xpUwWgr6xr5v4zdY15qLLTsFZzjIqGoF2Rmvnlw8NO
         Kn+MM2OHvqHP48b6h0VMk/uZyZCgv4MJD0Sif7IacFYZnFw2b4pQFmV0GLoc9l/+WA05
         QAc8vTgVb92LM5ouGt8ISl9b2jOTmd7Aj45+vbetv0ChARGWh/FGE5tyLUMcm4tFPO6i
         FsYXivOvhirj2AHTdrMb6xbfV8QFj6oFMV5EdmCdHzdjO5Wcjzp0UF1TyZYrfpX1W0D4
         t6zA==
X-Forwarded-Encrypted: i=1; AL+hErHmd5sYvQENVvTygJb6QCi/BlWZc00oXu+ua4r1sMVfP+R2UmPu3cjKbR0AnY1n5sX/vYt3haL5qTV7er8I@vger.kernel.org
X-Gm-Message-State: AB4q+uGsDx2i1gOsC1OCq+bw+rxwqJlhM9MPMUYUdDxxlEJWcJf2Clw6
	yY8doUjy/30kuz4HIEmeE8KOJoGUsVjMtJw2tnSWs+gNRGT2zqId0ckn
X-Gm-Gg: AZFdTZebjKutMb3ejRcyY/tA7vE9kPTs5bczSUFCjjTVPiXRJEtRN9j4KvIbFSFruOQ
	w/QR83bnrDQeGyMB6Hl5bOBAi82YKJDjRkBOYhebpIRVYtrHYTQTxfI7XoboVxGQv/nMVVp7fn1
	HxH2DvADPCWXd++PL0OhWPlHHEgQ+Ck4qMfDK3DXGQma0T8Qp6HTdwiQqfXMsmQA3oH0UZgjPs7
	hu8W3IofwTJ9z1uFhSdl5CpaXQH6d+vstbSIt55Xb1nIBf92v143h4W6bhTXXcXcKCLYud8T9Ja
	TOs5GsI0O7bzEY3B2xSuBIxKEMUdCc4hWL5u3q/dXYNHEhCqVSnvLOpAizkv7kXuSn7YqDpLwue
	kw/ZFGyuMmH3nKoWAMuHwrdsgDCE8ERMnYkJgvXHaOXpWohNPinzN10qJGTaYugxWDDSnKYPTJv
	5sbJziNOWBpb9h0mafzvKu9RgxLrNGq5oj33juu3dsSYkwaS22L87/EUv9ldWJKKNpaL/yz4S/R
	tRlBBa7XrjgCBiACqOBwAsIv+bpOpUIv0XOf9oOar+Ot6z36tTo9ei6fGlGG/sLi6IBY2B5X+wZ
	ccPYJEHwGgOVnOF7XcTiKQ3D
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

