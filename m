Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147741;
	b=sQQW15LqEiFGhKaPmj0n5e+BSnG3mrOsJPAllIgImt9ozNX70Lw7ot4WCXYYVPzVGj5q
	 5ir9gDhe8TV/5VnOrTeoUrKcpUSNT7QVvXVtgEhPvJifg3FMSMc/koXDGd7qdh6vhkKXa
	 yfQfUQARq4ZH441cUs6CCk29wsTGGmCUGSDX9Y01EERs8ufcPzGJhpQZFfl5Baj4eIRlt
	 9Oozb4ZxV7ghN8fdrOQWbm6uKEw3O00JZIv1wLGlg3sLBJg0XbDiEH0NkW/ECp7XRdTga
	 b9SeFxKnKDI9ZpKNzPCOoomyUSpxzNBTI9REp8m8M/m/bO4Z2/q5MpIFO+ps24iKGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zuIcxd13aVT4ApWa6wFDQZXzX4bPgMMBB1dlY9CUzY8=;
	b=PPQwH4GsKB64GMbdynreMlGR9Xcfe9jPWJpagIiAIa5VFTuyNn2kTAcFb10KmQm57euW
	 8SfOlal4OPuIDgOuS8blBmLj38x00+aqcSiNwTdJUcFR2mzdOW2Ne+We/VNr3GoMsKLEw
	 Tbdg4z74rRqt6KIzjlLQRA3p/Dbay1awKmU3ju5QZdd9JWVWSTzbpvL+bqnn0vX314N4Q
	 Bm0jEh61HOL69bSZbJ0m5dwU9EQ1Xmph22zC9orYFP6mi8Pggsm4s3pZ2SEcjplEW7Q5S
	 A/ZWkt1pcGAQkWxGqyQfCbpALhATE2HeReSDiFT5VZyupbPDdv1k8zy0vTqkYXlJBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlNeptwZ;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF35C606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 21:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF35C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlNeptwZ
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so1455649241.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 13:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147740; x=1798752540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zuIcxd13aVT4ApWa6wFDQZXzX4bPgMMBB1dlY9CUzY8=;
        b=rlNeptwZkAJRrhP1Iubba7ssJW/G6XGZjTag3wfNnYDHgXQ6cSjrcbXVbULSNrBN+P
         DbyThb9QtTZ2fS10LZgMGsyWWfYVd5lNqdV3fSIuPGO78NsUlg1NCs73wWe66dBzmaDo
         DaTIByfqYx5KwpUCcEi3+zp6A0JFSAbpMAhs+aM2dbWorIbpBJL3k9EUDFQPHY4f23Sl
         38mQ9+zAryvm3CFTKOHBkC9G9mh+SfJZsWLhWeNzhCkM9z9NQXyOJ0xt8nZLOQhQ6L2M
         QQ6XctAwxaHzJaxpI8RCdWCEL79vFh2D1BALY6cGfe71MdNDNUQxPL+flAxRNXlD9ED1
         Nymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147740; x=1798752540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zuIcxd13aVT4ApWa6wFDQZXzX4bPgMMBB1dlY9CUzY8=;
        b=MeCHJaXH8u4Vej897g1i8f4mAad2tR8e7DsBmuahfZckTmHGDbSS1HA3Rtg9YIv8/l
         qBbP+4ONdMSxFUwNBrPx3UYYNlAUO8bh3+pbhiX2e8IRsplJlgcm9RmmS3ILvYNH4FYw
         VdaAuZKWC04qXggiJE/qO3whWjwM7d2Nz1MfiYMML8yxeP7Wiuo47fmQ6Mw2Pba/u2Ke
         wqoEwBL5L5rMGTXY+82AV+Mp5bp0fzxvYVMXGGZ76tv2mh2a1n0F8quU2To0YuZsVOaR
         fkQBRn9NsHA4SO1ZH+zh2RfyK3vQLUNXcY0El/h6hbAK9OjzYLD8HYEYR0dqUbLeGS8i
         Y+rw==
X-Forwarded-Encrypted: i=1; AL+hErH/EWilFSC7jXm6ei2YhTMr6NxLgKeLKIWU+y6feJ4hEyc/dwxZR0nVvZpX4sGbQDh8UNIlwPbwiIWrgKSv@vger.kernel.org
X-Gm-Message-State: AB4q+uFoSORpvYB8toh5I3Ml4i5trLuvjKKUD3Q7gLxX+0eYdwuAnZwu
	VMV2n4tLRyjHiD1CtzRrl8h3A3IyEOw6oRYPuo03+gDATa3Bqj1Nlf3p
