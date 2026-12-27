Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348836;
	b=YJRVbsRHvAZxzVMxSd6ddDMUrQ/g8urtToAegkACbczm5nT0+TWsTqthPcJQFua6Ykij
	 6MyA0Pqeenyw7Vx1HQqvP2R05ZSDN/5q/7gOXLSTPr+ujkJu+Y6KDVJ1pFAa/gYLQsXtC
	 4ltx/9m7ZA4jX/izEFV237S+cNi9uW9HXQmO6/NGiwk5i4fdwuw/JwHUg15JUfFEBtIab
	 +EBr0gEspjQM/Pn6WtmvtQipsXcOon3ytwa3ujQeFXaNgnWKAMy0c4QYMRgTAtPSZSVCr
	 47zkBokeaAEGRD5h9gTk3wDepEQuW4ZeQiNxpOE8Ey6J8WGOh1cZFjPRFfOAq92y7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348836;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cNnCCvwDUO13ykYcUW3TDle7CFjuP/uZWeurFNJQiLc=;
	b=CnQxiN3w/VWCnE9uGhAzeaRHaTtEQb4cM2psXWTu4aZSZsbeHpErKqRmrmTvn/wKuQKn
	 k1dHGU0N6iRNEexYHznDuse/RoprogCCc8skTtrDTPm2UmZB9Nyfzf6m3Saf6JWrgonwm
	 3jp6lohcyAZERzAZIldExktS+YfJs+GrRlMFcycRnPHPb+kmXOgOoYHBk35hnagxVbadn
	 z3cMR+5zhG6ynqNrACieYWUENiFtzagMDeFTUlJL6juLj3WgR/0UR/Scf+g8f3HhkJG6j
	 0A33MlToS2BLQ/RBx74Dw42og73ANNhYF8nr12YGHZ7+ZVUPUdZU14igyiyn2OW6Vgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=mMwZyg19;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81F45606A329;
	Sun, 27 Dec 2026 05:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F45606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=mMwZyg19
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id BF3E7C9313; Sun, 27 Dec 2026 14:20:34 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348834;
	bh=Y1tvi6kL3R47ATYFv0IRwXqeX94WgX+8OV+dj17tzsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mMwZyg19CHoPBiw+/WXHO5IkMjC8XEJQlZYh1q6dqCH4DLLzgIwUtOwSHXfiv7H9v
	 viQ+ER1GVkHz+Pap3cfRB/wfKkBLJJ2FHiyQp4bNtpmRu+PUC8PT8H6DEmYgtYyM0j
	 cQnw+k9E11xUFNtuy+M60dOXiwIVMOJKWEfJW7/Qzj2TktxyfoS8eoLPNR9bb37pjr
	 qYYFs9uyWT0rZdNXTcNmO59RvS6Z4Hm1OAmClx7+g/VOFrblTWTfrn9WCZU7Fn7CLZ
	 K6h61RfRFp+rM7QJBG139OQyXtTAHvFAqy3D/m+JPzaT1ydjxhDan/GLxil8ndBYm9
	 EkQ3sQv4y0g2A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 03/11] fs/ntfs3: do not take a directory for a stream of itself
Message-ID: <20261227-ntfs3-stream-names-3@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:29 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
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

ntfs_test_inode() does not look at the name if the inode is a directory,
so the lookup of "dir:x" gave the directory and moved its dentry to that
name. "mv dir:x other" and "rmdir dir:x" worked on the directory. These
two fail now, since a directory entry is not made from the name of a
stream any more, but stat and open still take "dir:x" for the directory.

ntfs3 does not support streams of directories. ntfs_init_ads_node() has a
check for that, but the inode is always found before. Check it in
ntfs_iget5_flags(), before there is an inode to clean up.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 3bb3271222c..f8d37db3e75 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -538,9 +538,6 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 	u16 roff, asize;
 	u64 svcn;
 
-	if (nb->ni_flags & NI_FLAG_DIR)
-		return -EINVAL; /* no ADS for directories. */
-
 	ni->mi.sbi = sbi;
 	ni->mi.rno = inode->i_ino;
 
@@ -709,6 +706,11 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		base = ntfs_iget5_flags(sb, ref, NULL, 0);
 		if (IS_ERR(base))
 			return base;
+		if (ntfs_i(base)->ni_flags & NI_FLAG_DIR) {
+			/* No ads for directories. */
+			iput(base);
+			return ERR_PTR(-EINVAL);
+		}
 	}
 
 	inode = iget5_locked(sb, ino, ntfs_test_inode, ntfs_set_inode, &ig5);
-- 
2.54.0 (Apple Git-157)

