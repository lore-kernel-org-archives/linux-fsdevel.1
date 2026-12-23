Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045303;
	b=rDOgmo46B/8cgylar7GRkJg/9mVXHWuGhU41/wgslJVW8O5WlQHoXT2JtshbMi/es+/C
	 Nf6uidN9vu929AinzuVJYw8h/KqZ0m2XxX4pUord+VYHYkmmmsWwExKp8xiNFhtyiRr0C
	 IY9oFM1dzEtu4teZbqwNGMEp/SDXKQZy5sSe0N2PIomo0ufbY+4H7vdA2XdNl4NvJ+5nC
	 VIQaDYJUCv1gHTcAFmDEqoz5ipg4J5KmfD/GI5tVejVqFog1xNsbePa2OC+7DX867Nvd0
	 kjKQB3Vn02Unw+OyzSF7G0r2bbKngtEA4sSqt5G0F4T9yo1AGXJE6teM9OH6nF1FQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
	b=a6kLFdwpcLWWtygDpg96NkvfWWuqGuy0Q4p5G65Z7KZjfRqusaKlqDQ8Ed/J4SdnWSz+
	 6jrKFDvDPkLupIfdAXARmQON5MWHsKAbFt3LiSBYxfj1KDwpi6OSoPZILvIXf/pGxRbEW
	 IlTTw5/wCamK1+h/svPCl9pi+j6mFzh6fW2RkkFrxoBQUjlPOSYDURhYmwhL4DNoxaJhI
	 4L+hNfe9doyM06vwSBbInyDZO2zlaW8fPHvCqfoTfhMz5lyHDsOEhslOw4ByjZAWJCCwB
	 yLlHKeTkw/p+o21ah1M05vraaNICiwBWQiOTihJ7VLx7CXUc5ZiNTv157/kf1M3t27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhaC5zJ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FBD606A334
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhaC5zJ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2875778c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045302; x=1798650102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=0ZhaC5zJGa/JZiiKsZAvbeKHdACkE+6MogC8SqgMXE03iK5u3KtQwaI3GDGaDrhF/7
         HmzP5qzv2dk0BP/vouxLhTJtgGknovNBGMRIuxan5/TNtFLpawntv8SFuuswJsltXxG7
         juQjMv0h2y3zIEyBOU+L73QpocPVZml2AzCKlIqUzp/rBAvRI+NuLY3E/qviKaJCvWRP
         k9/vSCmxw491aoLaz1Myfa0DQp39GlUjVIPXXWhWjlWU/ip3LEQ6j/k1cMhzD7rzz2xj
         ZvzkEdSTdMJKIh+oQrxtykg0ZavKm6wew2zQM2S6tExKOu+3zmQxZ/5WL8d/wAZARAvA
         nH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045302; x=1798650102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=u47B/O7xJYXB2nWbNMM+5xJXPNei3rr/2PrnCzv6wfhi20Qwc2R4AJxs/QXDtzuKLF
         JH8RxvDbsKa1Ha2bPHvb82KsKIILMJ2jzTAAPFNvJ5F2odEKK9xz7DR9fXlSNfSHric3
         kVkXXH0l0OBEMh3FzMY6pVmMZro8DAcYpIUwnnGrFQLigynMFW0DlBsnOAbSYlgsgady
         mKG63k3xYTPDo1F0Vz/hQ9zcB9mZ0o9krKsENgok2nt0wDLfjFf3GjWFG2qUO+NPZgLV
         Gky2GQovLBIBWX632CK8UMRSp07mbFWRznDXFdmhMGi5fzMxvhx+sWg1q3Sz6kYS6JsJ
         M65A==
X-Gm-Message-State: AB4q+uFYVpzNUYWRi4Un6oJTDn8DHLz3bdR3N54nOqr4XAC2McjQ1o2R
	M7+LUNpEBs3aVXZnh6tq+11rqC3wryFrjIvqa6j7+ewinJVRgCcHyZ/2