X-Gm-Gg: AZFdTZe0fQW8pwNVi3ycoi6nd0xRf0t5kT3A5m+t/KP87/8AcrgLhz4IjHeFbGZy94T
	Cv4mT0OjNBaP93JKCIxP+uUN3LKyE0EepOAo5qHmexBvs45VEqiomcdK6bEAxykR3Yx2guWLlYu
	ABvbVYPdfHDjhGWr+zI+tZ8BvQWBhTAkb7wux4vNwMsx4U786cI0J/CyJRKYWyUaMzo2mftXiot
	VLFnpxBJ7sMb+HMDzQIJ0YkZdTtocpws5scS8JyokZlEA9bfoIMyUj9h/zsTGut8PIpQaP6DLva
	+SFF1vJqXAKU8p5/lKhU+xV3cNxNMfhb812vI0uwib5szy5uXLm2YZwGPyw2B/N3BUVZOpN3k2S
	m+UCBn2yrsXZYcCUnR99LsgEg9DIUiVswbdJIX+QX/lqR9Js4Gh8xY8p+O5qt0Xnagwzoogf1ms
	NFmwjRIlQi2/KNwyUP/QDzz/fpQIr6min7UuDppRMYFmn0MVl2ebWNEibxrrShdJp4biwXDxIaU
	gzfOtG9SAZC86d21WhKL/9Zfk2+oEqNcXSj0WeLxM+y4ZKtlq7t2FyJaS/AVFCHfgc28B0vFVpY
	MmtyRDsOEwlB5ASo/uk3LBe3GrU7QZNY5La3/LB1mveqAo3gW94Kolj0vGmd9QZtMa9EhEU32uG
	2gMsvzrz8bvb1u4e3sOug13NfiinXqp89rA78z/CVIa4+Y6qtpoQiNMCfq6EbdUUS3Lo1uRiJTd
	Ch3w==
X-Received: by 2002:a05:6102:38ce:b0:7db:1d04:1bd5 with SMTP id ada2fe7eead31-7ddc0007652mr3356370137.19.1798147739816;
        Thu, 24 Dec 2026 13:28:59 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (86.66.108.136.bc.googleusercontent.com. [136.108.66.86])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908fb1b3sm5390140137.10.2026.12.24.13.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:28:59 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: slava@dubeyko.com
Cc: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v3] hfs: propagate errors from B-tree parent updates
Date: Thu, 24 Dec 2026 21:28:40 +0000
Message-ID: <20261224212840.2336-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222224040.15289-1-davemadmaxxx@gmail.com>
References: <20261222224040.15289-1-davemadmaxxx@gmail.com>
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

hfs_brec_insert() ignores the return value of hfs_brec_update_parent(),
reporting success even if updating an index key fails.
hfs_brec_update_parent() also ignores failures from __hfs_brec_find(),
leaks a bnode reference when no predecessor record is found or when
hfs_bnode_split() fails, and ignores failures from the recursive
hfs_brec_insert() call.

In addition, when ascending to the parent node in
hfs_brec_update_parent(), fd->bnode is left pointing at the child node
that was already released with hfs_bnode_put(). If a subsequent
iteration fails and returns early, the caller releases that same node a
second time in hfs_find_exit(), triggering a kernel BUG at
fs/hfs/bnode.c:540 (hfs_bnode_put()).

Similarly, when a node becomes empty in hfs_brec_remove() and the code
ascends to the parent, the return value of __hfs_brec_find() is ignored.

Fix these paths:
- Propagate hfs_brec_update_parent() errors from hfs_brec_insert() and
  release any pending split node reference.
- In hfs_brec_update_parent(), check __hfs_brec_find() (accepting
  -ENOENT only when a valid predecessor exists), release the parent
  reference on error paths, keep fd->bnode updated to the held node when
  ascending or returning from a failed split, and propagate errors from
  the recursive hfs_brec_insert() after dropping temporary references.
