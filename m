Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818166;
	b=d6idL/iQK0q2bHBk0ZzL4wO/h2DOhzH/SRW769ab/xm2aJmWJTjHHkSiik2N8YjZICbI
	 ZmyspQGaLSLHlyp8NrIce9Hp1S5iS6UlbEeFHspTUIEUBneeRfKYSowaduO/oyjO/4seY
	 g+72/UpsD10y56U5gEBeQWPgvN+fE+EmPEsYMXjsmLcZsmtQiEoJ1kHFFgvk2DT4WAtnQ
	 MgKtrTVNWBHmkWHSmybP2ShBcBEQ1P0ywb+XeQ4pdud+T4lCtqOneww8AECZdFc6PbkKC
	 VsKQlVUDCMSxKzm7kaSdAWPtXoZVglQYO1NrKRIJHmVaEvh0zUD31D4EJVeMC3R5ZOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818166;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=RTkl7SKLGNcgxOFHrgQ+l1OwS8VvKd6Gr1LiVUDUhz8=;
	b=fo2CJAdjFjnwy010M3JJjRiiT6dqqBrzsNtXfZwf+tD8boI47pFmXjGWvs7hy6N4YhAA
	 geWHNQV2zNcT9qLUhqb4Cv/ITBvtF/8v+YLLQoomyy65eKJD6BBggE6+NdFaJcpyKQEe3
	 woMGa/qA7gVnLbN2Jpx7RpHkQg9M0lvluAhHa3BT0D0fdWS71l1399l17yGGrPU4iAjID
	 32dBue34DRVErH7TGJb6E+FB3R5ILHAeSFpYEFgohN0tdEPUf8/q7a+uc3TXBGHV/WGfl
	 q3MAUaatwDwQOsaOWo/da8lQhP5RD6kDzRKqQCLScz0u7hSrpgaSx61nUDUDeErGT9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E786C606A692;
	Fri,  1 Jan 2027 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E786C606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S10;
	Fri, 01 Jan 2027 23:42:43 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: brauner@kernel.org
Cc: ptikhomirov@virtuozzo.com,alexander@mihalicyn.com,linux-fsdevel@vger.kernel.org,linux-kernel@vger.kernel.org
Subject: [PATCH] pid_namespace: publish pid_cachep with smp_store_release()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814720.715276.8335016370368324361@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S10
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1kCrykArW7Xr48Cw1kGrg_yoW8AF1fpr
	WxK3s3Kr4xJw4kZrs8Jr18WrWrX3s5KF47J398W3W0yF4UZw4Svry7Gr17ZFWUZ3y8K3yj
	qr4YgF409rWDGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUyOB_DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In create_pid_cachep(), lockless callers load *pkc with READ_ONCE(*pkc)
while the initializing path stores *pkc = kmem_cache_create(...) with a
plain assignment before mutex_unlock(&pid_caches_mutex). Inside
__kmem_cache_create_args(), mutex_unlock(&slab_mutex) provides only
one-way release ordering, which does not keep cache initialization
ordered before the plain store to *pkc under LKMM or on ARM64, and the
plain write racing with READ_ONCE(*pkc) is also a data race.

Readers already have an address dependency into kmem_cache_alloc() (and
Alpha embeds mb() in __READ_ONCE()), so only the publisher needs
smp_store_release(). This executes once per nested PID namespace depth.

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: reader sees non-NULL *pkc with
uninitialized field; after: prevented). Not run under KCSAN or on ARM64
hardware.
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 53b0793..d58910d 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -54,8 +54,11 @@ static struct kmem_cache *create_pid_cachep(unsigned int level)
 	mutex_lock(&pid_caches_mutex);
 	/* Name collision forces to do allocation under mutex. */
 	if (!*pkc)
-		*pkc = kmem_cache_create(name, len, 0,
-					 SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT, NULL);
+		/* Pairs with address dependency on READ_ONCE(*pkc). */
+		smp_store_release(pkc,
+				  kmem_cache_create(name, len, 0,
+						    SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT,
+						    NULL));
 	mutex_unlock(&pid_caches_mutex);
 	/* current can fail, but someone else can succeed. */
 	return READ_ONCE(*pkc);

