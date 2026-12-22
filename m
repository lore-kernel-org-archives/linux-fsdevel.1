Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972805;
	b=jmatQLqgnvqkM/BiDXHJuI/glZWBbAXf6YLQMiC7u0ci2pbafM6ovEkNKq98h56GAKGo
	 UGU8uYUXkTV6PgXWxAY0Nl8G0bKSxfskgrY77VoccEJdxKJATKKVEOzHwSMfv2z7V4750
	 vVUY9pQ/ATWt1whPnavCiDx0ns4wBFls1TpoQ7MHvhmRjBcbtR3kHm4CJrPWqyxFY00rs
	 8M7Wk3sb1fd+vh6vZMg4U5sGb9vi0vGmm0uxSn1vFZXjKSkTWwqFqp6N6T6gT7Qq1JMm5
	 LUDb+x1cMgYZzYhUMeevGAmALBnBsgsBoxi8lQk3pT4ZVoE7aUfpM9CiA4+7+fEIyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
	b=y3mYMOMtnMug9zv1MyjIEVayNd3euZcqzO83zNrcnmebP6cf2M07JAbM/5wkBL0Lxsto
	 yqEFFW2u20K2DPNqc/f3nnQfCMw4dc9SZfjBmSush1XZHX9Em9nctRx6kJZ5ZXJX94fz9
	 CPucoP0NAjgCt6Qz4K+q9W0b0+2EuiL2AMA0FJYmdmIccjA9bFZroDcoXvLe2bFmwjRvF
	 hdnVIMVBU7DmrMATjaE0SKNgHXtIeDRO29hg282UtbfC8mJSvcfQk89yUVSWaPsyRNPLq
	 j2+/idHGB85rwohAa2ZKiekRohWVKTU4UYFangfTGwxlLaE1TO4wc9dFvfNlPbj+U6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVFsyyNf;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9E360A2611
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9E360A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BVFsyyNf
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1728259c88.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972804; x=1798577604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
        b=BVFsyyNfxC2ZxrRu68WmY6xIaaJ34NCP0eDs3ktRzflDGah5776VLd7hzceEmLUROt
         ikaeGK+kPQQDf++fjkph+cATkkZwIceYOkwHvV122eCpTom6do4eTDg/Q1ylQgA6H4oB
         +9x00ov49dSADoKACjTTVWriDAJ3bosjjph7snjXau97yQpTMFvAY0scUQ2V2BMEWsea
         2+WNGEJ+yU1kyaanyjtQZCwr8m1qxcz9FrcGAjW5AxpKdIF3p1lcyY1LHGfag8V9uxM4
         +vzJQLVPvB2Uz7AFy3TG4agB3N5ZFPKwNfIPF3PeiNj0x7TJtGnYwYHomSaThEKfPHUH
         px8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972804; x=1798577604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8BMckxoBZPKOJ+s+lrABEmzs7kqWP1x3V6WpxtBVU8=;
        b=Z7nv3iYrrVPlymfJ4ZQSKTau21ivRFoJcBpI44l2otxG/Bdu22/QSX+OEyPPItAnKa
         4k4HzyzTXVLcE9n0sstMXGJIAdDRo9P1AlUw4MExoAWFiYs7DE37BSDechPMfRFA+D17
         48LvIu3kptxgoy7gBnKvjNWKpxEPRAhEEOQ2OiFyoE6KjdWi5jehZu0Gsy4Uv8KC0Qb5
         95o2clqUunckZzEXf8cyrXpybVd9oVOXSquwh1FwPd5DOkMJ9WWiVgXFxmNlx91Vb2dX
         EmuW0YSrst0ArS9mqja6884ezS+xl9j3JloJNn6ySEelamTXKkaIxQ+uPVq6XccjOqzv
         qjfQ==
X-Forwarded-Encrypted: i=1; AL+hErGSfrQBkYgu7gxQ/Kvj1rbBewRpCHiEU12gnYDZARknB4RKfoMXbMOszL4PLcHksY4XMUeYE5JPbZrp6d64@vger.kernel.org
X-Gm-Message-State: AB4q+uHoHE1gnjUas26TVl2TyAS07sbkoGT/OuL3PaRROa1zp32QENrF
	c3Wt0sJv33sYWXOWcwHOqq6BhD/ErS5j4Rbl+Jz2g67jAy/4n/KD3F9s4SUGw6PYPY0=
X-Gm-Gg: AZFdTZcgqyB78coxnjCP4OjBUekQpKpYKs/4O+TrgPmmgK7W3Lxoaq7V/S4LT6RtRKr
	tnMnwaknl0X8M3AFM6HWjYTwpk6g0i7uEJ/kXfLKHVzaSV6zPG68LxzDWVGtNpyu92qoG48so90
	lH/9ff3W9rKqGfJN9MIfky62uG5bP5BkTocGlwvBFsJW7jz+yDlu8JPKWArgvZRf0EFw5LACWlv
	S9RsPzhSGs144pSaFDR7LtKCtqohhjeIYEDbHfHxJMYym566oDhF1GRVDK8x5FIUPynAbFQduUQ
	ed5t1A5wW+VJpjads612r5nspVXpIkm+WG9YJRhIysee3WQ5N4c6+jb3OWg0eX2VVlRmpTRss/V
	MREByyUTAMQYpwG93kunfLyNfnmNwXSR0z+IG1XOvFFQu4isfMN9pYemDZC1QfSqPJ5hRGWYWth
	vPZ49yZSQVS5oU2PW1fLRcfmKXR1Ls4VaHzDln9axY8Yr19eVzbeu6cZB57ZhaMUoylwFuOp2jd
	H/VxfdctKvjCgZqq4R8lrE+ZOfT2FAUmjgA5JsAd/zwjP1eSevVWcCY4S8G6Apxc3/VpgKYa7L/
	kUHnoexvIGUsn1LDaPBr/EQA5Kg3lrr604qMZNZQMju96DiV4NYuG9HmCbBms/J1e+9MmoHp/Bl
	XyopebOwOS3Lt9AO9qFvhhCE9jcXxvQAq50QWzXxMFFpj8vLHNjAy3KTqbVULTw7XLerVdyx1sy
	FLYARIC3Rpzy/bw517rT8=
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr4153785eec.6.1797972804444;
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 11/13] pidfs: allow pidfs_exit() with interrupts off
Date: Tue, 22 Dec 2026 13:44:52 -0700
Message-ID: <20261222205311.269442-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

pidfs_exit() doesn't sleep, but it asserts that it might and it enables
interrupts when it drops the pid lock. Drop the assert and save the
interrupt state, so that it can be called with tasklist_lock held.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/pidfs.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index 8cede01a1bf8..460faaf713c2 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -860,10 +860,8 @@ void pidfs_exit(struct task_struct *tsk)
 	struct cgroup *cgrp;
 #endif
 
-	might_sleep();
-
 	/* Synchronize with pidfs_register_pid(). */
-	scoped_guard(spinlock_irq, &pid->wait_pidfd.lock) {
+	scoped_guard(spinlock_irqsave, &pid->wait_pidfd.lock) {
 		attr = pid->attr;
 		if (!attr) {
 			/*
-- 
2.55.0