- In hfs_brec_remove(), check __hfs_brec_find() and fd->record < 0 when
  ascending after unlinking an empty node. Return -EIO when no
  predecessor exists, since this indicates a corrupted index node.
  Leave the trailing hfs_brec_update_parent() call ignoring errors
  with a comment
  explaining why: the record is already removed and the old parent key
  remains smaller than all remaining keys in the node.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
This follow-up applies on top of the reviewed HFS v2
("hfs: check parent lookup and __hfs_brec_find() after split")
rebased on vdubeyko/hfs for-next (2c73838e66db).

Changes in v3:
- Return -EIO instead of -ENOENT when fd->record < 0 in
  hfs_brec_remove(), as suggested by Viacheslav Dubeyko.

Changes in v2:
- Preserve the trailing parent update in hfs_brec_remove()
  without propagating errors, and explain why.
- Check the parent search after unlinking an empty node.
- Document the double hfs_bnode_put() kernel BUG.
- Split multiple assignment for checkpatch --strict.

Validation:
- v3: Compile-tested on x86-64 with W=1 (brec.o and hfs.o).
- v2: Tested by Viacheslav Dubeyko using fault injection,
  xfstests, KASAN and lockdep. No new xfstests failures.
- Runtime testing of v3 was not performed.

 fs/hfs/brec.c | 44 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 8ef270fa3..57db66f1c 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -146,7 +146,11 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 			hfs_bnode_put(new_node);
 			return res;
 		}
-		hfs_brec_update_parent(fd);
+		res = hfs_brec_update_parent(fd);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 	}
 
 	if (new_node) {
@@ -205,6 +209,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	struct hfs_bnode *node, *parent;
 	int end_off, rec_off, data_off, size;
 	int src, dst, len;
+	int res;
 
 	tree = fd->tree;
 	node = fd->bnode;
@@ -229,7 +234,11 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 		hfs_bnode_put(node);
 		node = fd->bnode = parent;
 
-		__hfs_brec_find(node, fd);
+		res = __hfs_brec_find(node, fd);
+		if (res && res != -ENOENT)
+			return res;
+		if (fd->record < 0)
+			return -EIO;
 		goto again;
 	}
 	hfs_bnode_write_u16(node, offsetof(struct hfs_bnode_desc, num_recs), node->num_recs);
@@ -267,8 +276,16 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	hfs_bnode_write_u16(node, end_off, 0);
 
 	hfs_bnode_dump(node);
-	if (!fd->record)
+	if (!fd->record) {
+		/*
+		 * The record is already removed; propagating an error here
+		 * would make callers skip cleanup (e.g. updating dir->i_size
+		 * or removing the thread record). Leaving the old parent key
+		 * is safe because it remains smaller than all keys left in
+		 * this node, so lookups still reach it.
+		 */
 		hfs_brec_update_parent(fd);
+	}
 	return 0;
 }
 
@@ -419,9 +436,15 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 	parent = hfs_bnode_find(tree, node->parent);
 	if (IS_ERR(parent))
 		return PTR_ERR(parent);
-	__hfs_brec_find(parent, fd);
-	if (fd->record < 0)
+	res = __hfs_brec_find(parent, fd);
+	if (res && res != -ENOENT) {
+		hfs_bnode_put(parent);
+		return res;
+	}
+	if (fd->record < 0) {
+		hfs_bnode_put(parent);
 		return -ENOENT;
+	}
 	hfs_bnode_dump(parent);
 	rec = fd->record;
 
@@ -446,8 +469,11 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			printk(KERN_DEBUG "splitting index node...\n");
 			fd->bnode = parent;
 			new_node = hfs_bnode_split(fd);
-			if (IS_ERR(new_node))
+			if (IS_ERR(new_node)) {
+				hfs_bnode_put(parent);
+				fd->bnode = node;
 				return PTR_ERR(new_node);
+			}
 			parent = fd->bnode;
 			rec = fd->record;
 			rec_off = tree->node_size - (rec + 2) * 2;
@@ -474,6 +500,7 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 	hfs_bnode_dump(parent);
 
 	hfs_bnode_put(node);
+	fd->bnode = parent;
 	node = parent;
 
 	if (new_node) {
@@ -508,9 +535,12 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			fd->bnode = node;
 			return res;
 		}
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
+		fd->bnode = node;
+		if (res)
+			return res;
 
 		if (!rec) {
 			if (new_node == node)
-- 
2.43.0

