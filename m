Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807638;
	b=qrS+XOJMqVagSOCMfW7gXUYbzEMvn01+6lKXQfngjGM3G3N0U8LpBXKMJ/p3Xc+Ve0du
	 5JbmSXC3HtYNqjD76GA7wh0+bJJK+j9FG4cFyEepcPCdNgWADY1Sh9gn2gJBJA2GJycsY
	 9qZgPZuJgeELN+eoxREycvp4kQERff89l9HUMXVC446tBUMXLjw0LJ8mGR7Y0NKOiYb3z
	 zp7fcy+C6eoEKu39RQSJo5NMaB+F/MbCJkgjVR4WGCgSkq+7wEcy+oFRTf4DfFAxuj9o6
	 AevtJnaOfz669av0ti2tAYuHqOn+J8JJfSY41AvGdF+r3H3RVwlvOilz9CLvhD2gK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=w/kt888kNcofbUm1NJqEEPCUioz+VLGoG99pdn64sQ4=;
	b=m9+XjORTvr01TbB/q0BJBNMY+GVGkQd5KbIy4ERbaZV1zAwocOHO4nPEWaCfVHbMrDa6
	 0JXKRhM3PKb6vyXHUARos+W7pjrPmtWi92t93K32FEepUKnzW7cDXq0EDFY0OQ96fk9OG
	 OkG58VaaTCJGO3zpRwBCv2P8++Am9gyqF0DFQLRl9hPn4/cKE3uqSDEKamUdq8NIZ15k5
	 0Pf8B/TNmzlYqCtRh0r752SBqQzLr0NiLKQIjKGR4egEskq/i5kybXVzez7mkXkLhHd2z
	 zYJXqrRCnnxZeHmPgpSmaQQDKvsNoHTrJnfxuvq8T+7AnNGV6V6zAZqXHYfInLF31Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=njplzVJl;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93E1606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 12:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=njplzVJl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w/
	kt888kNcofbUm1NJqEEPCUioz+VLGoG99pdn64sQ4=; b=njplzVJlOPqCUca14J
	2wMqfw7qbe1MxYuJjU92SWYl+Typ4TuT/F/oWxEueqyRbGI73Ct6RRpx7tsbxVl/
	mIuUh2kZtdlVbopMh9V+eQowPYwcZ6gXfrR0QLWNbORx3y9rMaNuziA6tvJ3dktF
	6qBU6y0V9wdQnmPZRxmLCM4Z8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3V9E9oDdrRagRGA--.23172S2;
	Fri, 01 Jan 2027 20:46:54 +0800 (CST)
From: zero <abacktree@126.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	zero <abacktree@126.com>
Subject: [PATCH] hfsplus: fix typo "explicily" in comment
Date: Fri,  1 Jan 2027 20:46:53 +0800
Message-ID: <20270101124653.6433-1-abacktree@126.com>
X-Mailer: git-send-email 2.47.3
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
X-CM-TRANSID:_____wD3V9E9oDdrRagRGA--.23172S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GrWkGw1xGry5tF4UJrW5ZFb_yoW3twb_ua
	nrAFyxA3yFvFs2qa1DJw1ftrn2yF48W3WUX395GFn5u34UurZ8ur1DXryrJr98Wr45Gr95
	KrZ2qr4Yk342gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjm9aJUUUUU==
X-CM-SenderInfo: 5deduypwuhvqqrswhudrp/xtbBnh7f02s3oD6zxQAA34

s/explicily/explicitly/ in the comment of __hfsplus_ext_write_extent().

Signed-off-by: zero <abacktree@126.com>
---
 fs/hfsplus/extents.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 73c4107f8..a57e7ca57 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -124,7 +124,7 @@ static int __hfsplus_ext_write_extent(struct inode *inode,
 	 * We can't just use hfsplus_mark_inode_dirty here, because we
 	 * also get called from hfsplus_write_inode, which should not
 	 * redirty the inode.  Instead the callers have to be careful
-	 * to explicily mark the inode dirty, too.
+	 * to explicitly mark the inode dirty, too.
 	 */
 	set_bit(HFSPLUS_I_EXT_DIRTY,
 		&HFSPLUS_I(HFSPLUS_EXT_TREE_I(inode->i_sb))->flags);
-- 
2.47.3

