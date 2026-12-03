Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342177;
	b=4QqjCMntX5YVmQlacKY85AcqbT6xHxoLw3YyV4fOdERKTHIzl3jQQ9qv1BPrbwJzNPFX
	 MlclHWAnnCDue1MrAj09fOTUZTDIFkIQfaxpJlhck6U7VlhPE41Sem8NM14GHn2IGdoX2
	 /gN+Mg/Mv0XKwmCEB6nV8NVIDDXebL17xEuZVmxUbT6fB3V1QH2XLPrJOtkdBRj8dWFNc
	 f75rSxIiHfLqlv0V/XpSImLRJIiK1z2n8JIz7NTDxaMFzzw2zmdvCAv0SCyN6Mz7uG1Xu
	 fAFixBzYHCCi1WhZfE1kmsTecciyFdr1LXdABUqYxvL1qOk7SkR8GTlfLe5x5OzDukA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342177;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4tB3AXO6pSzZnJvKWWXsBHDEWKrQhs5Tj80+I/q4MNg=;
	b=TU0FZAD7iPzbkCJmQOGTlsWzDnDHjnwhk/VdY7xNKG0LnjQExJd7M7ozjKgtM1OyqA9l
	 nm9MKJhgHw+uNCJyI41REDDwJgXe/C5XT3mJ+1CQYqeeUo+1zqL0YF36yEQ3qQcEMHgRc
	 9uGCV6Pxp+y2ZlF12N7TOaIf6vyYST6sN8OIFEAkBGq8MxV8JeTC/nkx6p/H8KXLC3xaV
	 brIHQR7StZIMr5yOs86jbZB25SWg2cysZaxNc9NGuwISupL518cq9bGPE+4nKMtK1TV0K
	 4sQ459ZnlT/koT9RArEHTQojfiVeV+H7A/WcFHEJKYCl+vU49xoHlyk/cQTHddbcSqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BV/GOp1u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BED606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 23:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV/GOp1u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796342177;
	b=JjQV1kVyr7qzUkuUFR02ztDtph/MmsMHAYWOdC+jxl5e4fRtchWvSp5psA1q7W4R7hsh
	 UfXRSVoEBeOeSf6yUsl6ODRDZAHebT8zolYgLYg9hZhYmS2NBNaZAU04Cjoaxps9W1F2O
	 zAUKaL7toxp09gbIAwm05KRZ3x/e52jtsCIREn2dnXLwrqdwkSxMIAYlbR4cwTRqGL3pU
	 +omY1t9uR/FW9Es7o9F7iGfqPyxHR5SudcXtG70TpikWoyY1VpmTTWCeg8xosaAnp3aPt
	 JZFx/JVfrEPim7+oGQkZTyl8tQHJ88efZqeo9kF3EhnYwtnI1qE3CrqQa+H3QhgiANQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4tB3AXO6pSzZnJvKWWXsBHDEWKrQhs5Tj80+I/q4MNg=;
	b=rgiOflxoiBNWhxeyxLkQpV9ktjFNxAXt/9RSHRjl/hQX+40IxIFPYisEFYbJ+JcPGgw9
	 11/F439a0ykEopUKORTFWzxI4Adx1aVNVXzdz0jUa3jy3pWi6Od1ygmbiaruqwbFxKgHm
	 o9m8HZY7eUhAjxsWgfD7AWiK1cVrBGSwWl+pZgrMHN3unexl59VCmvklaf9HoEJ384YYj
	 JtsPyLVh39eRxCXzecef8jMcOyAqCL4wBRo0Fj08P7Dl5xWseh67WXYZxMgYtuxbmBOUq
	 9bUbFDP/MWzB4UKWc5mTBLIppf2uZGKVXUvkMRTyfL1CGWIORLQx2eWKtJ6tvdnCpkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACC901F000C2;
	Thu,  3 Dec 2026 23:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342177;
	bh=4tB3AXO6pSzZnJvKWWXsBHDEWKrQhs5Tj80+I/q4MNg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BV/GOp1uNiXlYcgsLuWgNWguoewQDFdbddR5SCTz4yOUG2YVWkX+G1SCm5hZ7B4Xm
	 gi8Fbr9d+cGIaT9z+qZFZ+kX0/F44mH3KklnUYRUKUMwqXFNi4Yo4O83UqRd8pv5Wu
	 hpaHpYmKnovglYaNL4uyX9wC6qW44nQthLRr2X7Qg1x/ceI0TeCScoH+TwZ7/gV9zo
	 RY9r+5j2cVIymivtcr2e+8U7iqEay2ufr7OI3dDsLRJNU05ZGVzZA0ILN9U6Gy9mEx
	 VQsP0hW1tKEb0DvB+FXXA+H4S+6PeCWIf+6uR+hwSIJ2Mn46zfZ+OBUdc9i5uNggd3
	 MNF8cEn3lvYTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B36F41341;
	Thu,  3 Dec 2026 23:56:16 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 17:56:16 -0600
Subject: [PATCH] affs: reject inodes with an unknown secondary type
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-kbug-l1898-v1-1-25877f93d4a7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJ8BEmsC/yXMQQ5AMBBA0avIrDVpKyhXEQtqMAjSIpKmd1cs3
 +J/BxYNoYUycmDwIkvbGiDiCPTYrAMy6oJBcpkJyRM2t+fAFqEKxXSqOE/yTum0hxDsBnu6v1l
 V/7ZnO6E+3gN4/wD0VdhubgAAAA==
X-Change-ID: 20261203-kbug-l1898-c580037d8c5f
To: David Sterba <dsterba@suse.com>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Mateusz Guzik <mjguzik@gmail.com>, linux-fsdevel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342175; l=1557;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=aNnsn/rtP2YxD/0D5+VuGSwv6GfJlihPp5QJvt6Lu0E=;
 b=0ZMCw3Yx/SqwvM/Fjv5JlxXL86QMBRXV3jGfQRMwUu2qzAAr1BqijAkF1Yx8jAO2ezKE4VDy0
 FwX2CKUPTLUCnf4SAsTa++LrXkJNcQOPujbdNKQRWaVFI4wYtoHKHZb
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

affs_iget() only adds a file type to i_mode for the secondary types it
knows. Any other stype in a corrupted header block yields an inode
with no S_IFMT bits, which lookup instantiates and which trips the
VFS_BUG_ON_INODE() in may_open() with CONFIG_DEBUG_VFS. Fail such
inodes with -EIO, as is already done for ST_LINKFILE.

Found by a static analysis tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: af153bb63a33 ("vfs: catch invalid modes in may_open()")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/affs/inode.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/affs/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/affs/inode.c b/fs/affs/inode.c
index c7de9c793ab8..7b390842f5b2 100644
--- a/fs/affs/inode.c
+++ b/fs/affs/inode.c
@@ -147,6 +147,10 @@ struct inode *affs_iget(struct super_block *sb, unsigned long ino)
 		inode->i_op = &affs_symlink_inode_operations;
 		inode->i_data.a_ops = &affs_symlink_aops;
 		break;
+	default:
+		affs_warning(sb, "read_inode", "unknown stype %d on inode %d",
+			     be32_to_cpu(tail->stype), block);
+		goto bad_inode;
 	}
 
 	inode_set_mtime(inode,

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261203-kbug-l1898-c580037d8c5f

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


