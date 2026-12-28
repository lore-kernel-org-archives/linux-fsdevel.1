Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475485;
	b=xeo+uMEIcvl/wdmLLNQavl6oe49rFCjtY7ODrn3RzY4Q/JzblhG1T3cwj5P4HY4xBz1T
	 hN7XWYYJzaT3AzFlUG02iGS8VWgmQfSbG5JLj8lTgo/kF6u5vYV8vGMNr0xHyBidQy+/e
	 dwolEW0i1m9VxVww7aT+Xc3ewaWZ+c59xG8NQhVfcXMa7dyDTChoA7XUZr2mxvtMyE2AV
	 O4R2XxGJV0DqYz9ANvU7IrH18jdsckU7/SXZEsiZeNvxYRyEczi0tYmL7IUxPGhm0RFA4
	 KT/rCl3RzXAr04BQXZTcOaSUpqTCl2O/BMfsdZSTMuAP7oOgTwrv8UvXpHpwCsD/xvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475485;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YF4n9wB6uONYGJtqM2DQX+9ecTOSxgt6ynO41c20Bmw=;
	b=15gjhaRhXikc7JwiSQtpTlak/3dut6UXk+r33CQDMm1A1bOTvsQ8uf5p6pX5pDsxDlJH
	 9PTGqCjYhggUW7WxH/TTaWhl1nuU626tcYU8B272lDYDHFNYD35sKiLvbCklTaFF9T0Fw
	 vGwPi6sWHT88aClAIMDD/wX5Lh5WfFji0QAh9QF6tXhtdJZ+oOUsFT4z++/2XW02wrmZZ
	 Gqq3xUMgWNWf8YihouGN7YinbK6f/QV0e4TEmnvIoomoQSuvRCrSb9dllcwpE5loEYMqv
	 IwZcvJLKISbTUSIg6X596h1oCqpum18fppvxRttS82PnGszLOLFqjJY2Dav5oAfbt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=LQZJ8wDj;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71419606A69D;
	Mon, 28 Dec 2026 16:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71419606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=LQZJ8wDj
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 866DBC92FC; Tue, 29 Dec 2026 01:31:23 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475483;
	bh=C7YRkeb5Yy+ydB/rJvEo3V23hP42s0luGZ4pPfFKcxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LQZJ8wDjzcV+mXPsl9eBmXdzzi7eYsYhZIS16q8qnt/C1JKodBcQseyiYJ/DgtNzx
	 7yZ6lLoDBahXHz6y3dprpIyHSJoYN2rraj62omPkfnxYw70A0laB6v6gcy5xDPd2yR
	 qtgIwm8/V0Ag6EL5G/+B3CtbgZsrQmc1fZ+40FcUZu9MADl8OuxYKT72hZeJ2e/pd0
	 JCils4WihDvVO05wUTe2RUiVUSKE5LgTAalQZc0gURRRgk1xp1SroqV+bE3P9PEwJp
	 BJtfOag4kmpxmKXfm1OIXVhKlnO0ed+zTLPUanLeUrOVV5LGlePI3lqcCi8uGivXSM
	 Mey6YuCcZJgPg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 07/13] fs/ntfs3: give a stream one inode only
Date: Tue, 29 Dec 2026 01:30:55 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-7@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

ntfs_init_ads_node() sets the name of a stream in its new inode at the
end. Until then the inode is in the hash without a name, so
ntfs_test_inode() does not match it, and another lookup of the same
stream makes a second inode, with a page cache of its own. This can
happen when "f:s" and "d/g:s" are opened at the same time and "d/g" is a
link to "f". When the stream is removed through one of the two inodes,
the other one stays, and its names lead to nothing until they are dropped
from the cache.

An inode without a name also matches a lookup of the file itself. The
lookup of "f" then gets the inode of a stream, and ntfs_iget5_flags()
reads the sequence number from its mrec, which is NULL. Two processes that
opened 2000 new streams by two names each crashed the kernel this way.

Set the name in ntfs_set_inode(), before the inode goes into the hash.
A failed allocation is handled by iget5_locked().

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: new.

 fs/ntfs3/inode.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 81e78023..503b4e52 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -618,12 +618,6 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 	}
 
 ok:
-	/* Keep ADS name (little endian). */
-	ni->file.ads.name = kmemdup(ads_name, ads_len * sizeof(u16), GFP_NOFS);
-	if (!ni->file.ads.name)
-		return -ENOMEM;
-	ni->file.ads.len = ads_len;
-
 	set_nlink(inode, 1);
 
 	init_rwsem(&ni->file.run_lock);
@@ -684,8 +678,21 @@ static int ntfs_test_inode(struct inode *inode, void *data)
 static int ntfs_set_inode(struct inode *inode, void *data)
 {
 	const struct IGET5_PARAM *ig5 = data;
+	struct ntfs_inode *ni = ntfs_i(inode);
+	const struct cpu_str *name = ig5->name;
 
 	inode->i_ino = ino_get(ig5->ref);
+
+	if (name && name->ads_len) {
+		/* Keep ADS name (little endian). ntfs_test_inode() needs it. */
+		ni->file.ads.name = kmemdup(&name->name[name->len + 1],
+					    name->ads_len * sizeof(u16),
+					    GFP_ATOMIC);
+		if (!ni->file.ads.name)
+			return -ENOMEM;
+		ni->file.ads.len = name->ads_len;
+	}
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

