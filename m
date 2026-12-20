Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792520;
	b=xgi0UWgVUEuBjJvzwVf2Br7iDrSZPw/8e8uRs5ljSqa6nTW9yGZ9fCLp781oMagQVSn4
	 7oWnTzsnPx+eUICHf82ciV+gxyxJ/bcl8sytSEXiDBmOPMIBaBatzeMACl5TwBhksKpdV
	 CZT7GV1615jaivS+CT1iuT7vmu62hYFcLQW1WzVhJsK4AomrvJJJSYKpg7VzoHZrq6ADi
	 cggK4f/K5S7xPlcsely6fhoff51j4CkpAzlJ2JvKtngOZ72L5yDXmGlMmU+OOIJEswGz1
	 oBZm8a6EP+QCP+oUU5mBibH+1qzNilWBiiVVBtDr7p95uJKkk3vd/f3ATsyvdDzVnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r9CwlhjMHg4LQzDK5/FqGiXYiiE0+zyEI2fd+8SIj+Q=;
	b=cd6hkQ5N5ZpSwy7qB7BP7aean1s1Zem+3iJsC7PehlY2ibSLOz2ea1bvnXKrhfyCSoi1
	 Rp1yys+0eoUQdBcd7gsTvMljR2rH0lsGH6Zfi7tj7mV9PhK+8TKf1BCBnAE+QK+OdPbGn
	 HKrwKQA2wyXKlLTPQFnS9/IdCiraO9DzRevmrAdpMkvaJUh4z9aZm324EkOmQCYSf+TQh
	 INLWFmXX0HeZwlV9ODWktw3xfFJuqUTb4yVlmFIXtLCxpX57sLExmk1Bsdc+iBzh9Ipct
	 u0IwH347d5W2rQHpmC1Nei7G+kGd5AyVPmOeV0YMevGNV16x5H8rfZD+aSXum0GAQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbhQ031Y;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782A4606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 18:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bbhQ031Y
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so972897e0c.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 10:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792519; x=1798397319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9CwlhjMHg4LQzDK5/FqGiXYiiE0+zyEI2fd+8SIj+Q=;
        b=bbhQ031Ykdy0DctP+8SWBgNUOfKuKzYggnUs2o9+drzkVZQZXKFebaixpOwF6rXclb
         lOkWvo2W0ze7TftAmEUUwJ88HRo0EH7btUHO45dBUapet/VzhnCVlIcagY/NF7bX+971
         Mbx1bXEomCqgVX6at55vZlSGVbJMg3BqwRMMNyjX+OllE568Rsjc0OHBVa91Wz7CVTLX
         PwUguFKsI+V2h9SlsjwxIyW999WFvFNCpHaj2GJiskKYnklcFeVv4qIVGP9w3bFB9Z6O
         5sVutZVb80cvC3ifYldXnzePTrZVWW06+AlvdrQSAJxb3dHVEdtLt3VA4q2oEestbp5D
         8Kng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792519; x=1798397319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9CwlhjMHg4LQzDK5/FqGiXYiiE0+zyEI2fd+8SIj+Q=;
        b=Lr+jAOx4Im190ZckusDT069O+CdPkqpGBQJveIYozu5cn/RDl8rTe0+0RM0zKQR9zP
         TFR3LMEbEHHnxYB/O9zBIkoQm5Ic4UHKIe2z+h6vu+wH5pNb9b3K7fR58VS/kZ437++g
         Gzlc80vcE9DB5dIKXqfcd7lvwSLd/RzsQ326ItuabM3R/iFqp/IyyTVxnFwwp3iaT7SE
         aGC3eyNbwQsQc1yuvDJqSMEf3E6QiEYRXU/CyMVO57O2W/Y2kz5U5wQbC/SkuCG0vLgj
         OewnDApLj9tXmnzJ+QxXiVJHdMsBWLCZeCc8voWxXZuS0AyUrhfFEsaeFnXK38Ebd9Fp
         IjTQ==
X-Gm-Message-State: AB4q+uF1M6mQyxRsI4liO9n4qTjqXUdt42UKPsOHxviwMi8a46ZbyVOM
	FIu9cN+0Cn82huwtm/nzc1lU+MpW1LCaj/94OVORHoihKpe5iKI2X4S3
