Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234326;
	b=40vHyxN7zRJBB4cWplseaJe8/IJDuFSkwjeRJqihRcqr6JhKgE+rhpTLHdVD2DOerjNR
	 YCRKKBzjsqnKyDMRaj8pEWfq2VwuNi9HaPQ6QMIxoFwkjdIP2NMI+rYNyhGlQp4FKB8hG
	 rwScDoxyKn8cQsjNe7MtqA+/AnoUSbY23pYGmESkMHmf3NGzLkoRHPSjbV7+PQONFNHvY
	 JqpNys0oJ/TmmRSHfD0umMTTodoPWPtgYV+Qi81f1UC0h/Vy6xEyKXBbP0CiwjbxF5rz9
	 1yrdaop09kdtyQwkiPK5R7Gs/2NbsmRz0muoTrD1S/VuD9SPMaVsA6LfAkM/cv+lf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234326;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PO+lc+94D45cVEldS4IgpKPXHsI2L9NH+Y0FrmPssuA=;
	b=dxNPugk2Xddv/2mM9B5TpUh/EIVdhneEWL8CfsyzeAyoThQ5tIyt/iX4j7DKDEfm/aRA
	 exPCI0acvvSqS+bDaZ8z0q5Pbs1gDC0hKhGjI6IC+SjpzcjautAMrd2MRIRn6ilGcXC2g
	 FECpSV83CnPAGUzuqjk87qdvk1uMgMv5u0Elxc9y/PNEbUKc0XfIxbsh0tfTftYIH3VOP
	 K0t6VR9Lty/fTMZW4xqVvI4zFO9z8qDALOmVySTqi4gudby/A1PicbGVbHbn311dS4WGh
	 hg6Hc0qa1XCuOsqjp1fhxwyq3FqO6EaCyvSQHJNg/5v7B3L8XPuxhEkTqP76gg5xMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="eHwea2/V";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 211AD606A32C;
	Fri, 25 Dec 2026 21:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211AD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=eHwea2/V
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 3D214C935A; Sat, 26 Dec 2026 06:32:05 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234325;
	bh=vk9U5OPKllkhwBvPj8FUds33ToP/499vpqArBKrSe4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eHwea2/Vn9VyBVqNVdnM23TcZA9tfqAlxiAOn/vdBG7KJM2N8SE3S73myRkA+NPgG
	 +zqM2Tn5uh28r+FnCzlE45O/4ejqAXBlFvkunwbPvMFluz3ONWgOCG/TJGzcV+K0fo
	 6pdNzUYXg4JJujKMxurmiyE9ATTg/Gm7C6aGMoCjzRZS/h1rIdMR2rIlxUROOeGBFZ
	 XnU1FjJZMpB1zi4PezbWABx2G56LMnM4nAVrh1qbm6PHJpaah0zIodzYWbhG8vl8Iz
	 GkAuqIwtHoVc6yZrqmbIyRc9U9eQ0Di0OvLT3lB3w0uue8sWgrnviW7d94RvC6frjn
	 l4M/Wd3a1axcg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 1/6] ufs: do not leave the superblock work running at unmount and remount
Message-ID: <20261226-ufs-suj-1-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261226-ufs-suj-0-v3@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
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

