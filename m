Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903843;
	b=cjmBC/l33fI7jmiUVesieSmRf1GNH+DAXg83il+tl/PAaspCnDT27kL1LLWPVhAeOPVH
	 atQ6EL7/9L5LYuup8f6mhMFk9lfuTdEtSgfYTGNljc8s25RA++d/IwGHEkWH2EWf0DY91
	 Eg3z09MBRCngFE9S0LcxJa5m9DjeNoHOHKexeNNe0O9Al5+0DmyOWZjbgRkUhVSNlUEAC
	 a5jAhCz+BWI9OUsrSj0GTy4fz3A9tD5dcbfQ+Z+eFeYp8DTXyAVlEcU62oIC/DHlLcm7r
	 GBS7XZzscGO0eJCbr7Th4zaxP0xDCzkui9dkPEA7NrexODViR7VzokRkDIV4PXAOx9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=av/DpBj5DZHii7vOCjeDWaQhcYlyy0aCJDsl7/MZLrg=;
	b=h2Os5XCIM/cO2fxbvmdzsxrOxGz2ij9MjKntZCF1TYmn7g/K9GVuNvqqJrp4ianJ21lE
	 JQ4nN1zOae3e+CEKwgq4ogUi/qJWbnZE4Y7zvr+JP9y+Mmi+jL1jrFjyQrxKem49+t0Zu
	 z3LnjFW/cw++TzWvi121u/OxLPsfTHNVsrJp4Ke+ag9J8NzOI5PkBDx8yvVAO372KwY6p
	 UHYmH4KvuiWyN6+FZimTcnMas/U74xQ5SAzUcvieOhjpj4Z0JpXP1zeBNpwDjAq7I5Gy6
	 7zP6I0w2Xt3DBHsdI87yqZvxXKzRPTpq3v6zICRFZifHWoE6HWysYCkesiDmXXxk7wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQcwvEUz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD9606A6A2;
	Sat,  2 Jan 2027 15:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQcwvEUz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903842;
	b=kUNb68UYoC+/TztE+1zcIYEdJK/EgfCIascJkLt92V4QHmE+zHJ4xX1S12WglwOvyiro
	 IoCuhDbJWYfgcST4kzFCiDtaul16jH1iMEzk13PTNHLKVgQTH+ppEp/mL82aNxU9oreK4
	 PgS4e4Vws55lAHjTZRUak86QNqpEN0HzKeMGLrbPebXDjiC2c5k9hnAX+167M1q2TW79x
	 4qLujvd9ub/OQEa/LciTgTP1oeGyay0a7y1pYlrc/A8awQJGeptT/2LLET8IGKqAGis4K
	 bwsXQw3pl7+YlV5vsAlub6+ugy+4HYVrxEwNFMxICKl73BIBj+jFUwflEspQpxcttww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=av/DpBj5DZHii7vOCjeDWaQhcYlyy0aCJDsl7/MZLrg=;
	b=JGYiwkSF5KjuXJdw1Ov4aihfyxVQqJlRXfNkpo03fR10NCgPW/9AftFtDcPXFnckeBoh
	 JK7dFA46NqYQ0RXC08Tydf3WPLwsvTRjHxxSG+RTld4ijjtJadvVnlY9GKjRQAjeNLjwv
	 3WCIt4a4pkOQpmU99eAl25FfjvqcKrpwnv79JCAqFrnuZZf+ZilkCxdg3vuQGv591cT8k
	 /5zmwmIpl6NytIPdrURyUUjhUl26vEicRonHfqJu6y8O5If2aPKDmV5LRFBK9s4YW+Dd8
	 /GB86C6ORaKYjkEW5mup5/Ej4qNTKRXLVCM/O4lRj84GqXenuMssz5g39BtYKUK77IA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05A201F000E0;
	Sat,  2 Jan 2027 15:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903842;
	bh=av/DpBj5DZHii7vOCjeDWaQhcYlyy0aCJDsl7/MZLrg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZQcwvEUz6J6ibeVPOLFEHTc2/1V49zIq+p8znko77iZqLwVXxs0xnSiLviNAAUQ7W
	 qzVK5OqbGoPz1704AHp8LAedOXNBSBF94HevmoEW79H0CAPeX7VvcauZ+n+KLeCXm0
	 q12qN43qygCMMKD8wDSuaSF+mC4Uxys7S0ZiToC1QEoQL+Scz1XTQT25cqZ9o1w8cX
	 JzOPI7DPvTdCJBFwDHZ2F34t0rk2aU9TNx6Ljpa9/7V6AsAgaKwRhV+IUgZldkkdlq
	 SFPC2kT4SHIn6UJXkoMEyDgyZUe6XMcl4MgcPUFYy4qyBZCtgnuHFthGYl3PD4mPOg
	 2BkNlu1J39FdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8009659608;
	Sat,  2 Jan 2027 15:30:41 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:27:02 +0000
