Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423029;
	b=TH3SzgxqQ1tpAseY1owW+HoFnAkCr1zUUxsxtb4aniluN0KS6mQiXpRj2U2KN2Ce+BFy
	 rPRg6P7BFCHWv5LgRM9L5AMn6TZ2qbudBaWJszjfWL4lnRqGVEVFQShcQ8/XGJzy0azfv
	 E6o8K8HjADQlALQvqVSu8ukOxZzSHBp1dj67HUvl4AeZJwbMU9t1RXlzraJNMhT9O94u5
	 kuJr+Lr6J6uTjtpbXvpoSRBUrKkLfoYsXQZ0OJU+RgClJFMsrmNo+66FJuHc5c/eGY+Jx
	 Zrjn6RCGL9m6pgb8j39/ctWROjjt9IXy7wmlWGy1GJhlsCg39Na0Pd9tFlVBYhMlvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=aOJJ8E/Q+L5xBPikuAc35emdKVskPI7hR1B4UW14T7Y=;
	b=GZSfWAu+Y/Mv1/Lp+o63F9O3Nk6XjFMuXt3wHfEdjp9Iwpu1sL8RTQfFHCbFin6q8ccD
	 LsuDM5B2tlvM0jdVQ/lEl0Bqq/EfBsohxKs7FDBv+eyzm66EEgl/s5Y1U/4g0fsiHf7Qm
	 akowOdt+Wv9VmJqJAR2pMafjCKVCEPitVaN5zRz8YLRH66gFG62XFXqMuiIxUod43ysq9
	 wRRzLIZ0Ll/lWqPut5zSJdTgO7TGZwd4tHuZ0eWIwFpnrCKaNo2s1PcHLrDFy/XMvctv2
	 rseSGT7s9Qjyakiz17Aukff5bt9MYjaupHqFU3ThWxNZ4l2zj9cTIm/+y6+QL07QUrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XvCmwup;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6C9606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 12:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XvCmwup
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1101960b3a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 04:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423028; x=1798027828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOJJ8E/Q+L5xBPikuAc35emdKVskPI7hR1B4UW14T7Y=;
        b=0XvCmwupe67z83/OL4o3R1iE34YPdChcgbI7gc3S2j1gs7j5fqO5SNt0Fgw/KxJ04K
         JCw2C+QMRgwuV46T8FCNYtILZN/jVO6yTzi40f6IWQvngmFFASaSXlROQr8IkpJW0rpD
         uoqNLgcS4DUij1uN6Jxmobro3goVBdYcM2sXK5Q90pj+BeK8jGfrHIsmUwEKDxmxXPPL
         exnbFWROPq/YUZ0wkiuu1LvlQgZG0jqBLlkJvBxxPBh/qCGJvnnWnvNj9/l6EK+8YaIg
         NhM09Yig3+VIdHiiIJutZ8r3Uiyo5GHU6K+8GAqkvmun/qwwzP+cMmz+UFkCKLOxNynL
         mywQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423028; x=1798027828;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aOJJ8E/Q+L5xBPikuAc35emdKVskPI7hR1B4UW14T7Y=;
        b=vRTESj9mjzcujbGpzEKLEnMq5YKDznfwiZshkZeatnQp87hdlhcfrSbOVb0HvP8Ukh
         ZcAN4653ENrt1iAdJGIOARyTc37q8zqtWWKg/vd2vXR6XeqPvMp6AqizONLn16NZXzwc
         L2LVwOh45NMHSll8V4z1q6GV3GSFpr/OK6329bXwjertIQqPlCA8FHlkrkT5fM+PGmjw
         MkMyGKlsS6PIDTsPttWXfykYpnY4z/MzGtu6hAze04TIN9yBAJW0UPzTFxoYarwFZU4x
         lCc+cf1t3y8TJLYgbrTxnXETVodyMlu4+KS219XsknUqzIbk83Ei7DhbMiA2JLpqfVlu
         k+Yw==
X-Forwarded-Encrypted: i=1; AL+hErFB5RPKqzqDpQ9AsDPCGK4xB6ZYhYAZXvTbYtg76yrdY0ikrYqD2QdBYriM/zYq9Pqh7cnRmyAUL14Jcanl@vger.kernel.org
X-Gm-Message-State: AB4q+uGFA9VpQntioX2TXlQxvKg/ghM664fFX+PVvDvBZXFqIlePuoDH
	76bi3HhrVsIPrOGCRWxHnv3Y4wYC4Is++jFRS/1DKEtDAE3ltr9KgwuXy1R02AxRxBE=