X-Gm-Gg: AZFdTZeg+LKo8pvHu2OFF/ZabrzLF7LFlMFDKZMIGLX3aHx1LInyi7SsgLQHKs1QauG
	1SQKw4Kr1+fHucmrVASE7Hgq244afAh49OXvaWSDt/ni6ppW856t1joBdlHo/BcM4v5q0dDX3Aq
	OqF0bID5xKNBsYpsC4qkmq5elUIgcfLYUSQr2mwuJVHDZTx9IiA2HcqVzWwEIdlcBh/qT/lBHGw
	cQEZq+whh8f7ebzdd6ccVH2BAIG3MUHKhjumXKfxS2DOfGwut1BY7C12zt8+p/fdDRhbgWOyD2u
	aWXBzrxVwzdneHU7JpBfZHjaNyCStFQbJevGpOEYHHblQtVA3VTiCMPbPhJxIcNilWQvTdqRMhH
	vsksQgY0xkjGRNcYaJqte7Gtg08h2R4vvwMdoaYZRuU34UE8IpctIBIVzC/yFnr4lIuRpWlnU5T
	+ejYzZD0bZPPo6aWyhp68ruZFIhvGQEVTrE1A2XnMCszWlrDd7FosBMeH59kRbZOjRxCLz6FEaG
	tSp7aT6cu83m5WCKWw7fAu8LXLr6bUbuf5Evm2MH/U+15MQ0qg6O6bu5kMWEsYlt+OCALdJ6yA6
	l9aIWiuT1J0E+HW4T01oqnVnhZGcHHnETUl519CBcraKTc4HFspFiog47NqH3nT0V3QgjDBms20
	AJ3GPl5W13W8L3bIsmEJHxE88fKtsoLHtZLJCWT5LlbFLz0r1DkgpG3GSCT5FxJXryAfRxMXYBH
	xtxSysFgd7lpE7+yEEbh9JVMbmar1p5Qs8n9rgATwrGZ0=
X-Received: by 2002:a05:6122:2088:b0:5f1:d7c9:e92 with SMTP id 71dfb90a1353d-5f1d89670c1mr1315555e0c.13.1797792519261;
        Sun, 20 Dec 2026 10:48:39 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9028806sm1165949e0c.7.2026.12.20.10.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:48:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] hfs: check parent lookup and __hfs_brec_find() after split
Date: Sun, 20 Dec 2026 18:48:03 +0000
Message-ID: <20261220184803.41099-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

After a B-tree node split, both hfs_brec_insert() and
hfs_brec_update_parent() look up the parent node with
hfs_bnode_find(tree, new_node->parent) without checking IS_ERR(), and
then ignore the return value of __hfs_brec_find().

new_node->parent was recorded when hfs_brec_find() descended through
the parent node, or is the new root created by hfs_btree_inc_height().
Because hfs_release_folio() frees unreferenced B-tree nodes, reading
the parent node again can fail with -ENOMEM, or with -EIO on an I/O
error or a node that fails validation in hfs_bnode_find(). Without an
IS_ERR() check, the error pointer is dereferenced in __hfs_brec_find()
and hfs_bnode_put().

In addition, if the parent node contains a record with an invalid key,
__hfs_brec_find() returns -EINVAL before updating fd->record, leaving
fd->record at the previous child search position and inserting the new
index record at the wrong position in the parent.

Check IS_ERR() on the parent lookup and check __hfs_brec_find() for
errors other than -ENOENT (the normal case when there is no exact
match) in both hfs_brec_insert() and hfs_brec_update_parent(),
releasing new_node (and the parent bnode in hfs_brec_update_parent()),
keeping fd->bnode valid for callers passing it to hfs_find_exit(), and
propagating the error code.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Rebased onto the current hfs tree (vdubeyko/hfs for-next, 2c73838e66db).
- Dropped the hfsplus patch (already fixed by Kyuwon Cho's commit
  9e654f83bfa3).
- Checked __hfs_brec_find() return value (res && res != -ENOENT) in both
  hfs_brec_insert() and hfs_brec_update_parent().
- Updated the commit message to accurately describe new_node->parent
  origin and node eviction via hfs_release_folio().
- Added Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2") tag.
- Kept fd->bnode valid on parent lookup failure in hfs_brec_insert() by
  storing the lookup result in a local parent pointer before releasing
  fd->bnode.

 fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index b8d6820..8ef270f 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -150,6 +150,8 @@ skip:
 	}
 
 	if (new_node) {
+		struct hfs_bnode *parent;
+
 		/* get index key */
 		res = hfs_bnode_read_key(new_node, fd->search_key,
 					 HFS_BNODE_FIRST_REC_OFF,
@@ -159,19 +161,28 @@ skip:
 			return res;
 		}
 
-		hfs_bnode_put(fd->bnode);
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
 		entry = &cnid;
 		entry_len = sizeof(cnid);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
+		if (res && res != -ENOENT) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 
 		hfs_bnode_put(new_node);
 		new_node = NULL;
@@ -482,9 +493,21 @@ skip:
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		cnid = cpu_to_be32(new_node->this);
 
-		__hfs_brec_find(fd->bnode, fd);
+		res = __hfs_brec_find(fd->bnode, fd);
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
2.39.5

