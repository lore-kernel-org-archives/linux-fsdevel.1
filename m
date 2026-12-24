Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108425;
	b=0YkPFdQcp/4+URd923GOk7wE4qjKw00gqqKNFI4lcw82ZKaSkqnzJvBCS9UJklh97voA
	 tmyKMR9jC23KpXMxO0/dC9OU4EaJwhftPpb0qYCmDa2kz6tGJPawIAeKnsqeb0yNNkJYO
	 EAXSAqDg88nbt2UMSIbMw6mao2zTwoVz6m9i7QoSp7Es7lnhim51PKSfMaYq2E5t0XGWe
	 +FW2p+KH3vZ/QT4DFAYhBLp+Bi+1HmqNUuf1hCiOEoT6fIW3ItAHkcXxgepRureDObq1R
	 Wo56fkDf4RaV4NToUfKizZfjkY2IheMsY7NQoIUEA0XKUX0quFFd/7aUlqOafxcB3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
	b=chTv0GwlQ+ZyITB6Dq3sMhSJpkNi/JXb9nVyeT5JsMB7bDBQoWYF5XPJA6dyCg/XGYlG
	 lPIgOfw98bZyOktA1UnzKofoVyIu3eMdWaOZLRGbdjTD9YFSBRFGLaKkRO7qQq8/Jt0+A
	 pVghLWox8+t+JkLtncrYEG2GmRKE1rw6KxvA5gsNgRQ+I88oTp2cVsVMCCtDlyK6YyWwr
	 hR+cisBop1RNAyzp2H6d1TmOX5f68np/xcOWf4WBb1uS1412ENVzDncg6tgsrlYP2Mn8i
	 5w/X1qy/dLyhjsGSoIlfnicn3oJfVu66e95LxVEY2v6fwkM5R+5w75VFuKMO2b2KJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v7sAI/G6";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7278E606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7278E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7sAI/G6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso5391184eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108424; x=1798713224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=v7sAI/G6ovszd8jowtkWqmMAjfNjdUSBdPeYfVAokjzGVYmYsk8V9BC1ewxoQwo2mp
         UqUDDpzg0AAIFKYOdt3oEkXSusfDHMzifs7/nOeEY40L/uy8W9yyXJMZ5jBtpD9r7Pov
         GoNMC43O6Oej0PUcOAeQ5b3SATYvIA202Od0828/mckApwp9OVw8YLvm8uJaRqQ3s+ZX
         QVVsB2ymXPa1Xq82i25NJrBz5vlY6/YVljiKW+JVs51v3+gzNpvTwKirnzOU8e4tCCEF
         u38r8RijxHLdIxWhmxrbzemdsb0nIykcSdyoc1ciZM+/0FqQOTeIuR1yOVdhbuZn52uK
         LURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108424; x=1798713224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=mj6rEUZl1o5cJASvFhEU0JX8qb00o4FZdMmy8tfJJHGtldE3ha5uY/mYwkY4x4n02t
         FwKCZcRPGCiotQcKz210PTWccOZKUikto4coZFPa/LekYet2duzUjf9nsnVm2mnDOzqQ
         ZJCVSi+pKIYKU++k6obqPfUgLsA3Vay4CE0DeddwPXBX+4LbB65TN3E+eyXT0EDjbAvr
         N8c+0FbG+4SunE6rUFqGekSl2/vozp/17YhvCMtHFO66+hSGKIfX7Vn63NYzIiBpZUGB
         AYw9iyuE+TNPTO+vbkwBGeNVv9tVd3zRTF7cVmrgo5CbQIDdcgYRlHW14nos+6LtHVos
         7jxw==
X-Gm-Message-State: AB4q+uH28ud698KPPx+FfDo9GnLsVAJT9+0SqyNJ4j5G0fLmxu9BjJPL
	IFmZ3yn+th3vLCyXVyVCeRNl3PVyi2sDudxjcZXA6TyxKXi/O/27Zsag
