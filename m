Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557095;
	b=L8XCK+85FE6Q8ukWd7TG48NDrEu7Re95k1nqZ7uDmFgW0wEre3PaNQz+Q/oNiaB3hu9P
	 NYt9+1MIuKCos8/Sd8TJ4mKW2sbh7lKQUsop3+KnD05czVXDYS2VMtbl8ny3Qgm0JMpjh
	 14u1GNNmtDvlo6xZCZMAHHOb/lznu0uNIMoHn8GD4h9na/QrcnfJzarPF8E7kzpb6IYt3
	 U6t3p++5iFbTOWVfxiZIZ2i4yz0Y1EADfMBixq/AGdMPXJf8s7SPElZWdPDeY2MAabKkH
	 SxwmA46l3ePAkm77hDODWZMz3qVnyeXWNWd4Aw5QZo5MNQvcMI6gk5mSdYSCW5lFXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557095;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qdehj/L3ebN1waede3l8y24rzG4BNc/HyS2W4dykPcY=;
	b=w0FABbDy4DTbOQemrTKGMEig1xdidwX8ubW75rkBf5bvhsqHYIu/4pRpYOejs7tNIwds
	 uYiNBYkzvawm+R5sD7PUhqvSrlcxhaQNWJ/4Ox11MjIam1kIKPHo4U6TJY9XkUYt3Fy2h
	 le3sMKNFq0HUZ5KaZA/3pe0aWijbAkm7t8n9JNkFT8ZxD7eegyuDzmBgBr1Kq9kNr7B2X
	 t3uEb8Ky7IUkuQPSDLbucZp3/bmxgXhUAlcrJmKDuGl/L5kcqKc4WjQyFp4kkJZ9BCOAX
	 j79dCGkS/3wC2r/JQWjMfdUg5KLkemZihBSQ7IoCdnZaot1T5wf/KfRsQwHNZEKeL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ifzDIwza;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F94606A33F;
	Sun,  6 Dec 2026 11:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F94606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ifzDIwza
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557090; bh=qdehj/L3ebN1waede3l8y24rzG4BNc/HyS2W4dykPcY=;
	h=From:To:Cc:Subject:Date;
	b=ifzDIwzaALGwziwkHW4plO12/cUI4a/Y74Wwe6aem5yuBLYCiZu5kl5VWDjyb/8hY
	 UKqcaG0EYGGWYQAQMq7bPwlRyCddGqe4xA0SyJZU3gU9am4CFIrDvzBImF/azsyYEg
	 MkIT5m4/vwVMQFCgrygg3Hkez6jbNReHx83SY5To=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 98312459; Sun, 06 Dec 2026 19:38:03 +0800
X-QQ-mid: xmsmtpt1796557083tcs6gmkju
Message-ID: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNzn4NIMJdFeCJeM/tY8aw20LEaycwIs3gOxaYo/K0ewQa4mr2jyNP
	 ZictNByAZYCwcOYhV6BoIy2xwHTZId+NEc9C7TUUHT72cDs0+CeGbfJvIYwq97MCwqH+gCWaNnTU
	 GqRJ61XQys7eFmnR/JlB6nOke4Ecd0eYL66d7v3xC0uZ+8kDoSmgEwKjZnDgRXkzw4+vkuYjaoLd
	 WdA6AyZHHyZUmybbQyv1mPTCeqbgtlryAut0QXWQBGN26mM3bVHEdRnoheDRV7/8IzdrFUPyy+ii
	 ag2IthreCfneLi9WpFC7UTF+OGZ49+38OfMMl5mq/NKH72aHM/Bl6YdVu7juxeCQgS56Soersuhd
	 4aLtqSFS2Cz9+dnWVolIU5slfLj4qKTBY9UCUJl00OFKKelHRxYvi0o/lazVEVSlhxaG1LE8fays
	 1pztcUi0p7vXwxmwtXsjlrHuTXeD2bzxqa8whOS/e8rDh+WzHeDIeZhDAqT+wowCrqbBAx2kfALv
	 hoE4HqZL1X3phZtl5Ca9IKdX0dumB2+U0pJe9QsfNdQ6qgZrMmM2t7cRBvbu6kW82M0+t8+ckgFW
	 miSm7CpBbaK0JCLhm2MZlKR4cBpUd4Ns7x9xoDZ8V6ncCmYbJnpRrzzdM6fvpTCwcEbmaemDCV41
	 DypdA0fUTKUsTRavtbEGjD0kRMUF3BboIOY78saETDaey9lsDaU5AvDfLU++kcQqAZElOe7OdG9w
	 i3fJ+Wooce4CcpToZpLPndxgPAyn8KUBQAQQ3DPdgSGJMJ70/lKCPQS0vNj1Muc3etZTw7nSNA+k
	 hT+5tAroG/EkqwphtTeJR5XJ1RKx1/Fbfn9Mz5URlKSxhXu41swCdSyk/71J3kjQ+KgAD/o1e7OI
	 qIDBbcaoHQlGr7EDRPbsLCvEAWDCxTpLHxm4eMhDjcanAj30ji0FHrZcHb9rz6qRtrhUeTKaX3JN
	 WqKwP2MUA5epv5eFBMqAp0V2OonvmkxsqlkkbM6b+RYdvPTMMx9cn2h3oKxELdaKNyHtmL+1N4tk
	 5Xl3FElICFFJSSUFsH7zEhMPK43Qfe4I7sTVuXC8ACFxvmkAUmYTwqesGMJyo=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit
Date: Sun,  6 Dec 2026 19:38:00 +0800
X-OQ-MSGID: <20261206113800.9749-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
div_u64() and then clamped to write_bw:

	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
					   dirty_rate | 1);
	if (unlikely(balanced_dirty_ratelimit > write_bw))
		balanced_dirty_ratelimit = write_bw;

Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
the 64-bit quotient is silently truncated to 32 bits before the comparison
against write_bw.

When write bandwidth is moderately high and dirty_rate is small during an
estimation interval (e.g. dirty_rate == 0, making the divisor 1),
(u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
and stores an erroneously small value (or zero) in
wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.

This was verified on QEMU ARM32 (virt, cortex-a15): with
write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
wrapped to 32704 instead of 200000.

Clamp the u64 quotient against write_bw with min_t(u64, ...) before
assigning it to balanced_dirty_ratelimit.

Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/page-writeback.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..e43418af3c49 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
 	 * the dirty count meet the setpoint, but also where the slope of
 	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
 	 */
-	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
-					   dirty_rate | 1);
 	/*
 	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
 	 */
-	if (unlikely(balanced_dirty_ratelimit > write_bw))
-		balanced_dirty_ratelimit = write_bw;
+	balanced_dirty_ratelimit = min_t(u64,
+					 div_u64((u64)task_ratelimit * write_bw,
+						 dirty_rate | 1),
+					 write_bw);
 
 	/*
 	 * We could safely do this and return immediately:

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

