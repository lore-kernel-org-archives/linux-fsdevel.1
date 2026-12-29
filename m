Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=IMnQ7s+sHA3JqbBY5BCzm4kQSNeas23vogJCBnAfQoM2GwbeSWWVMgUaW3DjndzuYFp1
	 VR+SQ3S0eykjMFNAui45de/BwOqbhBS4+yO3XnocsUmxOko2HgAQI6d2DAWhLAVKb6XK7
	 VdOJVVyAstWZF8q/XP882ovJxzFjs7PFc/M5zDJrs9UX00sN79h1URZ0RcpXneIo8d7tZ
	 HubFOHEgy5LNSGiyDybeXSyTCrOQkb/y4Cn93+Jr308Oixg83Y2pZQdjor73f2FXg3LoG
	 hptE6PZL8j/UwjBY7DYnwNH9eI6A2yGDtj4f8iys4tMl63bbXFt0zl8/cNim0v41Xew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s8wHWe1LHFyLRBy227kcDwVOJTlbmPCczLH8WVTkDnw=;
	b=Yy+sCgW43VyR0LsVLCAgY6ul4DNVI5kVk+2RNdqyeLfoTyCHiad/A3WTvLOgA/xOQEoP
	 yozWoMnJ08WuxTsn55rd7YgosL0CMWWXeJvaO/qZypXBamD5a+Tog3HR6mZ5r3UdZu1BO
	 lcqyQ7GwRZ+yjbCFQ+BROTrL+kwHL/yiilZQ0QCVwI8U0G/IV4WFwu53+Y2dIjF8Ea1Oo
	 GUxIqxHw6WQOTAWIb34qh84Y//uNpgCgXp6DuYx9BoTsQLG1FhVVpDCjoHc1X/1oBxDew
	 f2mFozjOiNAFnXLnsxlpJkwl2B1mYOYvsf8ELg0fgNjOZlOiTBZcwZYnRMvWUE/bAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F3606A683
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 93c94194035311f29a56ed5b684f684d-20261229
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b9fd2c9d-61b0-451a-b729-294130168c9c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a32acb37873cc59de5030a3e7ec365ba,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 93c94194035311f29a56ed5b684f684d-20261229
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1820795234; Tue, 29 Dec 2026 14:46:29 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v3 2/3] ntfs: install runlist arrays through a helper
Date: Tue, 29 Dec 2026 14:46:19 +0800
Message-Id: <20261229064620.1342428-3-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229064620.1342428-1-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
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

The array that holds the vcn to lcn mapping of an attribute is replaced
from eight files, each writing runlist.rl by hand.  Route all of them
through ntfs_runlist_install() so that there is one place where the
mapping of an attribute changes.

No functional change.

Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c   | 28 ++++++++++++++--------------
 fs/ntfs/attrlist.c |  4 ++--
 fs/ntfs/compress.c |  2 +-
 fs/ntfs/file.c     |  2 +-
 fs/ntfs/inode.c    |  4 ++--
 fs/ntfs/iomap.c    |  2 +-
 fs/ntfs/mft.c      |  4 ++--
 fs/ntfs/runlist.c  | 16 +++++++++++++---
 fs/ntfs/runlist.h  |  3 +++
 9 files changed, 39 insertions(+), 26 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 873f78a0efa1..dcfc60f84611 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -209,7 +209,7 @@ int ntfs_map_runlist_nolock(struct ntfs_inode *ni, s64 vcn, struct ntfs_attr_sea
 	if (IS_ERR(rl))
 		err = PTR_ERR(rl);
 	else {
-		ni->runlist.rl = rl;
+		ntfs_runlist_install(&ni->runlist, rl);
 		ni->runlist.count = new_rl_count;
 	}
 err_out:
@@ -2250,7 +2250,7 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 	}
 
 	/* Setup the in-memory attribute structure to be non-resident. */
