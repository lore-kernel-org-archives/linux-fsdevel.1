Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979265;
	b=3hUH26E1qholxQnfluZoXjGAmlbSL/25kGpyfx5W+dL46/VgsoGCwwJSEhn246gZ4euZ
	 MAwc1IkHTHE9w5O59uL94fc5ZuzqqzPNQ46eImQlruJ1D8v5fJlwdKmTvrHFzWomhVKPu
	 papMP12JGM4vzEssVpc97NoS1QxGxJZ9OPxC8deqMZN9zKYdNgVBlHExCuwIjT9Y+mAG0
	 J1uUxcX9pBhuXP/jDhlgMg6fYm2PnMSPjyDXiUVS6nOWMh/SFiybpWqbFUg6lIDowG/Pq
	 oUduKlRA+QiFNFmzri4rXN42p7vyLnwMNJiTIYCw9Cvj0AljeyjzxOmeRLoo/WbjgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIdU7pAiwGQ1QYObudwyPmMsU/o1JhCEh3FcI6IWq08=;
	b=r17jEkfEFW5DWsA+VYhi2Hnriw1/qo3U6GUVPhvziPlR1jyTSnao0IuBllwVBqZfRk04
	 7yiixfCKVqtbfux5bLXSXgfdkQTD90UEWuJmiXF2qabcUq9VEkOJuEKYQi4dwaAiZJ8Za
	 eo3WJzFhBnhERtidYIIS+F/Ziyh1s3YG+m/cBl40QLDMJvZHtXZHgNkMjPjoMMLrqUW2D
	 p8OhvYZxCg3Q5YlqmKJTB11pK3k9WyISv8CBgAif4ZgdJlHOgUaOFX/TvYRlpYxjMY9eD
	 gPmzFQ0sUjfitelCj/anwxzoDG695Jv473hAMGguzECjcm8FIY3jiCpY1bMRxjVvVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jZPLGGb;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84735606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 22:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84735606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jZPLGGb
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a36679832cso541523241.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 14:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979263; x=1798584063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIdU7pAiwGQ1QYObudwyPmMsU/o1JhCEh3FcI6IWq08=;
        b=0jZPLGGb7ioLj8rNHqUTFpfXT5imfb80aKy6413TJOZ27haq+EzT7PCKGJ737hWrLT
         VvBnhbJGDK5eHimgWCtlVDF/QTTtuPQi5UyuE3O6QEEm5BH3kGnfpnB2qgQg5CdkS/2n
         t8jqti0Sbv+0W0ODO3eYIfPrNMO0fb83gjyEItMhnAV3S+i34cuHS/8gVB3zSJti5I6G
         FqTH8+o5F/YYOra+nokD26LYKHPCzVMnABIFg4UfI15KwTwQsBtf+KyNx2JozLnI2Cuj
         iIydfe8jB8N2OEHfUk4yPXeAl5RuF7wrXW0O59CrYfgzeC0ab8JGcjG/4Mis3epceX7/
         XyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979263; x=1798584063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIdU7pAiwGQ1QYObudwyPmMsU/o1JhCEh3FcI6IWq08=;
        b=uXVzC5x4PGfk+Z15R34I6poebmkWYM20Jiv9vdMKKxLY42dRkrbNAT29LooLc3mEhQ
         OlhBm4eaVsMJPvlC/S2V0lJMnS65jsRj40VPW+EWz4l1n8a08m2HnDBdfh4AGVy8A95k
         IeJc6swgx5mk3ZSZ/H05uBMrw5fZBNThDxnDt38zSr4Z0sMP2tbTcFFjaSr2/MLR5vv+
         OOmjiZpJKIcEebSfqU05CA4Ny5yEZil4nZ86sySGZRfOiM1uWvcj7RntQn78aSssc3Hv
         QLLTd48xm6HcUI/ZgZGOjcDq2LOtcni9yQKfDQDXHUomccQu6QbZPAx9PTKFY3pQXPbe
         k38A==
