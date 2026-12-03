Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316538;
	b=b/aX7iLvLYZJ/wvBpiKTwJS+7vg13PFsEo9j6RZ7eVzx1YjBaco7CsgVBQ6dR+e5LFaA
	 l34L1RdgGVVNkZSGgGvN7QUNz0v47RvPIHW+zAS9kXSqhiW6Xc6ABZrwYmj/22cbEMFJu
	 FUnp6Aq+9yqNA0J+Cer4xR9eoQBvn09DrVRhPhxAbhgdCsXzAA3NOfu6JReNzNx1gNoeb
	 RpE6Khgcs5BmR2PoQ50v2O+vv2er0pYbAF4yxF4nYvHwDkIEHGX7Nsd/AzG9krHYrwAjk
	 uMZEN2iHZjvBueVH3CdhAzn8Uel4Vy8qhZhq5bFS42/ixo5/2ThsxJD7+BCedO/uUWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316538;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgUwCP9GYujQVDrlY4UilkO5rgl0q1WN3e2Q19Py4bI=;
	b=OgfPbGIKI3tSykeCbnZKxPoOaK94HL/vym7tHvOoZvDR4L2NqlSuJLmipfzMvI5NRiX8
	 QaH0JsBU2Sf4BMLA62c9Or5m4qnl1rL7O+zXumOz3iGAjcTtengPTaCvkL7xZjb47QHzd
	 HmZ8ACze6x3kGXj1Q0mrPypZMbCI/hCWxecAyBT/5HeQBgM43dk9C+8N0G4bqCDTEkDDP
	 WlgxLKDlUHJW5CeeQiC+GoRJHdVcZxouWphVElBrR5joUN+6SrMfuCeU8gx5QmtCJkNXc
	 dUZX5t9n3A5/f+9dQfNf6bLDhKxccUG6mvmc79yQSc9LCOoJGAWLMsz+0Rhu9caWowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=a4wX15UF;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=JJW04djb;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5CA606A68E
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 16:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5CA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=a4wX15UF;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=JJW04djb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316536;
	bh=yTLzh+gZl4RMucS0Jgp7GBmREMDdUxJGxjO8hMlOYUg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=a4wX15UFj8xkQw1fufLX9Uz+bmudoRBhn4WlgKbsCowykPeUtosWG4N8wlSgo99O/
	 MBt9s0nfYSMzySYPqSwZl7XHXGQVvlX9OtEcj9BY139SEP43IxaYIc8YYnAGFnMITp
	 95YdPwneKTn4n/2GIwG6dGQ2d+NyPREtOLzE5rDKVcs7s40RF5jTPRAbXkys08Uo4z
	 K/igOWnif6JxhJS+cVnPRRNNQ9+kTyZzwtf4VALEsUXSBjTuqqGETzhLFEF23pRe0r
	 1u9WbAT17lrGhMqKiERMkZtm2Ki7QAnp+CTcC8X8XUTMupCw+N0NIwwJuQJA0mbKdw
	 5IT08xd3lDb3w==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id 2enNUWgtReC6wGp6605ALQ
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:48:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316536; bh=yTLzh+gZl4RMucS0Jgp7GBmREMDdUxJGxjO8hMlOYUg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JJW04djbob82+elxRhS4fEbdO///gij+XvfYDhy2jtDupmtdNKCqpu2Df9veCoUfH
	 O3aa/qA2sY0JBYI5v2RUsbPqEw9sf57odtKmmD8h7ix3PGhgIPbdy4qfnwmlALQkfP
	 V0c5pZdlit3IRMjPSK0ByS60uK8O5B4SYEANerXHYqfrvG0oP/TD7GJOrGRUzhVvKz
	 zd6CmE7P0xIGeOjzI5vtNpPKOC8SiXEyTItXsNMuOAFwX/NZHAb61gTzqpOzhwh0cH
	 wCUSWCXw8F/Zz9F9lV+HxhzI4kZGK/glMR20TTFy2uwIMBbs6+oH2bRxKmYMOpvJBK
	 wth60U09DBSJA==
X-Session-ID: pXHP0yJlTyCVTB-kk+fNzA
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZb/KoMlFqJZ+Hm9Kqud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id pXHP0yJlTyCVTB-kk+fNzA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:48:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hfsplus: validate attribute key name length
Date: Fri,  4 Dec 2026 01:48:55 +0900
Message-ID: <179619831256.1663618.16544869010167759924@skku.edu>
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

An attributes B-tree key carries both an outer key length and an embedded
Unicode string length. hfs_brec_keylen() bounds the former, but
hfsplus_attr_bin_cmp_key() trusts the latter. A corrupted attributes tree
can therefore make hfsplus_strcmp() read beyond the key buffer.

Require the embedded name length to fit the format limit and to describe
the same key size as the outer length before copying the key out of the
B-tree node.

Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by records in attributes tree")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates and mounts a crafted HFS+ image, then removes a
file whose attribute record has an embedded name length larger than its
key. Mounting the image requires root in the initial namespace.

The decoded trace is:

  BUG: KASAN: slab-out-of-bounds in hfsplus_strcmp (fs/hfsplus/unicode.c:107)
  Read of size 2 at addr ff11000012fa4a18 by task test/116
  Call Trace:
   hfsplus_strcmp (fs/hfsplus/unicode.c:107)
   hfs_find_rec_by_key (fs/hfsplus/bfind.c:90)
   __hfsplus_brec_find (fs/hfsplus/bfind.c:129)
   hfsplus_brec_remove (fs/hfsplus/brec.c:224)
   __hfsplus_delete_attr (fs/hfsplus/attributes.c:339)
   hfsplus_delete_all_attrs (fs/hfsplus/attributes.c:444)
   hfsplus_delete_cat (fs/hfsplus/catalog.c:415)
   hfsplus_unlink (fs/hfsplus/dir.c:400)

The patch was tested on v7.4-rc5 and rebased onto the HFS tree commit
a2c27efbbd43 ("hfsplus: fix UAF in hfsplus_cat_write_inode()").

 fs/hfsplus/brec.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index f416e562d439..b75dbadbab9b 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -66,6 +66,18 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 				retval);
 			retval = U16_MAX;
 		}
+		if (node->tree->cnid == HFSPLUS_ATTR_CNID) {
+			u16 name_len = hfs_bnode_read_u16(node, recoff +
+				offsetof(struct hfsplus_attr_key, key_name.length));
+
+			if (name_len > HFSPLUS_ATTR_MAX_STRLEN ||
+			    retval != offsetof(struct hfsplus_attr_key,
+					       key_name.unicode) +
+				      name_len * sizeof(hfsplus_unichr)) {
+				pr_err("invalid attribute name length\n");
+				return U16_MAX;
+			}
+		}
 	}
 	return retval;
 }
-- 
2.43.0