X-Gm-Gg: AZFdTZdfb9GVz7+YeeYqNq4+bv0JSmwFJewV8+tGsHkgcjF26PscjF9zPlLy9SQdCGq
	xhxR3ztKW1RuArOSz7IhxvaWeffQQD9RuoD1yAPTV9aLaWNfyIkVpDCf8jGH3R4psMLvmhLTdDq
	SPFg+0WxNOIa6ddWtrWjuuFjp8NNZ4SdUw63W5ciwXkk7jf1GIPKenPP8vYvC1TbLYlH/eQUqDf
	KkMAW2Hx1fdjpM+2akTddaOPDP2ERuaMv5uQsAGPvtAxjLx2q2nn7KPSipiidreY+ib1DdFgWao
	JpTnKRShhy1q6/J5pNDJuWO0+yyK5u49mjTo6V1/j8R5BixmjGB/T4oRh86xq5kgsovSPL+VO8y
	VPxxgy3bgtx7ICUFyQbDCEENXHaJmtPgzF3KHgRf0l+RQAYC2j/2bhh2eU3ZSqDV0SVht89QjBN
	F4XOqCk+fxx+Ew0R8dpBK93TIXVBnnMETexty2PZaCwelD21n1W8XY494by2NAzSkR3f4FDsgs5
	tpCH0DzzBDHdN8qpiEqlqVq2qJmvzx52rM5/U4ABIN8c5qgacIxQg5juMHAjcFGRoTkG8RYMI+U
	nI7wDY5y/SgUGaudNj/r2tfxC/kUpI1W4nTPLN0saNJe/6urQuAlf23G9HqwVpcbK5ELmG23l3N
	J93HMt9Ay/9eRXOo=
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1c9b26d2bf3mr5508356c88.1.1798045301770;
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33087166c88.2.2026.12.23.09.01.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate index END entries and node VCNs
Date: Thu, 24 Dec 2026 01:01:38 +0800
Message-ID: <20261223170138.74510-1-zhuruofan.zrf@alibaba-inc.com>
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

Malformed index entries can have the INDEX_ENTRY_END flag without
INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
out as soon as it sees an END entry, and the removal and reparent paths
then read or write a VCN through such entries, which can read or
overwrite adjacent index record bytes.

Require END entries in internal index blocks to carry a child pointer,
and validate the node flag and VCN before using an entry as a node in
ntfs_ih_reparent_end() and ntfs_index_rm_node().

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/index.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..98916dd 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -303,6 +303,21 @@ static int ntfs_index_entry_vcn_inconsistent(const struct ntfs_volume *vol,
 	return 0;
 }
 
+static int ntfs_ie_vcn_check(struct ntfs_index_context *icx,
+			     struct index_entry *ie)
+{
+	if (!(ie->flags & INDEX_ENTRY_NODE)) {
+		ntfs_error(icx->idx_ni->vol->sb,
+			   "Index entry has no node flag in inode %llu.",
+			   (unsigned long long)icx->idx_ni->mft_no);
+		return -EIO;
+	}
+
+	return ntfs_index_entry_vcn_inconsistent(icx->idx_ni->vol, ie,
+						icx->vcn_size_bits,
+						icx->idx_ni->mft_no);
+}
+
 static struct index_entry *ntfs_ie_get_first(struct index_header *ih)
 {
 	return (struct index_entry *)((u8 *)ih + le32_to_cpu(ih->entries_offset));
@@ -404,8 +419,16 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 						      vcn_size_bits, inum))
 			return -EIO;
 
-		if (ntfs_ie_end(ie))
+		if (ntfs_ie_end(ie)) {
+			if ((ih->flags & NODE_MASK) == INDEX_NODE &&
+			    !(ie->flags & INDEX_ENTRY_NODE)) {
+				ntfs_error(vol->sb,
+					   "Index end entry without node flag in inode %llu.",
+					   (unsigned long long)inum);
+				return -EIO;
+			}
 			break;
+		}
 
 		if (!ie->key_length)
 			return -EIO;
@@ -1965,6 +1988,8 @@ static int ntfs_ih_reparent_end(struct ntfs_index_context *icx, struct index_hea
 	ie_prev = ntfs_ie_prev(ih, ie);
 	if (!ie_prev)
 		return -EIO;
+	if (ntfs_ie_vcn_check(icx, ie) || ntfs_ie_vcn_check(icx, ie_prev))
+		return -EIO;
 	ntfs_ie_set_vcn(ie, ntfs_ie_get_vcn(ie_prev));
 
 	return ntfs_ih_takeout(icx, ih, ie_prev, ib);
@@ -2035,6 +2060,11 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 
 	ntfs_debug("Entering\n");
 
+	if (ntfs_ie_vcn_check(icx, entry)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (!icx->ia_ni) {
 		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
 		if (!icx->ia_ni)
@@ -2049,6 +2079,10 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 	entry_pos = icx->parent_pos[icx->pindex]++;
 	pindex = icx->pindex;
 descend:
+	if (ntfs_ie_vcn_check(icx, ie_succ)) {
+		ret = -EIO;
+		goto out;
+	}
 	vcn = ntfs_ie_get_vcn(ie_succ);
 	ret = ntfs_ib_read(icx, vcn, ib);
 	if (ret)
-- 
2.50.1 (Apple Git-155)

