Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331684;
	b=3WBVBzHw4Xydbqoj3vzVhGlcxcCdBYwHEN9mV7QYuumumw3l9mpW6udDgJ+tGjE0jZAT
	 GFcy1m6VorTAKajYlvuSb/K0kYQUdv0GUkVvu0yQtmHQo81YJkzsT6hQfftiP+qIBrIuW
	 QD9a+ZcFmI8weX/ODyRO+NLZt6/2Q9UG836EDZwVKQ9vXXPg9uHyUwNvnU4ahRMpt5I9I
	 hYOuoJOhgxDxFgF2eVO8+82YtPgbjdYubueD0i+zsjToTZQfnrZ6IBru1HX7lX4KGkDQ8
	 A04GuKUnxBkKD/49qcsNBEmFWA+VOUnN7Ud0rHdtNrZ3udNlwZuo04RdJW++QBahNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331684;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7cEyJeVG6iAS4rPvdOq/yBGj45m8lFkU1+JLdmhxwB8=;
	b=5fPcRIeuu8bb4UnCJOAifG9MDkbP0NewgfDyfWi/0QLmOrkBbRL0NSlp/IrFG66CXacO
	 tO5J30pef11FkQFUDAy8AQIJ0roeRmDsDMto/A0/OG3TZqZejYZo2yxtt8tUp0D3OcBtI
	 C9qbBLFbtuf5ci8SoQK9feLsaTal9c42sVyaCmu+0qnzodLdRMH5TdAVIRWwyb1qrG2g+
	 TKFn6hv3G5O0Kn8/v2z1NxIIQ0WmpqLLig8o0wd+pO7mM4FBV3TW3HdsGpEnyy7POh+5Q
	 wRovKZWAGVcoeia3H2aKgoESy+uqVZlUCAbrcIeUL+R9K2KVTiXUWvbtCj2NtvYLODg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=fHHUI9dN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=VkkV22er;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FB8606A332
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FB8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=fHHUI9dN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=VkkV22er
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331676;
	bh=USURy/eHPlijOgDs//eaLgsBUTqsDVqZCMQpJ0Qt0Go=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=fHHUI9dNEaQ4axe9i42KunCm70QCYBJUlK3W42tI0rjeBF8eyYbMx8cdxZqseOcmA
	 81FQM9pATPE7Z/Ef3TwFNmsZeQi+KAKQI9U5M6969Z1wo6NMDwamm3GIi6WUCtjs68
	 /0YHT/4FDCIu/L34biPhFN9jsPJwgQeDUcD0v91NKMOzSYZzAJvpA3sZm8b5jPQVfJ
	 v1H08sXQVRJdYU+z7CPXNjNHs+RX50J2dOJG14RdY4UbtokLYMDkJlnRJVTlV23p46
	 VOuRlxkJipk3e18Hk9G6r3zIrwbBQyozCZFsIVfbn35s1T/eHdD2zcTme75RkVmCrz
	 2HfYEAlfI0djg==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id W3+go2+fSU+C4rVrH8XfIg
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:47:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331675; bh=USURy/eHPlijOgDs//eaLgsBUTqsDVqZCMQpJ0Qt0Go=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=VkkV22erzV3ZLCheHt54w7A8ibURQbPyTdX32RrNB8G7YiHtkMRhrvhI77K3Q6rdW
	 H0V3CDR92WsMqo2qks4zALQL6Dc9L7QHKHXNEtnCGoLfJ5AUYNPKZUF7jrI9JHTqBr
	 JSAaiEAYc4plUmO35xI/SmmzYgWoIExwqSHt/qMuEwP2u9p5qEg8HjbB5BNYhI7h5w
	 Rz7x8SXh+HmV5Oglc+qfjfTNWlNRuzPmOD4duLvSDjqtN7gp1JEnVFLrJifNCNabsF
	 12HpS6taGAHMmTNd+S6Lg89Pdxd6+LGVrKH221QHl9onmhMaZhtLJAjnq1lRB4q6cX
	 5yS8caJqkmt5Q==
X-Session-ID: 58L92dW5Syersc3h1guuvQ
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: AdYlKoblFqJZ+Hm9FqUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 58L92dW5Syersc3h1guuvQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:47:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@tuxera.com>,
	Alexey Khoroshilov <khoroshilov@ispras.ru>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] hfsplus: return the error of inserting a new extent record
Date: Tue, 15 Dec 2026 19:47:52 +0900
Message-ID: <fa52f081cc04de01f1e0d8062e35ec9da7d4c93d.1797297023.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797297023.git.kyuwon.cho@skku.edu>
References: <cover.1797297023.git.kyuwon.cho@skku.edu>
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

__hfsplus_ext_write_extent() ignores the result of hfs_brec_insert()
and clears HFSPLUS_EXT_NEW and HFSPLUS_EXT_DIRTY even when the insert
failed. The extent record is then taken as written although it is not
in the extents tree: the error does not reach the caller, and since the
next lookup of the record fails, later writes to the file fail with
-ENOENT instead of the error of the insert.

Return the error and keep the record marked as new and dirty, as
__hfs_ext_write_extent() does in HFS.

Fixes: d7a475d0c4a2 ("hfsplus: add error propagation to __hfsplus_ext_write_extent()")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/extents.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index f910699338e5..73c4107f8204 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -105,8 +105,10 @@ static int __hfsplus_ext_write_extent(struct inode *inode,
 		res = hfs_bmap_reserve(fd->tree, fd->tree->depth + 1);
 		if (res)
 			return res;
-		hfs_brec_insert(fd, hip->cached_extents,
-				sizeof(hfsplus_extent_rec));
+		res = hfs_brec_insert(fd, hip->cached_extents,
+				      sizeof(hfsplus_extent_rec));
+		if (res)
+			return res;
 		hip->extent_state &= ~(HFSPLUS_EXT_DIRTY | HFSPLUS_EXT_NEW);
 	} else {
 		if (res)
-- 
2.43.0

