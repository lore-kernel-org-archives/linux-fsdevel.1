Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451994;
	b=YYNAVO2NE/WlDSTDArrpqn7JgU4ZsAg0FC5geegRjoZcKQ52q4Ttkn0Bjmi6GvODDpY0
	 Dke6ixY38ggu4/6xRZfbTjAylD9EGnFPXtRKzkmjEFMbSp4eQuDzKQSBDsWu71wNLM+sn
	 bua+5jyjhyUOfH5teOojnbumf+elrb2W6oBjfnakLDXYdhmx7mGfd3bsxv2oum4Wa9aii
	 XqHwV0mP2tvUoYTSrYaOxNeyqEyJjnqM5ZwtZTXP1X0fyDdkXGqYSuK+sIzrZwOCbK5R0
	 kdrBglGsCBv3mNoo1TzoH/dV2zetQYzridW8yqk0MxOSPJqyzUmVW7XuIPmOb1dAoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451994;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cAQBCKrghtP9VFV1RMhyNf1R1UwNvZlkyEj6nBP6y3g=;
	b=17OazGYvsMhvoAnVsGcy+GMVvX4HLqL7rG6EndPnYOMJyn4N40cEkwPRKQa+YlCXdUfX
	 2t6lp9G6by2tznD59kNnfAbsiTFAQdT6Yb5tDh2sNK2cUra62jcX3JDmufMtm/zSQ/OPT
	 iB5p1V4O/JVpTMLmvEMuvjpt6MTxw+ntGP7leRyXLhSbrTjYqBuQ/SPPjP1TjMK/No29s
	 vCPiWxupHPmeqpOheEPR3UnfwUXU3i8n7gqNu2JSpxfDWsIOnRqSHV/NQkaNIqw71C5vD
	 PDjPubpYvYNI5/pFfW7NsP0t0dbwMolryJbMda8zquuMvm6lPxlYWBTIfRK5slwdF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=TCzOgWOw;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6E4606A31F;
	Mon, 28 Dec 2026 09:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=TCzOgWOw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=cAQBCKrghtP9VFV1RMhyNf1R1UwNvZlkyEj6nBP6y3g=; b=TCzOgWOwl8uq
	jHRMjTfftQb/QD9EvLfcXcmWR4ON7Mpf7QrGgMrce0qvl1B56ZRhhIN0MALR3uadoDK/18PKXI8aj
	l0XhQF7wcCz9NZZmRDigoLe472Oh16c774PUL7irnOBNesgRffhS58t67dOWXJE+tkLQdZiprX3xU
	9pk3i0ANqCwPJQ5PYYeTXICGpbzhU6YB2uOBoD4YkYioV/yqQ59eFJ1PMCUt0PKo/dpXTM8IuKTd3
	aj/VIXkKj/9kpGTvDT3Y0zlw/WlGZscvQl85PEUaq4wQxUZntM6X/GSGfG/z9Zbh/iDXVTWSU+5pO
	IagEF6LwM+sPt9US8AP3Dw==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi7Vm-00BARm-12;
	Mon, 28 Dec 2026 10:59:37 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Roman Gushchin <roman.gushchin@linux.dev>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] writeback: put a clean inode switched off the root wb on b_attached
Date: Mon, 28 Dec 2026 11:59:17 +0200
Message-ID: <20261228095937.3788988-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.56.1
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

The root wb keeps no b_attached list, so a clean inode attached to it
is on no IO list. When inode_do_switch_wbs() moves such an inode to a
cgroup wb, it only sets ->i_wb, and the inode stays on no list of the
new wb either. cleanup_offline_cgwb() and switch_replaced_cgwb() find
inodes only on the lists; commit 55b4a5cc4655 ("writeback: switch a
replaced cgwb's inodes to its successor") names this case. After the
cgroup dies, the inode keeps the wb, and with it the memcg and blkcg
css, alive until it is evicted or written back again.

The foreign inode detection makes such switches from wbc_detach_inode():
a file of the root wb whose writeback is mostly another cgroup's pages
moves to that cgroup's wb, and is usually clean by then. In trees
without commit d75370b480d4 ("fs: account filesystem bdev caches as
kernel files") the block device inode of a mounted filesystem, which
is never evicted, can be switched the same way.

Reproducer: create and sync a file from the root cgroup, then append to
it from cgroup "t" and sync until it is switched to t's wb, and rmdir
"t". While the file stays cached, t's wb is not released.

Put a clean inode that is on no list on the b_attached list of the new
wb, as for one coming off another wb's b_attached list; a dirty one is
put on a list by whoever dirties it. inode_cgwb_move_to_attached()
leaves the inode on no list if the new wb is the root wb.

Fixes: f3b6a6df38aa ("writeback, cgroup: keep list of inodes attached to bdi_writeback")
Cc: stable@vger.kernel.org

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---

Note: Before v6.19 there is no inode_state_read(); a stable
backport should test (inode->i_state & I_DIRTY_ALL) instead.

 fs/fs-writeback.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894343..fc738ade927b 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -473,8 +473,10 @@ static bool inode_do_switch_wbs(struct inode *inode,
 	 * Transfer to @new_wb's IO list if necessary.  If the @inode is dirty,
 	 * the specific list @inode was on is ignored and the @inode is put on
 	 * ->b_dirty which is always correct including from ->b_dirty_time.
-	 * If the @inode was clean, it means it was on the b_attached list, so
-	 * move it onto the b_attached list of @new_wb.
+	 * If the @inode was clean, it was on the b_attached list or on no
+	 * list at all, for example if @old_wb is the root wb, which keeps
+	 * none. Either way, put it on the b_attached list of @new_wb unless
+	 * that is the root wb, so that a dying @new_wb can find it.
 	 */
 	if (!list_empty(&inode->i_io_list)) {
 		inode->i_wb = new_wb;
@@ -495,6 +497,8 @@ static bool inode_do_switch_wbs(struct inode *inode,
 		}
 	} else {
 		inode->i_wb = new_wb;
+		if (!(inode_state_read(inode) & I_DIRTY_ALL))
+			inode_cgwb_move_to_attached(inode, new_wb);
 	}
 
 	/* ->i_wb_frn updates may race wbc_detach_inode() but doesn't matter */
-- 
2.56.1

