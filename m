Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590617;
	b=ZV8/b3RPUuWc0T2/BHgOPBimsq7Xu1kq+OhIdZUXlZWWeBMDxWZWJflYkRlQM5H/8W/M
	 6RmyM5nbMJ+LLnCdQ+D60jRJftuiaSewo5E+/nEp1BGRrhtzOxtqxG1tSE7pcisVjswNz
	 D0UL4RmCIAJ1QwioS7KK+7Mr2HhHsGPHquH9kYn3UCwJMOr2+VM4J8uw5vdm56bcmVt47
	 lFVb20danJEnDyO4t9mRNPJ5LXZd3Q3H88+yxnznJ+9UBcHY91YtfiazXoouRuVqvuJrM
	 F3R0knsyXysqjQeElzl/cKMisgiupGojXQxSTBVPJns76GsxIADKNZIrx4PTNACz3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6KKoEbyTZ03NFMul9s5ACu96nadi8+MlxcXHN9HGhDY=;
	b=Wms3UVc/Q3dM8cWRPaFRynJpMNnWI/H4AuzDrGsremwxA5LSYyJwXh/ptzlt1+UQGqRN
	 RDAZJKCxEk/q8+hkvC/jyUL5GNbovDOftwfQcp4dgXA68b+264Rc//GsLalbys72Co5A0
	 bZEW9J/oq0JPCYrasK97alXu++p6ISDIH9PK1jCLx3/ABpiczPKO+tEf2mQ3Eb7/Cpv2e
	 ZkmD/RPlOrHABYNCDaP+Sbw/50FW9iawmp1dmUZ+HKpGi0i1tAFjhH7EEQeFI1J/IrrQN
	 M4P7TkD7p2MQCQF60HlBaQkGCykrV4AKcgv2Kvd1NBmAIkt5Q8VtGXkhiyR9WqYL23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCRi2nwN;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7CB606A335
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCRi2nwN
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4465091eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590616; x=1797195416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KKoEbyTZ03NFMul9s5ACu96nadi8+MlxcXHN9HGhDY=;
        b=nCRi2nwNO3H9OfF8NfFgSmfLG3g04G1HknRZ/uoGFHwBMyGVVx/xuhLJ+k9NrnXJRX
         Y7nYVLrzyBLZaaYwEwP1yy7GF2fqG2uPOOYOMi/jnmwI1w3yiH7m3iLVWZhLMftfWcYM
         VdEtJZeDLoAVvI9P89r7x3DB+S0UlRBvWKFNWzgyFkbQ8/QRbZnhRkCAvpilJP6USoZQ
         CRNrzSFYxYiZi0/2RHi5YbGk5Iv0nN0Vo5mzNiy5letGXbVujeqjAP3iRY1REOhqQjUM
         bxP1p1YKCqQ9d1sdGGLseuTbuMkw6Oz0V/asWcqYeDmIaYdYuTUkxMQzOm4yyfvb5bLi
         5Iww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590616; x=1797195416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KKoEbyTZ03NFMul9s5ACu96nadi8+MlxcXHN9HGhDY=;
        b=fIXg3JZC/tV5sVrcNv8azC92aMA2NwTmhNrfoY8a25/Mntn68R+GNuBcBtfgmXOg2g
         rEnYHxH/sEETDTIM3H+srNca5hxzqBAPXySwzkKv/9oRCoGh4W0PgUP4ap5h2Pu1E2s/
         ygoMXaJqGkMqWjr3JF5g1ePLZS4blCqMRQhEx1VmKlwNbViKpONb4SwholotYSROiCbR
         s63uRTxi49bO0M1MGio2gr4WhXM00DXjjZ4Mk8v2hf+odSLaU1fUR59pH5CbRdbDAJZx
         qN/bzGo6g7wOnALCW3VZCms4hduuBq71nfLXksx0pC97E396ZQiFYWaOzL1JV70G+vN4
         oGnA==
X-Forwarded-Encrypted: i=1; AL+hErHQ0pSbn00ArzGMk3rf/HoYdTWYgYxAmpaC4JriUZSEO8nHq6749Id/nPyV2IdEdKNCmcOqZwZEHJMdInoF@vger.kernel.org
X-Gm-Message-State: APuU4Z9yyzGrcWU4syZAvvMZFNfs1989mHiXDWcbMgJhgkcl1p3vijlO
	Pn5SfteUowKW2YPW9Kxu2qsnJpg+FpskBb4ULyvhD8c3oU+e24lxP1f0
