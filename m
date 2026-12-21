Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829495;
	b=I59rxqA8Q+w7Bl8cLuuW/nfG6Z569TLeK7Lqz8Eg7qDBWtqudG7THeUv33f+OF3+OdEt
	 AorvHAedn4UlR8yMVtfDPNXSS3XMtrnN9nV0yyVTxPTe+MXzWJ91xmE/YWStBnFSa2Ak6
	 BZajEBLm/F02rPhZyvxKWNJSG7v8Pvuh8fLhMww+untBaCmugfEBO0vDJ8hnN4Z4yHi+s
	 g43aRLVAFKXp/Tye5XNCPOl+cRzGFy+RZQKbVRj0gKx0Lmrto8EAe4Kh6cUcZ/OSa+gyM
	 +2ZS7G9AaIlBDTDBeWuYzuWYo3HTZvDttPA9vTRZhKyRqqvBX0jgxqkJHv7T2GFKg9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829495;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=dd60t7oYPNMZbDfvErKE7VyKqa7lRHxEjMd9ygyrQck=;
	b=Tg1kyx3wmxZDZkrMcbhI59PKZFKnP9yLGL7lJlNMMq96QE5TZubtHE8nz1cH7ulhOS+S
	 dMwxOOqafIb0QAvRw6tUaKPNHUflcOa6xTMmsCOe88Ft4+/CYPVI8AJdwbmFqjp27HBpt
	 5l60p+4xH1hO6UVIHmxGm/ztV6BD97mZKmJTi51+9LeBWfoFPDSdSs77zJiaND+cpllNC
	 fyTN4uC3IlxOCV/vHukd/T62qAs3v+U0YbbiMq/YYeWgWSyPhr45KLHgpNiFSbplAiSYD
	 4CkH2B8sMhY0rdQEODtg3KfZSOncHDzj9JKt6bmb6vhOwk5UatQnkrxzEyxd7KVtPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5C2606A337
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 05:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5C2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S11;
	Mon, 21 Dec 2026 13:04:52 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org
Subject:
 [PATCH] fserror: add smp_mb() before wake_up_var(&sb->s_pending_errors)
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946959.3834726.14156964067791906311@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S11
X-Coremail-Antispam: 1UD129KBjvJXoWxJryfAF1UGF17uw1xGr4rZrb_yoW8WF4xpF
	WUA3ZxKr1rtryxXrZ5Ja40qw1FvF95GFZYk398Z343GF17Xa47tFykKr4Y9r18urn3J39a
	qw1UWa4UA398AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAV
	WUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUgvJmDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb()` after `refcount_dec_and_test(&sb->s_pending_errors)` and before `wake_up_var(&sb->s_pending_errors)` in `fserror_pending_dec()` (`fs/fserror.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/fserror.c:39`

```c
			       refcount_read(&sb->s_pending_errors) < 1);
}

static inline void fserror_pending_dec(struct super_block *sb)
{
	if (refcount_dec_and_test(&sb->s_pending_errors))
		wake_up_var(&sb->s_pending_errors);
}

static inline void fserror_free_event(struct fserror_event *event)
{
	fserror_pending_dec(event->sb);
	mempool_free(event, &fserror_events_pool);
```

Analysis:
Store-Load missed-wakeup defect in `fs/fserror.c:39` (`refcount_dec_and_test()` directly before `wake_up_var()`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/fserror.c b/fs/fserror.c
--- a/fs/fserror.c
+++ b/fs/fserror.c
@@ -35,8 +35,10 @@
 
 static inline void fserror_pending_dec(struct super_block *sb)
 {
-	if (refcount_dec_and_test(&sb->s_pending_errors))
+	if (refcount_dec_and_test(&sb->s_pending_errors)) {
+		smp_mb();
 		wake_up_var(&sb->s_pending_errors);
+	}
 }
 
 static inline void fserror_free_event(struct fserror_event *event)

