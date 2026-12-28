Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458172;
	b=ChRfYeGlIg9V8qSq4TTLiZgSG8buAMwqdZ0G1goF8eCGK2dm7ELL3xb4IWJny5UkIqt3
	 qa/VbugiXJau3Rg3TDav5LJkVdlX7MGv+PBnXbOaWv7MDnXJJ24YmGeuJsLJ0rxiyxyb/
	 UHYxX+Oe5HPHLUpKbBxfkUP9YgpIk2S+G9tvBtwi63PVc/IZ7Xg6qasqjwzzHhU0/77Ca
	 26OGNb+KNLc2sMTaUpRHVYOWt+YzT2K1Cn6aox10jY+9x09oN3bn9PlpWbebTKI0rMfVC
	 8Dmm4d2vCPzszgRZZ8aEyp2DF8uAs6FUXD3t0e30eRAq+2pFzlMh1TWLelyA5hxZePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458172;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qvNfV9wRFehBLpTKiTLq/jD9iKrzP0sxeFD7pFlblzI=;
	b=IlrYp0ozYEk26WStwx45y7yP7cwLyLWzE8Ucipjndo33+8FGrLCVmqS14cvoxVJrCq79
	 jbYzsfM9XOrA+eqYiqlZJSy2eB2t3qlFwcWsUE+FqNYfNSTr6RTWGHeqVjWP83tvYagb2
	 RJphaIIcuGq3OFu1Hb8WfweMQkY6DFESNTU0fW3bRWA1RRGyp1qdnfiPi6Et2UInJ2pEp
	 8ocIzxqcodamTGkUVFRni2FG6RzBYhQ5eD7wqvHy2yLj5dmWI2STlbEcm5EqvKYMPjFjE
	 k6hyomH7LTwkXFExb0n63RG58/oqimCAGJDgUqkBc0ZtzGPN+yGDJosW7GkOeXJA9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="s3QK/aIg";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1380F606A68D;
	Mon, 28 Dec 2026 11:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1380F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=s3QK/aIg
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D8168C9358; Mon, 28 Dec 2026 20:42:43 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458163;
	bh=i0QfVLpIww4gV8JYVpJQ6QxhlVWT+sktCBe02CPGs1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=s3QK/aIgUg+NiNfj+bDSPIGPhKbRmKp+zJuAUDM1TxiXczBB6WuJDPi5xAJy4GPne
	 p8fEVK/tN8CY9qe7P0VBjUBkraEwNUvvy9e90zm243GAA3TPbb67lvt10FivkKuaa2
	 HF64Bq18p6WHQ6v+g5pFCITx37h/B/jJ51oOSU8FBi42TlSbjtPl6xkitPmTQV1vjU
	 fioznYHqaUO6EQUcLbPeztonWaieEaR46I0mCguMUPvLfDelTCsGIkZI1DPv1HE2ow
	 I6au+0tCSn23MZV/1M+D3fVJKHoi3CO4XIbBpU+jPwzLPMz4jNhp6Hkb5U+n/ccvsp
	 eDspS15IFsMdA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 1/6] ufs: do not leave the superblock work running at unmount and remount
Date: Mon, 28 Dec 2026 20:42:40 +0900
Message-ID: <20261228-ufs-suj-1-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

ufs_mark_sb_dirty() queues sync_work, which writes fs_time and the
summary totals to the superblock some seconds later.  ufs_put_super()
cancels it only after ufs_put_super_internal() has written the
summaries, without s_lock, so the work can run in the middle of that.
A remount to read-only does not stop it at all, and the work then
writes the superblock of a read-only filesystem.  ufs_write_super(),
which it replaced, did nothing on a read-only filesystem.

Cancel the work before anything is written at unmount, and let
ufs_sync_fs() do nothing once the filesystem is read-only.  The remount
writes the totals itself and sets SB_RDONLY under s_lock, so checking
there is enough also for a forced remount, during which the work can
still be queued.

Fixes: 9e9ad5f40888 ("fs/ufs: get rid of write_super")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v4: unchanged.
v3: check SB_RDONLY in ufs_sync_fs() instead of running the work before
the remount, which left it queued if a writer came in between on a
forced one, and made the superblock dirty again after
sync_filesystem().  Fixes tag.
v2: new.

 fs/ufs/super.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index ecf422e41..c550151fb 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -657,6 +657,15 @@ static int ufs_sync_fs(struct super_block *sb, int wait)
 
 	mutex_lock(&UFS_SB(sb)->s_lock);
 
+	/*
+	 * The work can still be queued after a remount to read-only, which
+	 * has written the totals and set SB_RDONLY under s_lock.
+	 */
+	if (sb_rdonly(sb)) {
+		mutex_unlock(&UFS_SB(sb)->s_lock);
+		return 0;
+	}
+
 	UFSD("ENTER\n");
 
 	flags = UFS_SB(sb)->s_flags;
@@ -711,10 +720,15 @@ static void ufs_put_super(struct super_block *sb)
 
 	UFSD("ENTER\n");
 
+	/*
+	 * The work can still be queued, by evict_inodes() among others.  It
+	 * takes s_lock, which is not held here, and would write the
+	 * superblock under ufs_put_super_internal().
+	 */
+	cancel_delayed_work_sync(&sbi->sync_work);
 	/* NULL if a remount to read-only freed the cylinder groups */
 	if (sbi->s_ucg)
 		ufs_put_super_internal(sb);
-	cancel_delayed_work_sync(&sbi->sync_work);
 
 	ubh_brelse_uspi (sbi->s_uspi);
 	kfree (sbi->s_uspi);
-- 
2.54.0 (Apple Git-157)

