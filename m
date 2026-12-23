Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048751;
	b=VevqNAxy7DOhbnUbOMbZM8RvretV1E5Hui03wuTcXLRD4oQXyWFsTSEcSwSyskkn1336
	 0Wni5Zq/krGxwMh80RpXO12uzadqk2mWDGGQA4SDdMt4C3rEqulWz/keLLQKusxuvulaO
	 rr0kJzOTUPW0gLPIZrP2uwamgditN1CbDybGAIkmBQ8Gpdt1guhieHELhpW9sZz83OX0e
	 TKZ/XpeiSwBpzPiFxpjiqKavYKuaGooFVKeqCvKRu27A8CsjTyRSkbYIFQMVVWkbgt+FB
	 rZHmPq/b1MWTyueaIPaC+tygto0l2cmOpEHOsFwt0Lj1zan7Tv//Q95vu7vOnoW4azg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
	b=kMJTsrVuwby3cUbmY8cJ+7R07/N4TaZMzOIksqDYSWk9zA2L6bcE+QGbJvLgDWQB4gqq
	 2Y+WvPLK9sbmeIQL6OBCIcdzA18vHYJiCD9LBenP7pin8NOuOGb84aG09qAqcng2apd1t
	 Wm5JGCwBoIswVgAsb4N341bbwWhWCD9j2vxDgDvOdFupPYgHRcKcxTsG5yZ4NpnIe2320
	 /rG+Ul6++cA+l7d7no3eX6ievOZRAMXAnhx/a1tIoDNTOW6S34qFAHjjpBvNLwH9vpo3g
	 eIh4M9KepB5L4J+lbYeDWuOAuOGWf0hYoYWvZEowglRrhA6v3G18+PPzo7xTHwJd2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hD9FPLM7;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4901606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4901606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hD9FPLM7
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2851696c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048750; x=1798653550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
        b=hD9FPLM73hgjMLE6wXqmbV9KHfXvX6FUm/f8++OZtHGNS0LiVv2dug9WILU2/OSvjo
         v1HCMEgsRbFiIhgd6pSYZP4n7DHNZIUYPtgnFFaujyZjFMA71Fii+rE7DWNRfvayKKgp
         zw8dGYA6fe0M9dafa3C9dtA1RcxJ+eUTaZrDXB4zLBze3Z8iKZXNheuJ/c1y4ospz6Pn
         xiB4gGWZxCBQ2/50U8BVfHlgjTP/ASrKSIt23mPXKk2CDC4Mr82aqmBRbzhW99WuYhIQ
         LEtUbQ9XgnhWScmqMAfQtUfND/BZEilpFFgg3npoTneqRosS0dCXZfMGmI5eE32VePyr
         JJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048750; x=1798653550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
        b=Xe8y+zXsitvBWUOWifhiI0BRgev2uVSMYv5vSpGoZPSSkrZ/b8UykhN+u9lucFNS3+
         7UrYsWnlpOjD9aZsv113hZfrbZMeiwYEKbE0GiQaRen++h/zOw+sJdjdpToHFQ9eCLL/
         xvL7A1kfCd/qePPIvX9MgHT/O/jvmrIivh/l4YFcD6DOunQZFN+tG2g2Dr0xRj8/tKmc
         wujG6RrFvoy+Fngcqx4L+T+SkyQ2c2BNoEQUD50AxqSefwlUmyCEpCUWj8FdHljwezs3
         sQ8q+wH4xb2Np+S8+PDXRCdG5ntFqHuJ5wg9cZU6nZA1295I9W46HhPSoPCqaUDU0+Lh
         FjCA==
X-Gm-Message-State: AB4q+uHhoSeKyYx70JeQQrBWaHhXsagBsZxCB4wY70hyNAimBtl9ORV1
	l/x6XfwvNcXCEantE6N3uKIVIQ6FxDKiAm8QeNNk5G1okTKETIM/F10gHy1FKziP7uzeO8l3
X-Gm-Gg: AZFdTZe3trJNZms71oGa/v34TDSJOYWsQfIt/vEyJwM/h/BO4jBfbbnFj2KPIahb0xk
	0uzm8iWYs2iM5rxuYjwWAk8bkRKHKVfQbxWCmwu9j5I6Kgt6UihD0flG5uPpqJ3iVUEjEW6VISu
	DK6v7pinHs51AT51DlDtLpTDSm2sy1QMehS+H2FiXVhqUDiG5pfdp/ly7dfBObEK4WrtD1rOONG
	7Ub4ELN6yeapO8kpSPRv40aTE/ejubWeQUp/GPUBy1mW+2DnxwPmLvqY08H8+9NkFR9pbNJffmj
	6yXoLoxchjCrjcoPtzsK6TxdsdNHb6NKa/GIotYaX32413MaX156Zb/Kihr2XIY8N3DPRzmgPsO
	NVyHeTPNcG7VZ4aMqiHxxEcxtkqk7Wt6meyZEF6lnBZtg30cvqgbro+lNNwe5WmTvb/MtPgVpJ8
	E+sFcOzvo4XjgsSDcmDFR0UgW07XNN1Tg1uUzaFX86zPlWUIo6FCTf4ZE8T2MWatsq1w9ALaoJr
	R0LQa08/qvn4f7o5ESl0KoI8qtBVmbtPRNAkIGOSWo4FR+NATvOsft7k8fklQqjQISWQF4wVgHu
	seZhj2eivllyqqlt7JZ2CRv2r8mmBAd+lgUad2nQJaY90CG3oKqNg2csUue1vxq93dtHGEkBL2g
	Fvw1oC2YFP4UFc2w=
X-Received: by 2002:a05:7022:b162:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c9ba353ef4mr5092623c88.29.1798048749720;
        Wed, 23 Dec 2026 09:59:09 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41783933c88.12.2026.12.23.09.59.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:09 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: validate index END entries and node VCNs
Date: Thu, 24 Dec 2026 01:59:05 +0800
Message-ID: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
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

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")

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