-	ni->runlist.rl = rl;
+	ntfs_runlist_install(&ni->runlist, rl);
 	if (rl) {
 		for (ni->runlist.count = 1; rl->length != 0; rl++)
 			ni->runlist.count++;
@@ -2371,7 +2371,7 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 	if (m)
 		unmap_mft_record(base_ni);
 	down_write(&ni->runlist.lock);
-	ni->runlist.rl = NULL;
+	ntfs_runlist_install(&ni->runlist, NULL);
 	up_write(&ni->runlist.lock);
 
 	if (err == -EINVAL)
@@ -3202,7 +3202,7 @@ int ntfs_attr_add(struct ntfs_inode *ni, __le32 type,
 static void __ntfs_attr_init(struct ntfs_inode *ni,
 		const __le32 type, __le16 *name, const u32 name_len)
 {
-	ni->runlist.rl = NULL;
+	ntfs_runlist_install(&ni->runlist, NULL);
 	ni->type = type;
 	ni->name = name;
 	if (name)
@@ -3505,7 +3505,7 @@ int ntfs_attr_map_whole_runlist(struct ntfs_inode *ni)
 				err = PTR_ERR(rl);
 				goto err_out;
 			}
-			ni->runlist.rl = rl;
+			ntfs_runlist_install(&ni->runlist, rl);
 			ni->runlist.count = new_rl_count;
 		}
 
@@ -4441,7 +4441,7 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
 
 	/* Throw away the now unused runlist. */
 	kvfree(ni->runlist.rl);
-	ni->runlist.rl = NULL;
+	ntfs_runlist_install(&ni->runlist, NULL);
 	ni->runlist.count = 0;
 	/* Update in-memory struct ntfs_attr. */
 	NInoClearNonResident(ni);
@@ -4614,7 +4614,7 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 			 * away, it will be mapped afresh on next use.
 			 */
 			kvfree(ni->runlist.rl);
-			ni->runlist.rl = NULL;
+			ntfs_runlist_install(&ni->runlist, NULL);
 			ntfs_error(vol->sb, "Eeek! Run list truncation failed.\n");
 			err = -EIO;
 			goto unlock_runlist;
@@ -4808,7 +4808,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 				rl[last].lcn = LCN_ENOENT;
 				rl[last].length = 0;
 
-				ni->runlist.rl = rl;
+				ntfs_runlist_install(&ni->runlist, rl);
 				ni->runlist.count += more_entries;
 			} else {
 				rl = kmalloc(sizeof(struct runlist_element) * 2, GFP_NOFS);
@@ -4904,7 +4904,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 				err = -EIO;
 				goto unlock_runlist;
 			}
-			ni->runlist.rl = rln;
+			ntfs_runlist_install(&ni->runlist, rln);
 			ni->runlist.count = new_rl_count;
 		}
 
@@ -4993,7 +4993,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		 * will be mapped afresh on next use.
 		 */
 		kvfree(ni->runlist.rl);
-		ni->runlist.rl = NULL;
+		ntfs_runlist_install(&ni->runlist, NULL);
 		ntfs_error(sb, "Couldn't truncate runlist. Rollback failed");
 	} else {
 		/*
@@ -5632,7 +5632,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		kvfree(rlc);
 		goto out;
 	}
-	ni->runlist.rl = rl;
+	ntfs_runlist_install(&ni->runlist, rl);
 	ni->runlist.count = new_rl_count;
 
 	if (!update_mp) {
@@ -5662,7 +5662,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 			 * mapping pairs.
 			 */
 			kvfree(ni->runlist.rl);
-			ni->runlist.rl = old_rl;
+			ntfs_runlist_install(&ni->runlist, old_rl);
 			ni->runlist.count = old_rl_count;
 			old_rl = NULL;
 			if (ntfs_attr_update_mapping_pairs_locked(
@@ -5985,7 +5985,7 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 		up_write(&ni->runlist.lock);
 		return PTR_ERR(rl);
 	}
-	ni->runlist.rl = rl;
+	ntfs_runlist_install(&ni->runlist, rl);
 	ni->runlist.count = new_rl_cnt;
 
 	ni->allocated_size -= ntfs_cluster_to_bytes(vol, len);
@@ -6103,7 +6103,7 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 		up_write(&ni->runlist.lock);
 		return PTR_ERR(rl);
 	}
-	ni->runlist.rl = rl;
+	ntfs_runlist_install(&ni->runlist, rl);
 	ni->runlist.count = new_rl_count;
 
 	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
diff --git a/fs/ntfs/attrlist.c b/fs/ntfs/attrlist.c
index 7e7440c5f2ba..5d97f5575265 100644
--- a/fs/ntfs/attrlist.c
+++ b/fs/ntfs/attrlist.c
@@ -135,7 +135,7 @@ static int ntfs_attrlist_repack(struct inode *attr_vi,
 	old_rl = attr_ni->runlist.rl;
 	old_rl_count = attr_ni->runlist.count;
 	down_write(&attr_ni->runlist.lock);
-	attr_ni->runlist.rl = new_rl;
+	ntfs_runlist_install(&attr_ni->runlist, new_rl);
 	attr_ni->runlist.count = new_rl_count;
 	up_write(&attr_ni->runlist.lock);
 
@@ -174,7 +174,7 @@ static int ntfs_attrlist_repack(struct inode *attr_vi,
 	 * falls past the end of the runlist.
 	 */
 	down_write(&attr_ni->runlist.lock);
-	attr_ni->runlist.rl = old_rl;
+	ntfs_runlist_install(&attr_ni->runlist, old_rl);
 	attr_ni->runlist.count = old_rl_count;
 	write_lock_irqsave(&attr_ni->size_lock, flags);
 	attr_ni->allocated_size = old_alloc_size;
diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a8f..20cfbfa0eba5 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1475,7 +1475,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	}
 
 	ni->runlist.count = new_rl_count;
-	ni->runlist.rl = rl;
+	ntfs_runlist_install(&ni->runlist, rl);
 	rlc = NULL;
 
 	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348be..0fb35cbf000b 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -123,7 +123,7 @@ static int ntfs_trim_prealloc(struct inode *vi)
 		err = ntfs_rl_truncate_nolock(vol, &ni->runlist, vcn_tr);
 		if (err) {
 			kvfree(ni->runlist.rl);
-			ni->runlist.rl = NULL;
+			ntfs_runlist_install(&ni->runlist, NULL);
 			ntfs_error(vol->sb, "Preallocated block rollback failed");
 		} else {
 			ni->allocated_size = ntfs_cluster_to_bytes(vol, vcn_tr);
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index d90203024810..b9b0226ea96f 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2303,7 +2303,7 @@ int ntfs_read_inode_mount(struct inode *vi)
 				PTR_ERR(nrl));
 			goto put_err_out;
 		}
-		ni->runlist.rl = nrl;
+		ntfs_runlist_install(&ni->runlist, nrl);
 		ni->runlist.count = new_rl_count;
 
 		/* Are we in the first extent? */
@@ -2444,7 +2444,7 @@ static void __ntfs_clear_inode(struct ntfs_inode *ni)
 	/* Free all alocated memory. */
 	if (NInoNonResident(ni) && ni->runlist.rl) {
 		kvfree(ni->runlist.rl);
-		ni->runlist.rl = NULL;
+		ntfs_runlist_install(&ni->runlist, NULL);
 	}
 
 	if (ni->attr_list) {
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 5a1a51e1c795..aa80b8a61ce4 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -497,7 +497,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 				return PTR_ERR(rl);
 			}
 
-			ni->runlist.rl = rl;
+			ntfs_runlist_install(&ni->runlist, rl);
 			ni->runlist.count = new_rl_count;
 			ni->i_dealloc_clusters += max_clu_count;
 		}
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 2f281b7ece52..318335c38dff 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1458,7 +1458,7 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 			kvfree(rl2);
 			return PTR_ERR(rl);
 		}
