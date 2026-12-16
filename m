Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433665;
	b=UmwoU0QQRnMge0lH8fJ2xi5ze4XCGsaEw8G48Our22QUom7sRlNN8LnwxzdoFfGFffaO
	 N60aaH8Vh79nPNTNzzerUpeOtik2TsSYOmDlb2tyGz5etD+A0Xepo4vB9f5Cyhx4gGyJT
	 ta/W2gMxyULrbmON0rS4GuQgIFGjHI42ZaNEDABK/cnh6/B1nsgnNhI3Jzo6+7J2WvKIC
	 OweOkqIEQKd4jbC9Z4LsA/JEgfVpZFfhJksEL49HSDLK+o/105IgH+dh2Q0Ec98OJqieI
	 c/iqaaWoK1mR3skQ6HCq8qm32gzdKiQeVcQBd+SlNIqg4sGZvf3Q4rTT6leb16F+gUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
	b=dwQk+2ZqMQvJqixv8mTTX9RQGSXxXs8fAxI2B1ZEmzG0zaMjbuAeUId+GgFfX5pZ1BjT
	 ReoI8LB48EqdFIzHfwPR2b6mqeRfCdZSnUPHv0w99R2CqJU9Y1tCuRLhuqw6ynnaGkgsM
	 U8JS1gqKzulmB+zYDqikhjZWxDHcH+BD7APekJhA0gi8lJbH16SM6LnSaU+nMAvU4dUer
	 SiGekmgaZ4wWqXH4aBZB4f1RKQVZsr/SmSM2lwc6ZzYUHWF5TUrWbtgqx7RWsybh+JRly
	 nEqcKlqakdqGec7xHlh8TPrR58kGGau0YjI45jHcpvJSnbByMKCxPGsHjtWpckKj6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66711606A693
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66711606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401949eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433663; x=1798038463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=AKw7mLFQ3VPT5bom8knOOLE0EGl8HA2hVVNtrWuXKEHTfYKaYN1jxghrZbJ9m3TsAf
         rNGDmIrnWB4IpqsZl4kS7lqTkslGlBLy6pILOQQ2Up5DqFUEbwl6udTobhPcUBdutmd3
         3o2VC6fKfzKzXjBS8Yk8EnIuRvIb4/UiIrdKyXhGtADQe2/81fwn+tr8c3I7CgZIleFt
         9uIlghniocWzMnsiGaRlPl8mBnTwdYaZ+PPjX0VidmjNXpaZvyu5PM8yFsZ00YpJLWZ5
         oymNAU9kmHXQmAD2Mjix8NR5nzci4pS09YDNw2w6wgJEulvWeCRZHfS2oVy/EUc+oUeH
         HC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433663; x=1798038463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=JplLzoPPwKMsIXGh5j03rDz+5zfZBtbJbOo1hW40GTNAEGwxH6M5qCUuiH4LN+KWIw
         WW1N6yiaflywcz5KCfP73ktkRNr4VHQjJI6HQLdnLrkU7WBUZhdkBcupbso/gRMSZRW+
         u688ydblNjMvO5w/jILvkJnZ86jZS8LZBiyMfg3bYxzYU5HvuOnU76iudXGO6g0B3VOJ
         buB8tIvR+HXAJ9h6YjlKxzJS+DTsHF7YtgcRsgbWxSmwoB5ERGAIYPk7fQN5EJGCY6P6
         aPxLKNJr/T1kGGEUoUKofRybDcsViU9Hy6/JL0UoRUQ23bQ6IVWpxTFxRNibmAoGuI+8
         9uiw==
X-Forwarded-Encrypted: i=1; AL+hErFX/CDp6OJjEau7STJeXgX3ZKdO3/WJvO97FNGj7f2Zzp86MQDIa3tyZ1hkhNrIBmAdZ8XEkfwNIXd6ADlP@vger.kernel.org
X-Gm-Message-State: AB4q+uGI0hpRo+MZxp4TE3rtvzZzvUgHrvLrF1P3b11H8u44XeE/VwrW
	cOSE8VPkgM/0SYCfgj07A0Y2SAfdxtv/rV4SSXqfAhzs4GazPHO/Anqs
X-Gm-Gg: AZFdTZe6PasUU12VRIgBaqoW6GlYvH5tglBvwan512Y9zhrGKwH/8mSN9pjNC6tWFif
	fSaBQMhjI7TxvfPOfY1Bmj5qiw6GzgjrMtElAu6sIqizMB6EZZGsOGEo437euDBQQKLR5SGeeLD
	Hn4tj0XcV92LAiiI+f1De8DCor1pY74ZRtX/VGDYWsmW+/a4Oeqm4Vtw7Iqi9M3kiB83P1yUaoe
	cP56oPU2uJ1VQuI+EHCf/UrQ8hGRMLBhFWYhqaAtCXdiN0v7efmETVY6tAwdCRJROU/klG3OaxS
	NThRHELyWMCXBhNhY+UIwJXfWsz3efbIpU/KqrNZ/hOp1VXthzefKHYx+byITzJhsGmHeUOELzk
	cU3kb5WqNbI12WUDv9WLcKIBnOTejF9ee+ueHhb9aaJCwib9t3o8EhS3pNkvEhfZmzyIK1c1/yT
	yN1M+xCp5hjgZCchqgkClS3gPmIAYP5FX95BDZxJtSsb4LY4e75FY2hJsDl/0WqVeBRKLH6UYYS
	V2Xeo3vxPz4fmMSuN5UsvkzHPJmWKYXZpm8oUfp41O+6m0+Oc8pqcFkd2XeEJkr9hWUaKQi57lc
	qfBUbkxOq6fLhiNaM1ze1sfF5TKWmmW21IhCYhklVTf23/qBhPD9mBIolWYYbcazFZa2gEA/sNl
	OKCUs/B7kxlGNzCP99C16jG3steMHxZWvSEhhtKprUL2UinfBO2wSIasAWVw=
X-Received: by 2002:a05:7300:220b:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a543773b8mr4729558eec.10.1797433663401;
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 02/10] filelock: age delegation bloom filters by elapsed time
Date: Wed, 16 Dec 2026 15:07:22 +0000
Message-ID: <20261216150730.96063-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 98bbe5a99d4b..61f33e70c873 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