X-Gm-Gg: AZFdTZeuy2CxOlNLFK7SpnSeMpviIQMSy5TUv5565FOjT3ackSxfyikcpi+Tq5jRPex
	pluCxwwC+95LTTw0Q8FeraHXQxBfI9Zc/y83utidRhJxrwu+r4fuXb2odJCyxMvXl3V9qWI0G17
	zAk9BrTA+dss6d1zm7ZAR6BMxoJkQAMbF/xX3Y0pXIdXGcH03hdGm3hbABeE9DponzhLrH4DJie
	PONWEgR0LYK/hJC18HDp2B8Lj/y8S7AyOk533DlhzN3Z99bkcgVbDsrnNC18Z371sM6bmlU1Vo9
	eyFZYilxZgqTK8Wz33bhsQxMNpYyosRF2i/zY12SULNqIxaKp3Dvm/mpsevk+jWF+qEO+7Hojea
	nV/8oPIVmD/6bBCIfSW2x4nq1GhcvrYsqlMPiU46AHfR0IzRrbMIy20BCcTJpyePxpOFRJq8PqO
	5w7ns/tjA0C6iJkUK53Yuh8fKv7/gVR3bl+XR1kR95ndTtGLXRTX6TNPKng8KAKgrML7ENfxq6E
	wfHSfKvWLP6Ckpe9abNOzGeWzD3CLHRL+HqZH1RD/PsPxYc9qMOEnlLCk8MLlCOHAWcmTve/+z8
	Db34wYiQCeraa8gS68oiVtIj3khVS+E7K1tCucaB4RSq8SIFilDeslZ2BHVODLgKXqKz6oG0XEJ
	BB9XsUF6P+Thoigg=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr11897429eec.25.1798108424506;
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm46115589eec.4.2026.12.24.02.33.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>,
	Baolin Liu <liubaolin12138@163.com>
Subject: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
Date: Thu, 24 Dec 2026 18:33:37 +0800
Message-ID: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

ntfs_index_entries_inconsistent() does not verify that each entry's
INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
can therefore contain a separator or INDEX_ENTRY_END entry without
INDEX_ENTRY_NODE, and a leaf block can contain entries with
INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
block carries a child VCN (such as ntfs_ib_cut_tail(),
ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
overwrite the trailing 8 bytes of such entries (which may belong to
the key or entry header) as a VCN.

In addition, ntfs_index_entry_inconsistent() checks key and view-index
data bounds against the full ie->length without accounting for the
trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
whose key or data extends into its trailing VCN can have its payload
corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
key_length or data_length exceeding the allocated entry buffer.

Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
validation and the ntfs_ie_end() break, matching fs/ntfs3's
index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
and view-index data cannot overlap the child VCN.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Suggested-by: Baolin Liu <liubaolin@kylinos.cn>

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v2:
- Validate INDEX_ENTRY_NODE against ih->flags for every index entry
  (both separator and END entries) in ntfs_index_entries_inconsistent(),
  as suggested by Baolin Liu.
- Drop ntfs_ie_vcn_check() and its three call sites in
  ntfs_ih_reparent_end() and ntfs_index_rm_node(), as every entry is
  now validated when the index root or index block is read.
- Reserve sizeof(s64) for the trailing VCN in
  ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
  and view-index data cannot overlap the VCN or exceed the entry buffer
  after ntfs_ie_dup_novcn().

 fs/ntfs/index.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..708ebcf 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -34,9 +34,11 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 					 const struct index_entry *ie,
 					 __le32 collation_rule, u64 inum)
 {
+	size_t vcn_size = (ie->flags & INDEX_ENTRY_NODE) ? sizeof(s64) : 0;
+
 	if (ie->key_length &&
-	    ((le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key)) >
-	     le16_to_cpu(ie->length))) {
+	    le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key) +
+	    vcn_size > le16_to_cpu(ie->length)) {
 		ntfs_error(vol->sb, "Overflow from index entry in inode %lld\n",
 				(long long)inum);
 		return -EIO;
@@ -55,9 +57,9 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 			}
 		} else {
 			if (ie->data.vi.data_length &&
-			    ((le16_to_cpu(ie->data.vi.data_offset) +
-			      le16_to_cpu(ie->data.vi.data_length)) >
-			     le16_to_cpu(ie->length))) {
+			    le16_to_cpu(ie->data.vi.data_offset) +
+			    le16_to_cpu(ie->data.vi.data_length) +
+			    vcn_size > le16_to_cpu(ie->length)) {
 				ntfs_error(vol->sb,
 					"Data overflow from index entry in inode %lld\n",
 					(long long)inum);
@@ -399,6 +401,14 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 			return -EIO;
 		}
 
+		if (!!(ie->flags & INDEX_ENTRY_NODE) !=
+		    ((ih->flags & NODE_MASK) == INDEX_NODE)) {
+			ntfs_error(vol->sb,
+				   "Index entry node flag does not match the index header in inode %llu.",
+				   (unsigned long long)inum);
+			return -EIO;
+		}
+
 		if ((ie->flags & INDEX_ENTRY_NODE) &&
 		    ntfs_index_entry_vcn_inconsistent(vol, ie,
 						      vcn_size_bits, inum))
-- 
2.50.1 (Apple Git-155)

