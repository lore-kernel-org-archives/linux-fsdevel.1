Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437238;
	b=eVJ8R2pYyT469Yx3Gt6SEZdSI2ujaxO7zYcEMCJaDNzvdZyPd9cKd2rRTMAUW2KoXjWb
	 h0gS50Z1IYujeacUAH8f8eJNpl5d/LQIUs/nEv9us3UWSsTpZDh2un6s0Uox7rICYzdlb
	 RBHFevB1QVPbhmEMbg7dipahTGoQj2qg4j6jQPi/sA2wx5WkOh+bM6DCBsqGG1wBLc1rP
	 GdhWpGAtzH3eLYLS2U9vsg8iGM0gMrXZQI8EfRik5Gp/ZNxKJbXV+6mzF4VeWX4E7JXi5
	 jnYxien9BSY3hY5XcUaRL2GlRLa1eXkT3Q7o7Oncn5ta85CMqWAKyp24PurbJTtD69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437238;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vcV06Cw5MM+ygPQaiflD4DV1gjcDKmWkLItcGLgHR7s=;
	b=pwLCStu5YOAoNFkfn/wFfiJrK1Vyt7SgScBNoGLjmpCI/VDKw5gsPiJ9UABqptsWiMit
	 ETyAJedH3ffehThRwgOMfSQ3HGOHbc4HxLZ9EONcI2LQgMPHBUKucN28bQLyc3rJgw1EC
	 qS2uGxmDo6kQsoKx8KqbmPCj5fCPw2xqt87Bg1ILAspQ4dpvj69SCOZqecNCrR+OrVf4t
	 i47o0zRy4yUd7885D7WYOo4sVml8I4C5GUN19N33H/VkV+TzdAmrJ7chw0Mf2YvMDs8nL
	 Fn2iD/8+gm+UumvPSwEUCXIo/3FqhwQGzMyx3Unoi3khAQ/MifXWklWDqZnfnOm5/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PkSzb6vL;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NgfFgAAI;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406AE60A3827
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 16:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406AE60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PkSzb6vL;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NgfFgAAI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797437230;
	bh=NLsC1xeZ++Nqr+7+qHBFS0e36HgpS5ZmE31RY8l1v40=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PkSzb6vLECQA4Sxki5mvZaE7tjPi+VjawdJ00BVGNyy3McbrxVNCKyv/GkKAAQgbn
	 R96phAkRGXXr9pEg7TiDOnrezXAypiX1aIygZfadVgLrhpgAd507rUMeVuVRbwLEZV
	 svtZIFFK+MidmhX0jlG2uZEsV2G3TbzLuO9nRbaIygoW7WToWKJS9KrPkgK1twbxdg
	 /63PSrSSLZPACktYIk1DemVmsPI76MwnCZMPLMRHi7Zty4m2cE4vq4ddA/0VxIe7/K
	 tXLXtJQwmeP0FOsSokxML2FtfGkJ3OjeO023APbTXSP5YE4hTwojJEtsNJDQxEWzqK
	 VThkudne0zAGw==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 0shV-KghTYCXs9AZIBqECA
  for <linux-fsdevel@vger.kernel.org>;
  Wed, 16 Dec 2026 16:07:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797437230; bh=NLsC1xeZ++Nqr+7+qHBFS0e36HgpS5ZmE31RY8l1v40=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NgfFgAAINLCeWFegrlHNl6BLjeHTR8thwF0M1638Zq56udLf+CYopGQlR2mL8fyxk
	 zdEjiz5eAUoiRt9qfSDnu96YFEMFzbpkT7GX8TeQJ5cNPd41d5hq9saueUQZcdRQ+o
	 D4fZNLdezB+gfItqgpaiLlh9RRrQtGnurI3YYOR00yIVa76H/YkV18NFxDglZmpi0z
	 WrmUyqg06ckSgkcT9WYMzB0bBcGQk+3WLdeNsTIG14eiRXZGnCOMqMZPzGcbSkZhoE
	 ssXkq9T+XNPNawdiLwOuhw9OYMHM37sVjcYi6u/wOEEaRM0JY2jIn2Jp7X4mzyIRUr
	 nw0EiD/jS8f7w==
X-Session-ID: FFkDJhBmTLObo005dXuXdA
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YZYmFAblFqJZ+HmmKq2d+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id FFkDJhBmTLObo005dXuXdA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 16:07:10 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND] jfs: validate extended attribute entries before use
Date: Thu, 17 Dec 2026 01:07:09 +0900
Message-ID: <179743653919.1705249.6871730528570450292@skku.edu>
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

ea_get() verifies that the size in the extended attribute list header
matches the size recorded in the inode, but it does not validate the
individual entries.  A malformed value length can therefore make
NEXT_EA() step beyond the end of the list.  During replacement,
__jfs_setxattr() then derives a negative list size and writes outside the
attribute buffer:

  BUG: KASAN: slab-out-of-bounds in __jfs_setxattr (fs/jfs/xattr.c:764)
  Write of size 1 by task test/115
  Call Trace:
   __jfs_setxattr (fs/jfs/xattr.c:764)
   __jfs_xattr_set (fs/jfs/xattr.c:941)
   __vfs_setxattr (fs/xattr.c:223)
   vfs_setxattr (fs/xattr.c:344)
   file_setxattr (fs/xattr.c:672)

Walk the list after reading it and reject entries whose header or
calculated size extends past the recorded end.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
RESEND: no code changes; the Assisted-by trailer is dropped. The first
posting on 1 Dec 2026 went only to jfs-discussion, which lore.kernel.org
does not archive, so this adds linux-fsdevel and LKML. It still applies
to mainline 0f2b538a0e69.

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer creates a user
extended attribute on a fresh 64 MiB JFS image, unmounts the image,
changes the packed entry's value length to 0xffff, remounts it, and
replaces that attribute.  The replacement writes outside the attribute
buffer.  With the patch JFS rejects the malformed entry and no KASAN
report occurs.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN);
the patch is against mainline 19cc08c1a6a6.

 fs/jfs/xattr.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/fs/jfs/xattr.c b/fs/jfs/xattr.c
index dcc4a69d44fe..86cbf2f01db1 100644
--- a/fs/jfs/xattr.c
+++ b/fs/jfs/xattr.c
@@ -406,6 +406,23 @@ static int ea_read(struct inode *ip, struct jfs_ea_list *ealist)
 	return 0;
 }
 
+static bool ea_list_valid(struct jfs_ea_list *ealist, int size)
+{
+	struct jfs_ea *ea;
+	char *end = (char *)ealist + size;
+
+	if (size < sizeof(*ealist))
+		return false;
+
+	for (ea = FIRST_EA(ealist); (char *)ea < end; ea = NEXT_EA(ea)) {
+		if (end - (char *)ea < sizeof(*ea) ||
+		    EA_SIZE(ea) > end - (char *)ea)
+			return false;
+	}
+
+	return (char *)ea == end;
+}
+
 /*
  * NAME: ea_get
  *
@@ -573,6 +590,12 @@ static int ea_get(struct inode *inode, struct ea_buffer *ea_buf, int min_size)
 		rc = -EIO;
 		goto clean_up;
 	}
+	if (!ea_list_valid(ea_buf->xattr, ea_size)) {
+		jfs_error(sb, "invalid extended attribute entry\n");
+		ea_release(inode, ea_buf);
+		rc = -EIO;
+		goto clean_up;
+	}
 
 	return ea_size;
 
-- 
2.43.0

