Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023545;
	b=wwT5qgZfryU7xwC2LdeWhKXxdgxbA21PrkD/up0wbFCH48G0eH+5iX0xc1DwQxHDnDCk
	 ja+zpb7AeMuJ0AzBaRDVnc9yOSj0UISINiqxbN5S8tGYzIFk3MN4mBp8nk/Wq7df/FGcQ
	 f7lC/R1xt88lEDCXjkvLJmQDBhym3LUZygTHaFJ3MfzRBmmHqnLhGOI0I7AwDz+/XV1Fc
	 1T/s1P2kSG8AXsjXlTQZFvV5XNFVZi/bunTz8VfhV/j2BassEgGuIht84I3WGMDI621r+
	 5hJ0UBZnIEJCStSO/j1KWfrcvaK65x/QEtk4sYvpK7t4oedInTaJhLXlUoXlN0f85rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023545;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1hAefv5WeilsGEjAFrvUvF5lW/rWvEsDSQKDlMIhWQ=;
	b=VyYGrtZ+29BJWDLnaC8QVHowffQxZEGrePx5xNbkZyzi+P6lv8/GTMhagTlhyYuO/j6E
	 bPG9S24sWyGn7bMqGGm4qsC2yhFbz2dVoyFO5zBhVq3tz9VNd+l4KNfknv3/OuLnI1oFv
	 n6w4hnL6qTJ1B+Wn2cQNK3YQD3DPop80wOUE1j5jDjuhFFpQUnPHHWmPHHoEmdojsX/EM
	 ZNBnf2XVvte1fCEVtIC+bn10mQf6cqFgzV6PQOEQk9Ar97Ol1qB+5T2quAmynp9T3eDdc
	 7rPoI5Ny/RtbntpxiCixCmbT9+QLMQXXw0j8VITYziXC3xcPAhiMc0tKW86EkBpswVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JPg0gizN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=RQvV6Zn3;
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744EA606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 21:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JPg0gizN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=RQvV6Zn3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797023537;
	bh=MCUfIf4kFXVfKmmPtqkO8126OTqW2z7qYOTOFYQE8mw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JPg0gizNBXxg2zhnTIhThEz6EuCUDrC5SCAkz7o00UtCBpMf1HYjVh1vQhanwgMJW
	 djm5y+cjNplZ9UYqTio9dUXR4SXgPwWbhW7Q9Ty/eFH3vIacMhrzGtOYdxmteZZ/XF
	 dZJunkC9hRfwTVkeqxvqfpEFcweQwB+8Nq5Iv1bmlJnXjp4jbtSL6tAd1HhIYjb1xl
	 blUf4v4Ic4diqpmLC3UNHCFp1Nh2RjQJxDBDX+4l5T52fzMIdsmcFX0YaS1vDtDRCy
	 AFHUF3ytp8yUbqxiV4P1E9hyWhndmSsbkHIjmIV7lKLwu1kYRO2TCbSYyf7/ceO+Px
	 58hSurbFgg6ag==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id rWtU-1QIT6GlN-r3X0JedQ
  for <linux-fsdevel@vger.kernel.org>;
  Fri, 11 Dec 2026 21:12:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797023537; bh=MCUfIf4kFXVfKmmPtqkO8126OTqW2z7qYOTOFYQE8mw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=RQvV6Zn3DMxjaYzJmm6KiW/kTJMYwDluYySNNA2CKOJmFC3eB614HkiwZaIg0rTMp
	 sdRwvRLUiaTrO5mLAVhqgcCk9w0PviVsKN63TlctdhpGiC+ZGV0rPW5pNa71LUNzaD
	 1g54MOdBNNQAQNQcXZ1PbFS9hneE2D04lvU/3BMUe8HtbX4IpIepBfz3XSBk5nGyVe
	 gXEmSjZWUu01opKBeFaKx+zYWZCH8OsnJSMWTDNbBZ1c8rZGtEY/v9DcI5ACxp6/HG
	 i6lCw4P59/Ia4M86c1GyS4LjSrQbCvE5ewEbOJz4+wGhTEHbbQ2anHVrmYZUid4cxh
	 2/wEQglC/RVIA==
X-Session-ID: iwGWKJ6cQ8aqjr3gpryn+w
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: iwYlaxMlFqJZ+HmrKquw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id iwGWKJ6cQ8aqjr3gpryn+w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 11 Dec 2026 21:12:16 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] hfsplus: check the parent lookup after a node split
Date: Sat, 12 Dec 2026 06:12:15 +0900
Message-ID: <6af0abe1941ea8587df84abccda25c742151b4b9.1796980840.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796980840.git.kyuwon.cho@skku.edu>
References: <cover.1796980840.git.kyuwon.cho@skku.edu>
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

hfs_brec_insert() and hfs_brec_update_parent() look up the parent of a
newly split node with hfs_bnode_find() and pass the result to
__hfs_brec_find() without checking it for an error pointer. They also
ignore the result of __hfs_brec_find(), which fails with -EINVAL on an
invalid record or key in the parent. fd->record is then -1, and the
new index record is inserted at record 0 of the parent, out of key
order.

Return both errors instead, and leave fd->bnode on a node the caller
holds: hfs_brec_insert() puts the old node only after the lookup
succeeded, and hfs_brec_update_parent() resets fd->bnode to the node it
holds, as on its other exits. -ENOENT from __hfs_brec_find() only means
that the key has no exact match, so it is not an error here, as at the
start of hfs_brec_update_parent().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 9250f925972d ("hfsplus: handle more on-disk corruptions without oopsing")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/brec.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852b1..6663a6a79954 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -78,6 +78,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
+	int res;
 
 	tree = fd->tree;
 	if (!fd->bnode) {
@@ -154,12 +155,19 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	if (new_node) {
-		hfs_bnode_put(fd->bnode);
+		struct hfs_bnode *parent;
+
 		if (!new_node->parent) {
 			hfs_btree_inc_height(tree);
 			new_node->parent = tree->root;
 		}
-		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		parent = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(parent)) {
+			hfs_bnode_put(new_node);
+			return PTR_ERR(parent);
+		}
+		hfs_bnode_put(fd->bnode);
+		fd->bnode = parent;
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
@@ -169,7 +177,11 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		/* get index key */
 		hfs_bnode_read_key(new_node, fd->search_key,
 				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
-		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -466,12 +478,24 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		/* create index key and entry */
 		hfs_bnode_read_key(new_node, fd->search_key,
 				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
-		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		res = __hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
-- 
2.43.0