X-Forwarded-Encrypted: i=1; AL+hErEf8IuRCDZV1M+4thHIQjZPCpAivjblTmn6jd7kRDieE8UBzqZ9vOl95w2y1+Da68WAGZySn3LZKAEP5rHD@vger.kernel.org
X-Gm-Message-State: AB4q+uHwvnIiQzsKJtlLaq0HhM/mGpgrxWIQSByb1otVz3j1pr30jL7F
	+d2DugTuWLsTAmX0MSj0Ike5A0YT+7MECJi7aH4K/Yjb5M+babUHv9dx
X-Gm-Gg: AZFdTZdX7GmnPQ5QOE23d5YtNfxsqywTTyncGXk0+jkujpdQdlvRAsIocituQN+wosu
	93XfIwX4qllqEk3GmGKhAOprPscyw157ICUGF6m+ver8tt+/Siugt/pCeNsVle2cbToPTADiqP6
	kCMnhF6LBPximCyfibauyNDGcOJuCC+Q+mB6aJAQcLO3T+8sb4h9v5xQN2h68ddpnhGzis5xQy1
	oW8t+jllY4B3P1CHuHbQA3ginkisI7BXJQ/2nb+zCwzj9r2Pcl3A0uWbF39KfQ3edjGhC1Ll+5g
	jdVshr86+KAtJeGC0mXW/o+h5urd0vU38LdpHdN9oStC4YRaj+4o1aD11Cj14SN7eFtb5bhvgE0
	PTcVVobEB1aaAs9cesGgjIQcItVhDZLXTjCJr+HCHm/z/DgZ8qnVnlDIrKJcI3T/DztQDHwr0+i
	Vh0xL6oLpx9ravt850q+s+iCPB2wlLRjm+Vw3SICH7VDYkks7p0fTLR6oAQ98YGLhP+KAx4hlt3
	SievbtQmTUuoz8nNqebUNoopCD2aqCeyvhRCafmL3lt6bPUvZzmFw1p3xMb5gCy/Er+oOKjzDRc
	fBzpGM2ecXq+ap0d9xgU6lAgllGHpK2OOK50n+oRzKZa+yko6WoZqR4EXT4UuBQsf7fJ393/Hcr
	9iZFBWtulRzHKR1Soqkjf7r8a+6V38K4Lv2zafRFfggAsunO4XMQ+K21HR0QQ4sSsG4jI/BjomR
	A=
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id ada2fe7eead31-7ddc005af7bmr1600313137.21.1797979263475;
        Tue, 22 Dec 2026 14:41:03 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (83.151.23.34.bc.googleusercontent.com. [34.23.151.83])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd901cf7e3sm3957486137.0.2026.12.22.14.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:41:03 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] hfs: propagate errors from B-tree parent updates
Date: Tue, 22 Dec 2026 22:40:40 +0000
Message-ID: <20261222224040.15289-1-davemadmaxxx@gmail.com>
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
  ascending after unlinking an empty node. Leave the trailing
  hfs_brec_update_parent() call ignoring errors with a comment
  explaining why: the record is already removed and the old parent key
  remains smaller than all remaining keys in the node.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
This follow-up applies on top of the reviewed HFS v2
("hfs: check parent lookup and __hfs_brec_find() after split")
rebased on vdubeyko/hfs for-next (2c73838e66db).

Changes in v2:
- Dropped error propagation from hfs_brec_update_parent() in
  hfs_brec_remove() and added a comment explaining why ignoring it is
  safe, per Viacheslav's review and test results.
- Checked __hfs_brec_find() and fd->record < 0 in hfs_brec_remove()
  when ascending to the parent after unlinking an empty node.
- Documented the kernel BUG at fs/hfs/bnode.c:540 (double
  hfs_bnode_put() via hfs_find_exit()) in the commit message.
- Split multiple assignment (fd->bnode = parent; node = parent;) for
  checkpatch.pl --strict.

Validation: scripts/checkpatch.pl --strict reported 0 errors,
0 warnings, 0 checks. All fs/hfs/*.o objects compiled and linked into
fs/hfs/hfs.o with W=1 and zero warnings on vdubeyko/hfs for-next.
Runtime xfstests, KASAN, and lockdep were not run for v2.
 fs/hfs/brec.c | 44 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 8ef270fa3..a218db64b 100644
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
+			return -ENOENT;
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