X-Gm-Gg: AZFdTZe/X+ZTfM8D/X61ScbjKsmuwcI5uPOvyunnHu2T3iSRNGrNgmExGVNXqaiNJXG
	ilIV95cOmNy4G8rlJjAI51dZmnzyNm0jE0rdcGvc9ueOOmIe+MdamMxqCjJGdcGFu2hn5Km1thf
	1QZI30gtuOzPw70a4RYhyJCfezQPa6C8msehWiLxQ5udwN7EDZ7248hygMscqeyAkgDGJEq0LFa
	OeJxYqWj84S7IhTx4gqshuxeMGZT7m6jjvHlD6IgrFv8JaJQPeRnkiqe9bLNmuPloBJbEEjJGDH
	n4zjMzntt/ev6zpF401xOa07fbWj95fNTFtPk63EvaD0bm6nkh/BoejOTaGsF6xuWdnVXirSJ14
	7Mo2IViviyJzJRoR2nSsL33yxpvHLPJQtkxRryYno4QhpGredEhoNvWfL7QhfT1AhvB8saB56ca
	0QBksAw7W9uddJmTc8SlmB5di829U6ar29KF+sMcYvd7Yx+6qI5FuB3+Lx8Vd3DzQqSkljbCk3S
	XI8HUwtO5BZcgzgO5/jbWXT9KjL1m2TeFcPTGMnutdLNoCzghLm7my+soKa7o6rPhsSTiAO3VeF
	LFZupyZPGqNzka/hfOLDV5m3Ye8Y0VHU7zJ8VwzkCvk8HqM/qam5Jg==
X-Received: by 2002:a05:6a00:a118:b0:8e9:301c:89d1 with SMTP id d2e1a72fcca58-8f09ee3454fmr1698036b3a.1.1797423027958;
        Wed, 16 Dec 2026 04:10:27 -0800 (PST)
Received: from [127.0.0.1] ([2402:8780:100c:3f3b:e1da:93f6:1942:af0a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm5079827b3a.35.2026.12.16.04.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:10:27 -0800 (PST)
From: Wahyu Febri Tamtomo <wahyuzeros@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: [PATCH] eventpoll: pack struct eventpoll to 192 bytes
Date: Wed, 16 Dec 2026 20:10:06 +0800
Message-ID: <20261216121006.23893.0defeb1b@gmail.com>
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
X-Mailer: send_lkml_patch.py

Commit 18e2bf0edf4d ("eventpoll: Add epoll ioctl for epoll_params")
added busy_poll_usecs, busy_poll_budget, and prefer_busy_poll at the
end of struct eventpoll under CONFIG_NET_RX_BUSY_POLL. With a 3-byte
hole after loop_check_depth before refcount, placing busy_poll_budget
(2 bytes) and prefer_busy_poll (1 byte) at the tail spills 3 bytes
into a fourth cacheline and grows struct eventpoll to 200 bytes.

Move prefer_busy_poll and busy_poll_budget (bool first so u16 stays
naturally aligned at offset 162) into the 3-byte hole right after
loop_check_depth under CONFIG_NET_RX_BUSY_POLL. All busy-poll fields
stay in cacheline 2 (bytes 128..191) alongside refcount without
touching the mutex/waitqueue or lock/rbtree cachelines.

On x86_64_defconfig (CONFIG_NET_RX_BUSY_POLL=y), this removes the
hole and tail padding, shrinking struct eventpoll from 200 bytes
(4 cachelines) to 192 bytes (3 cachelines) and moving ep_alloc()
from kmalloc-256 into kmalloc-192:

  Before: size 200, cachelines 4, sum members 192, holes 1 (3 B), pad 5
  After:  size 192, cachelines 3, sum members 192, holes 0, pad 0

With CONFIG_NET_RX_BUSY_POLL=n, the layout is unchanged at 184 bytes.

Signed-off-by: Wahyu Febri Tamtomo <wahyuzeros@gmail.com>
---
Testing: compiled fs/eventpoll.o cleanly with W=1 on x86_64_defconfig
with CONFIG_NET_RX_BUSY_POLL=y, CONFIG_NET_RX_BUSY_POLL=n (CONFIG_NET=n),
and CONFIG_DEBUG_LOCK_ALLOC=y; verified layout with pahole before/after.
Base: vfs.all at 534b41ecc785.

AI assistance (Documentation/process/generated-content.rst): the padding
hole was flagged with pahole / static layout analysis; git history
checks, compile/pahole verification, and patch wording were assisted by
Gemini. I reviewed all of it and take responsibility for it.
---
 fs/eventpoll.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/eventpoll.c b/fs/eventpoll.c
index 951b808..c52eea0 100644
--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -338,6 +338,11 @@ struct eventpoll {
 	u64 gen;
 	struct hlist_head refs;
 	u8 loop_check_depth;
+#ifdef CONFIG_NET_RX_BUSY_POLL
+	bool prefer_busy_poll;
+	/* busy poll packet budget */
+	u16 busy_poll_budget;
+#endif
 
 	/* usage count, orchestrates "struct eventpoll" disposal */
 	refcount_t refcount;
@@ -350,9 +355,6 @@ struct eventpoll {
 	unsigned int napi_id;
 	/* busy poll timeout */
 	u32 busy_poll_usecs;
-	/* busy poll packet budget */
-	u16 busy_poll_budget;
-	bool prefer_busy_poll;
 #endif
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC

base-commit: 534b41ecc78558cd4c5bd32b4f92f8ba20666eae
-- 
2.55.0