X-Gm-Gg: AZFdTZeXulhOOLo2i/f8V2yvCyLGaBVaxobQlZlgVINNZnXda03vGiiwGqmMJcBpZgA
	LQmvKJsiGGV1IQKSzJ9Vbm1Rb/e1mf3McnWUC6+/iPYwU1/f6ktIWMonv9+vQ2Lx5hJg5qs217T
	axyvZYaufsqKwt9hOO/lZvV+FWHfQbbfaHH9CAt40QrE3N4e3zsjIUbduutjvyxRHu8WtDyHr7E
	528nzXcZOVP6m4+0RDj/rMlbdjbRfc5pDBI8mYpow+Fju+6B/zK/9BpFnR1gSbvtgt/N4Ew1RsW
	W9FpkVTU2W6ipScJsRlrgZr2DwYfPy8gDiqpl4BzBQ6bxIMBB7X+V5t36KA+rRBHbN0QhJXjVkt
	rY3WbW2xJf9+R/zeLXIkwlfwaFjtqRRfc7mfx4KljPTgS5+noGxFpA83dgtVVzrDz/Fe4TjPEWI
	zT+9jqdy8fOIQO+Vf5B7infr8yIyEPwPf7vJdR+V0Nt5taKFaJvNOOS/WgvW9ieKvDtIJtS2JRi
	ieXP9gXGovpi6aOeUz1w2MAHdBC8S6a1Q0ES7nGf83RZBBZsfa3TeG06/z5SVoBJj5LRuJ/N3it
	0JoqFj60g5ZtV/lXRW2XOSWJLgl2BApRNloYUn0f5w9kj4B4dBp2Zvs=
X-Received: by 2002:a05:7022:294:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b5d726222emr7387213c88.33.1796590616045;
        Sun, 06 Dec 2026 12:56:56 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:55 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 5/5] orangefs: validate returned_count before size == 0 probe in orangefs_listxattr()
Date: Mon,  7 Dec 2026 04:56:42 +0800
Message-ID: <20261206205642.1575700-6-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205642.1575700-1-zong.carry@gmail.com>
References: <20261206205642.1575700-1-zong.carry@gmail.com>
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

In orangefs_listxattr(), when callers probe the required buffer size
with size == 0, the function multiplies the downcall's __s32
returned_count by ORANGEFS_MAX_XATTR_NAMELEN (256) in 32-bit signed
arithmetic and returns via 'goto done' without checking returned_count
< 0 or multiplication overflow.  (On a size == 0 probe, pvfs2-server
returns the total attribute count on the inode in returned_count, which
can legitimately exceed ORANGEFS_MAX_XATTR_LISTLEN (16), the per-RPC
batch limit used when size > 0.)

When a client-core downcall supplies returned_count = 0x01000000 (2^24),
2^24 * 256 wraps to 0 and listxattr(..., NULL, 0) silently returns 0
instead of -EIO; when returned_count = -1, the syscall surfaces the
unchecked -256 intermediate (observed as errno 256 in userspace).
Reproduced both variants on v6.19.

Validate returned_count >= 0 and use check_mul_overflow() inside the
size == 0 probe branch so negative or overflowing counts fail with
-EIO without breaking size probes on inodes with more than
ORANGEFS_MAX_XATTR_LISTLEN attributes, while keeping the batch limit
check on size > 0.  Compile-tested against v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 1182fca3bc00 ("Orangefs: kernel client part 5")
Fixes: 02a5cc537dfa ("orangefs: sanitize listxattr and return EIO on impossible values")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/xattr.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/orangefs/xattr.c b/fs/orangefs/xattr.c
index a49e64566e1e..cdfe37e73633 100644
--- a/fs/orangefs/xattr.c
+++ b/fs/orangefs/xattr.c
@@ -16,6 +16,7 @@
 #include <linux/posix_acl_xattr.h>
 #include <linux/xattr.h>
 #include <linux/hashtable.h>
+#include <linux/overflow.h>
 
 #define SYSTEM_ORANGEFS_KEY "system.pvfs2."
 #define SYSTEM_ORANGEFS_KEY_LEN 13
@@ -441,18 +442,28 @@ ssize_t orangefs_listxattr(struct dentry *dentry, char *buffer, size_t size)
 	if (ret != 0)
 		goto done;
 
+	returned_count = new_op->downcall.resp.listxattr.returned_count;
 	if (size == 0) {
+		int probe_total;
+
+		if (returned_count < 0 ||
+		    check_mul_overflow(returned_count,
+				       ORANGEFS_MAX_XATTR_NAMELEN,
+				       &probe_total)) {
+			gossip_err("%s: impossible value for returned_count:%d:\n",
+				   __func__, returned_count);
+			ret = -EIO;
+			goto done;
+		}
 		/*
 		 * This is a bit of a big upper limit, but I did not want to
 		 * spend too much time getting this correct, since users end
 		 * up allocating memory rather than us...
 		 */
-		total = new_op->downcall.resp.listxattr.returned_count *
-			ORANGEFS_MAX_XATTR_NAMELEN;
+		total = probe_total;
 		goto done;
 	}
 
-	returned_count = new_op->downcall.resp.listxattr.returned_count;
 	if (returned_count < 0 ||
 	    returned_count > ORANGEFS_MAX_XATTR_LISTLEN) {
 		gossip_err("%s: impossible value for returned_count:%d:\n",
-- 
2.49.0

