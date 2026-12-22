Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957765;
	b=vqAvSBHCFW8xILY9Mb96JdMaHOPaWrHXpIW2QaA8T5wALvrBHR/rcJJGKshySy/PQ5iU
	 32y9+TSA0RXKNazKOcP12VtUDS27HVDswMcrUJMMNww9ED8YFyN1PyAOFGCMctKyi6LJx
	 +qR6ohVL7r7WdwywZYaSJJ1I3AOLl2ngzeEq871EEW1ny0AS7dd/0egnn4pONwNvWJGIb
	 /namlIjMFwJ8uy/w+NQFuzYpdBRP76s6y1DPMIB0ssqlCAcUZ6QDyDhd+DJ7+RA+IPo21
	 IecCnqcq2sfnNZwUkLfQNErHo3Fjtl6CDci5ncAAFc4BvWhp/Jg5ySaAR8FO34fDh8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957765;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RXc/zqeVT0MYBDmJs+EFAlCXuguEOgmLjl8/Q+GxFMM=;
	b=W0KL2XuxDIazJ/W7V6STEdPTPda4e5Fgh+W2/VhdJT+OtGy4fznqJumQNH4dKBVDj8iO
	 xzA0jPF3zSx5lIox5RkSurjPbztESx3Qei1lFBd0tqoyI0AVHj9KLJ/J5lbJRB9bArT0Z
	 ACS14FUacpebepgk/rqU2TcTAvGXIR8gQzKOCP3YXwjTyJ5EyJaTP1xcyW9pemiLHUrZN
	 0WE4vnVZaK/iITVN1dwx4/lJOOZBOcOuBrPnjk4oem3kTUWqU7hahR6+KnnPe2kosuE1y
	 Xs9yrtfl9rpzWJy+AX6bVvJgG5eRSen22RcO+9ZCLqiQqTM/N6xYPGi05niTA7mCIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=jqqSkUX1;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B284606A33E;
	Tue, 22 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B284606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=jqqSkUX1
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B6AE6C9341; Wed, 23 Dec 2026 01:42:37 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957757;
	bh=vdRtKcGbTNM98lSqZaQTIkQnaf7tWlAUYtgQ1wZCr4k=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=jqqSkUX1JM5ARoSYLDN3MwbdJRFocar9VEvt9eEJDNQ+NzmhR6t1fkRnY5E39CLFe
	 GllXASqqau3nWp6rcT2trRy7zUdg+te58w0dv6UJ0sNAO5C+Yl5JmKIJEvo/QDyk8C
	 KUqC3hyOTkLL1SUMsjpjBaUjg+fAtzXCayXwjUT6D8722baGeO9CJVrpBLnOm4YF6Q
	 tpi926532uErJ1Mno6C81ezp+1elAN0PJJ3tnvqAoB7ESBtvwnP0fnGhNtRSZxU6/Z
	 5uGziEwlm/asNs1ax56lP/aGRtLS6lS/k9Eh1B34/2Z8paNNazPEI7QxHRm2WeJJ6V
	 xY+rxaar1hixg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:46 +0900
Subject: [PATCH v2 1/5] ufs: do not leave the superblock work running at
 unmount and remount
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-1-v2@snowrabbit.org>
In-Reply-To: <20261223-ufs-suj-0-v2@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
    <20261223-ufs-suj-0-v2@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ufs_mark_sb_dirty() queues sync_work, which writes fs_time and the
summary totals to the superblock some seconds later.  ufs_put_super()
cancels it only after ufs_put_super_internal() has written the
summaries, without s_lock, so the work can run in the middle of that.
A remount to read-only does not stop it at all, and the work then
writes the superblock of a read-only filesystem.

Cancel the work before anything is written at unmount, and run it
before a remount, as affs does.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: new.  sashiko pointed out that the work can write the superblock
after the next patch has written it clean, at unmount and after a remount
to read-only.

 fs/ufs/super.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index ecf422e418..cfc30345a0 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -711,10 +711,15 @@ static void ufs_put_super(struct super_block *sb)
 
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
@@ -1277,6 +1282,8 @@ static int ufs_reconfigure(struct fs_context *fc)
 	unsigned int flags;
 
 	sync_filesystem(sb);
+	/* Left queued, it would write the superblock after a remount to ro. */
+	flush_delayed_work(&UFS_SB(sb)->sync_work);
 	mutex_lock(&UFS_SB(sb)->s_lock);
 	uspi = UFS_SB(sb)->s_uspi;
 	flags = UFS_SB(sb)->s_flags;
-- 
2.54.0 (Apple Git-157)

