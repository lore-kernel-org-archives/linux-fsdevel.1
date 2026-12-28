Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475476;
	b=eNmtOnk0UTcxuZuNYzPYeVhlE3bkrRnt5sp+vhTQpYtlAvZuKxEmIMd0/jQd1HWrXy17
	 ekDPJfumbDrR7PC/nzXSDhLUzR2vb3aSBMUdXrDWZzVoSlC6MgR+D7skghkCn4664JCoZ
	 1ThQJ8/6JjND7tgo9nyZ22Alq3cqr0ww+Uk8PkVqHG4q2RLD1frZ8iKLTc9a6GoBrryD1
	 oohnM8i/JiaZ+qSqcZNZN040ANJ2KdSP3LvLNL7jG/zBOwYw0hnWFlUWl958R/xJLCl18
	 kHpQZgxcmO+FC0ZyaMZwjOQR83EtUvTtnPfyjmQ7j8SuCnOYwBthQdjrqeOYjq9D7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475476;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA91kqXeisW/rjl35wlrwefBBoym00lcaBSxV7Lc05Y=;
	b=iAK30VDtw+4dulz1gxlGHBsUvbCScKbAFtcQrG2q2JsOvNsaV+pXxArhpr7eZyipfjpd
	 f19DUezyGWE65A0IKfLPOZSd8/wC2hMj/F/nC/Oxejfe4WZP+xvJGvSClkLSc0PgZIcPa
	 BVbJO+v0gvXZPvhgl442iLaseRmXsIPpfwzmvsWZOsvIH9wYxRdy5JfOCpsgzvQreiqCg
	 V6wpVrNixX3+dr3yibQNfF12D/CwWlHkiDIhWIGxy5BJxLgLb/dASJ+Xl+do9pzbt7bdM
	 1gV711z5Q0L+bzZHcmUPOwu7JhsEtmo+w4YKPt2TXGRtnx00YrVu6mOrC3X38oxGmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvyFGmfP;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6456606A68A;
	Mon, 28 Dec 2026 16:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6456606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvyFGmfP
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1868CC92FC; Tue, 29 Dec 2026 01:31:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475475;
	bh=bIZ0k/vBMUm9V08O2xF9WXzffgl4szDDenEOIP3FXp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vvyFGmfPk5ba2ciwpHIi1t3tOCyL0+LT1YwWNxo9y8v/t3epM9b3cCjVUR9Ea4q85
	 I2wqjzEcjL2hIx6YRWP/vOSdhT1s1eWrFoMXLv94jQuW+vsIp8bfFINuiWZ0XhshAa
	 nR+BzcjbPKI+um0vCZEybkbFIxovXIkZYZlv0fpfPso/aIzkInpv7ARGCwVqStYvmI
	 X1BGW3HfS6CoL7VvF6HrImIswmkdWlSg9x5Wl6h/LRq46LsEZdNURpwRk3I0+IEVUu
	 ii1oJS6fuS1swL3xPt284Ct1ziPFib1ewHQTm6nr+EVGJ5JsRnxeFhtcH/Chn79UXf
	 LQF7220XLvgaQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 03/13] fs/ntfs3: do not take a directory for a stream of itself
Date: Tue, 29 Dec 2026 01:30:51 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-3@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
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
v2: no change.

 fs/ntfs3/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 3bb32712..f8d37db3 100644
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