-		mftbmp_ni->runlist.rl = rl;
+		ntfs_runlist_install(&mftbmp_ni->runlist, rl);
 		mftbmp_ni->runlist.count = new_rl_count;
 		status.added_run = !status.added_cluster;
 		ntfs_debug("Allocated one cluster for mft bitmap.");
@@ -1903,7 +1903,7 @@ static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol)
 		kvfree(alloc_rl);
 		return PTR_ERR(rl);
 	}
-	mft_ni->runlist.rl = rl;
+	ntfs_runlist_install(&mft_ni->runlist, rl);
 	mft_ni->runlist.count = new_rl_count;
 	ntfs_debug("Allocated %lli clusters.", (long long)nr);
 	/* Find the last run in the new runlist. */
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 33ec452559e8..bdc7f12b0967 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -20,6 +20,16 @@
 #include "ntfs.h"
 #include "attrib.h"
 
+/*
+ * The caller must hold the write lock of @runlist, except at the sites
+ * that initialize or clear the inode.  Every replacement of a runlist
+ * array goes through here.
+ */
+void ntfs_runlist_install(struct runlist *runlist, struct runlist_element *rl)
+{
+	runlist->rl = rl;
+}
+
 /*
  * ntfs_rl_mm - runlist memmove
  * @base: base runlist array
@@ -1678,7 +1688,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol, struct runlist *const
 				ntfs_warning(vol->sb,
 					"Failed to shrink runlist buffer.  This just wastes a bit of memory temporarily so we ignore it and return success.");
 			else
-				runlist->rl = rl;
+				ntfs_runlist_install(runlist, rl);
 		}
 	} else if (likely(/* !rl->length && */ new_length > rl->vcn)) {
 		ntfs_debug("Expanding runlist.");
@@ -1699,7 +1709,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol, struct runlist *const
 				ntfs_error(vol->sb, "Failed to expand runlist buffer, aborting.");
 				return PTR_ERR(rl);
 			}
-			runlist->rl = rl;
+			ntfs_runlist_install(runlist, rl);
 			/*
 			 * Set @rl to the same runlist element in the new
 			 * runlist as before in the old runlist.
@@ -1855,7 +1865,7 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
 		new_rl[pos].length = len;
 		kvfree(rl);
 		rl = new_rl;
-		runlist->rl = rl;
+		ntfs_runlist_install(runlist, rl);
 		runlist->count += extra;
 	}
 
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index a61b73d736b3..26f1896da95a 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -65,6 +65,9 @@ enum {
 	LCN_EINVAL		= -7,
 };
 
+void ntfs_runlist_install(struct runlist *runlist,
+			  struct runlist_element *rl);
+
 struct runlist_element *ntfs_runlists_merge(struct runlist *d_runlist,
 		struct runlist_element *srl, size_t s_rl_count,
 		size_t *new_rl_count);
-- 
2.25.1

