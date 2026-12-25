Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.125.139.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195209;
	b=JoqyYvi5i3TzfrJqHOGfSaE5DLFJ3ztK/DRQC4fl92PSzgDdwMFTo0CEzMAK1kTpTbE+
	 5oYNSJ/wDQUzJTUvnN1cqV4/0HaI1FYIgFGM84oF8mNpMjDu2D9ylow/x5n/1cEkgk1aB
	 tCqWf0TLwd3jbGA+1acX8cQVEOvrWEz6Z+ZA7pdnKKapGCPueXB7OmkMJOC3Fsmg1LAKE
	 3TlusonOLEWObAa/vm4/s3ec5d3UQygntyAvnIzW3p3ws5i8GCuiYjrqNk3sCaZ5ZobBT
	 Is53Y8VFCkIKRzdQKhNsoKQv2mpTm1XJVV4oMxm5vwsuf1dNHa1mmOPwJ7HKyU9mTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195209;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
	b=zVGDvnSIm8nBXw5djkAdLLbFc4tPEtZ1g0SBIrYrZXI6feUkqxPaQ8JDlPiMYPh8ZDOP
	 N7t3xdXnQw5l1xQ6xVDqlWIXyWXtkM1bV5Lz8Q3FQPspkO3zxqMoENErYTICuTNwkvwvO
	 sbRjOoQnMWRsIFwedN7q2rkxl6/CGNk6XkINWOZv5GxiP7ryUFfM33MjQLjw7Nln7S+FU
	 12Ruy1B6L42j7UU34cw3ctpA4ReuCir3mNQAQaemo3hbuVvt6+mIllwkg185uiUvf0eMa
	 ewL6sGHtDD+Lz1U5bTadWk/tX4TnGssFaySpqGUt3ZPZG4//5XhHnlXrEDl9OhT9dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sony.com;
	spf=fail smtp.mailfrom=sony.com;
	dkim=pass header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b=EiFhXKx1;
	arc=none smtp.remote-ip=211.125.139.72
Received: from jpms-ob02-os7.noc.sony.co.jp (jpms-ob02-os7.noc.sony.co.jp [211.125.139.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1DA606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 10:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sony.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=sony.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b=EiFhXKx1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=sony.com; s=s1jp; t=1798195209; x=1829731209;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
  b=EiFhXKx1fI4v4dabZ4Tr1u3F4iWVMwUymzqvF0OxYSKVRu9YlV1msrAT
   uvX3ycWG1UhEs8NKSlfKwaKc8cxnwrpoDY5PLFFuOht0TPTBm29VuCyS3
   v2b6uqH9KuLO2T7OQYv18fKNWaNBPjxO+Rc0jWYT60vfsw9PpJQ5wPtNZ
   n9PGxTokyBsM6xqoDV96tMEAJD90XvHnQ7pyG4UHbeF3IYK4HUtZQf6bY
   6+dQ8sCmWfPtBpW9/OrYydSBwf3Wcf3xXn5m6TNeRQR25AGN7VhdkEwRk
   ftqnX3hojhpuSkvcyG4MVR7aurdGUUQ5MjSu1w+mDg4lullvmq3uSBoyl
   Q==;
X-CSE-ConnectionGUID: 6U0AHUH5SvWjWeQR3sAu9g==
X-CSE-MsgGUID: aZ/jcMX7RXibie1L3bjeqw==
Received: from unknown (HELO jpmta-ob02-os7.noc.sony.co.jp) ([IPv6:2001:cf8:acf:1104::7])
  by jpms-ob02-os7.noc.sony.co.jp with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 25 Dec 2026 19:40:08 +0900
X-CSE-ConnectionGUID: eOjKKXIhQUSPC/ot8bgukg==
X-CSE-MsgGUID: O5TWCETWTvmlGEl+WYlwUw==
X-IronPort-AV: E=Sophos;i="6.27,166,1786978800"; 
   d="scan'208";a="82289230"
Received: from unknown (HELO cscsh-5109200313..) ([43.82.111.223])
  by jpmta-ob02-os7.noc.sony.co.jp with ESMTP; 25 Dec 2026 19:40:06 +0900
From: Friendy Su <friendy.su@sony.com>
To: Alistair Popple <apopple@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mm@kvack.org,
	Daniel.Palmer@sony.com,
	Yuezhang.Mo@sony.com,
	Friendy Su <friendy.su@sony.com>
Subject: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Date: Fri, 25 Dec 2026 18:37:21 +0800
Message-Id: <20261225103721.917743-1-friendy.su@sony.com>
X-Mailer: git-send-email 2.34.1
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

Though dax has no page cache to drop, dax inodes are still in slab
memory. Current mapping_try_invalidate() does not invalidate mapping
entries in address space, which results in dax inodes will never be
dropped. In the test below, erofs_inode count is still 3 even positively
drop cache.

mount -o dax,device=/dev/pmem0 /dev/pmem2 /mnt/test

 # ./slabinfo -DA | grep erofs
 erofs_inode                  2       1297       1295   0   0     0 1    0    0
 # xfs_io -r -c "mmap -r 0 4096" /mnt/test/file
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0
 # echo 3 > /proc/sys/vm/drop_caches
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0

with huge amount inodes are remain in slab, observed OOM was triggered.

This patch invalidates dax mapping entries in address space, then dax
inodes can be evicted from slab.

Signed-off-by: Friendy Su <friendy.su@sony.com>
---
 fs/dax.c            | 11 +++++++++++
 include/linux/dax.h |  1 +
 mm/truncate.c       | 21 +++++++++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..b1748f6c3576 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -2273,3 +2273,14 @@ int dax_remap_file_range_prep(struct file *file_in, loff_t pos_in,
 					       next);
 }
 EXPORT_SYMBOL_GPL(dax_remap_file_range_prep);
+
+bool dax_check_entry_invalidatable(void *entry)
+{
+	struct folio *folio = dax_to_folio(entry);
+
+	if (folio_ref_count(folio) > 0)
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e4d408..4907397d8b24 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -260,6 +260,7 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+bool dax_check_entry_invalidatable(void *entry);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
diff --git a/mm/truncate.c b/mm/truncate.c
index d79ab40dfcd0..e0a6f3032192 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -599,6 +599,27 @@ unsigned long mapping_try_invalidate(struct address_space *mapping,
 			if (xa_is_value(folio)) {
 				xa_has_values = true;
 				count++;
+
+				if (dax_mapping(mapping)) {
+
+					if (!dax_check_entry_invalidatable(folio))
+						continue;
+					/*
+					 * dax_invalidate_mapping_entry_sync() invalidates
+					 * entry if entry is 'clean'.
+					 * 'clean' means neithor PAGECACHE_TAG_DIRTY nor
+					 * PAGECACHE_TAG_TOWRITE is set.
+					 * Do not call dax_delete_mapping_entry() since it
+					 * invalidates entry unconditionally.
+					 */
+					if (dax_invalidate_mapping_entry_sync(mapping, indices[i])) {
+						spin_lock(&mapping->host->i_lock);
+						if (mapping_shrinkable(mapping))
+							inode_lru_list_add(mapping->host);
+						spin_unlock(&mapping->host->i_lock);
+					}
+				}
+
 				continue;
 			}
 
-- 
2.34.1