Subject: [PATCH 7.4.y 04/10] exfat: drain dirty pages after forced shutdown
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-exfat-data-loss-7-4-y-v1-4-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903838; l=2781;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=Z+J1Q1qZHAdT4DBeA32lGItOr0X+6r/bbR+nWNaLaGw=;
 b=WvSnYqIuDfqKLRsw+/VLGj7cNUKJU9WQck+FrEgf+E/Opb24PsnL+GFjFTRl+TiBVugZpwOXH
 6c7AyW92S7+CYMkd4Gvx57gIqP9P7gUDUIS6byJsUgx0TWdVmO1iv9k
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Chi Zhiling <chizhiling@kylinos.cn>

commit 8948c0630bdde55574e8b47eaa8e587dadb6ae06 upstream.

A forced shutdown sets EXFAT_FLAGS_SHUTDOWN, after which
exfat_writepages() returns -EIO.  Pages dirtied before the shutdown can
then never be written back, so a writer throttled in
balance_dirty_pages() while extending valid_size sleeps forever.

Stuck stack:
  balance_dirty_pages+0x4f0/0xb40
  exfat_prepare_valid_range+0x43/0x140
  exfat_file_write_iter+0x413/0x520
  iter_file_splice_write+0x32d/0x5a0
  direct_splice_actor+0x51/0x270
  splice_direct_to_actor+0xf5/0x270
  do_splice_direct+0x76/0xc0
  vfs_copy_file_range+0x244/0x710
  __do_sys_copy_file_range+0xe6/0x240
  do_syscall_64+0x106/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f

Do not reject writeback up front.  Reject it per folio from
->writeback_range() instead: iomap then ends writeback and clears the
dirty state without issuing I/O, which lets the dirty limits drain and
unblocks the writer.

Write syscalls and page faults are still rejected in
exfat_file_write_iter() and exfat_page_mkwrite().  A write that is
already in progress may continue to dirty folios; writeback retires
them without I/O as described above.

Fixes: f761fcdd289d0 ("exfat: Implement sops->shutdown and ioctl")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/inode.c |  6 ------
 fs/exfat/iomap.c | 11 ++++++++---
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/fs/exfat/inode.c b/fs/exfat/inode.c
index 531560175..2cc87b3fa 100644
--- a/fs/exfat/inode.c
+++ b/fs/exfat/inode.c
@@ -283,12 +283,6 @@ static int exfat_writepages(struct address_space *mapping,
 		.wbc		= wbc,
 		.ops		= &exfat_writeback_ops,
 	};
-	int ret;
-
-	ret = exfat_emergency_state(mapping->host->i_sb);
-	if (unlikely(ret))
-		return ret;
-
 	return iomap_writepages(&wpc);
 }
 
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 4e6f3ed9d..72184ba22 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -249,11 +249,16 @@ DEFINE_IOMAP_ITER_NEXT_END(exfat_write_iomap_next, exfat_write_iomap_begin,
 static ssize_t exfat_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
+	struct inode *inode = wpc->inode;
+	int error;
+
+	error = exfat_emergency_state(inode->i_sb);
+	if (unlikely(error))
+		return error;
+
 	if (offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
-		int error;
-
-		error = __exfat_iomap_begin(wpc->inode, offset, len,
+		error = __exfat_iomap_begin(inode, offset, len,
 				0, &wpc->iomap, false);
 		if (error)
 			return error;

-- 
2.98.0


