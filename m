Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316795;
	b=dhUhsw2f9lMiUeBohBnkR57RuBo9OOYuk4deS4M/uwTa6CQE8rzTUJzOwUPS7Fg4qFvS
	 KiyOFG5RKa/exhn1mr6wN5MkLvaB3cmDRgiHyuTuJaUo88SiRdwc2Xm9nvVJQ9dP+wCKJ
	 kH/DpkmWt3IUR0S/oFuap4uhZqgQoETLAkVa5iORfOvRo5mrpIzpm4DwosjG7dmreRqtE
	 cG7q9oOWcyaPgCw/LWWg7GDU4+ZKmRhhH83Jf9Luh7O/rq93P+c7nze68JDlZmB6C52OF
	 0NpHdgCch1R4Xy7mslQ8g3DgDobcClDe9IkpxH/uBjZzx75wuqEbRGZlJ0sCwKcLvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316795;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZBoio9Y6UpVa9ImW2BnhpZfyu0Atwa+Ja641OVJB+HQ=;
	b=xSmOncC40YVxmhgHcL6Vxs200BHv+E+MCP1F637DGYz5iEj8IgVDja+QNRoUsJ/Aatly
	 XV3BC4U+ZTDMFp5ZugILo85qnoLpOOLNOsp1KtcJ2gaa6AV+RjtSAhh/5FfaKCa7z969S
	 LCy7bFi7GMkT8wywFCBkbUYt0SSOKOFXXRJXXKTQVVkBp2v6nnlaQ6lSev3HVzPEmZvP7
	 j8hs0jIIa0I5CHlmVl1DngU1+GXvhNIio9pb9yAiuAfDP0qsZpHbECrOT19ra5VmDksG3
	 vrI4tWDJCBqdaTOUWlgI+COcf+wc0qmK8mykvtcQln6EIY7YJtRmU16tic51iWuudxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=vM63XTz6;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IlzzIo8N;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1845606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1845606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=vM63XTz6;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IlzzIo8N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316793;
	bh=SvYUbdEfotc+G3gxKY2EmcsZrrGcIuMz/nDV7daXib4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vM63XTz6elu4G51+FQgtWXBaYJ7w5ppGF3kQQSvDFJjTTtEcZApD0748EFbwdtcKq
	 CvAza8iAqhgxQcHvqSOav/H8WxXOdcipbzkEs8Fxw8g2anVuUVhO0V7Iu6CK8kv33U
	 hd+LO9G0PGG2eMVEQKtoIydR3SfwZrnbmL3PmPfbLB9qT8CsjIga+RbX7Y1ogYjKuy
	 +NexcUqXma8Dy2jTGXQ+Y+4g2lC9MjoUcm+rOEgjgUWxntBUB/IUiSneTGfkHXiGaZ
	 hEJvEEAOkYhMhn75MbY0Jv/9Ts0yl0MF8CNK1k3i0MGmiTseuJEqOQEqBkCDxI4gnI
	 vUR3D6dvlZzkQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id QGEUCiL2QvW-6xXH8wH42A
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:53:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316793; bh=SvYUbdEfotc+G3gxKY2EmcsZrrGcIuMz/nDV7daXib4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=IlzzIo8Ngx84B+6FPdaMEcHjVsTIsRjcZMTB9cjXJsCfM7W8UzxO09y/5rQTb9Wbk
	 mH1UHXFAF8czVQqUNwnNdplncmCltb2sPKNWLexC0SMwWxXEv6SgcUhZx8M08JGQk/
	 6aEqQXJx/eQkKEjdWvqcrpTWX1pjwKWKAuxjXv6mVqFC6IIxa0NbvHk6phdLIbTS4K
	 FG5dTJEVomqudk+tLNOgpzoHhOVRSB8aISzRdQLYSz+8b/X93dkV0JFEd+HzrZYjK9
	 Xb95UoFTKqYP2pU5xQWTVxrmvtS/58YguUE5fXWey3LjXtGcw0UA4m9dMzoM9rcNA8
	 A0tFnHnpYQHuA==
X-Session-ID: sFT+qWVSRliD1dvLx9EW3w
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iqn/KoMlFqJZ+HmZaxKd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id sFT+qWVSRliD1dvLx9EW3w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:53:12 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hfs: validate catalog key name length
Date: Fri,  4 Dec 2026 01:53:12 +0900
Message-ID: <179619831256.1663618.8521911735854986516@skku.edu>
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

A catalog key carries both an outer key length and an embedded Pascal
string length. hfs_brec_keylen() validates the former, but
hfs_cat_keycmp() trusts the latter when comparing names. A corrupted
catalog can therefore make hfs_strcmp() read beyond the key buffer.

Require the two lengths to describe the same key before copying it out
of the B-tree node.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates and mounts a crafted HFS image, then resumes a
directory read at a catalog record whose embedded name length exceeds
the key. Mounting the image requires root in the initial namespace.

The decoded trace is:

  BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
  Read of size 1 at addr ff11000011bd1ace by task test/115
  Call Trace:
   hfs_strcmp (fs/hfs/string.c:87)
   __hfs_brec_find (fs/hfs/bfind.c:78)
   hfs_brec_find (fs/hfs/bfind.c:147)
   hfs_readdir (fs/hfs/dir.c:103)
   iterate_dir (fs/readdir.c:114)
   __x64_sys_getdents64 (fs/readdir.c:404 fs/readdir.c:389)

The patch was tested on v7.4-rc5 and rebased onto the HFS tree commit
a2c27efbbd43 ("hfsplus: fix UAF in hfsplus_cat_write_inode()").

 fs/hfs/brec.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 1ca1ee9f73ef..aa6ac734e926 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -59,6 +59,23 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 			}
 		}
 	}
+	if (node->tree->cnid == HFS_CAT_CNID) {
+		u8 key_len, name_len;
+
+		recoff = hfs_bnode_read_u16(node, node->tree->node_size -
+					    (rec + 1) * 2);
+		if (!recoff)
+			return 0;
+
+		key_len = hfs_bnode_read_u8(node, recoff);
+		name_len = hfs_bnode_read_u8(node, recoff +
+				offsetof(struct hfs_cat_key, CName.len));
+		if (key_len != offsetof(struct hfs_cat_key, CName.name) -
+				sizeof(u8) + name_len) {
+			pr_err("invalid catalog name length\n");
+			return 0;
+		}
+	}
 	return retval;
 }
 
-- 
2.43.0

