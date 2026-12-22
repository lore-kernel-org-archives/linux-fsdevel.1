Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972803;
	b=3yPKmaRS6zejOWCRdtnTa49gMYqug8Nf59YDI9UPFl2cbGcUixFnFjZ/qBqyM2BrATLH
	 b5VeDkinOGyejEc+VDQi0cFpxNOg3k5CXakO6s7vkeBrKrk4Y6AcXkdTcVNJf6Ub4A9wr
	 0HSl1SFX1l+JCP+HGwk4aPwbzc4wxotAiC4GH7LHCgPCAfPJx+0D6D0e3bk7MU5yoBKPv
	 YjS6fO/eklneMxmV7wbMVlqDPrUGeunj+ZO5BB0BMpugbSs1tYAcA67QRMOJbHpepEefe
	 TwYRxFNGSZf2aCIUd0gAm7c625vo0G+ASsKn6Wz3MeZ7mWuPk0THAE7t0LVWfam/Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
	b=sgYt+ZsV7o7sHZ58BOrlYx7k2884janhxLKFv8c/UvbUTBLug/IdGNErVyUDCYZubGWK
	 gI29s3qpI4vyWCL+kMamZUzU8rJu0Bevti0LgsK7XHiLj0wYM2dvh9rkp8t4XkeiuWF2K
	 eCqr3bAz5HOxgC1uemoY/zWaZ+esiQ9wckWwPzKZxcqMLKjWPhfe/Fea4zdSkk1fLh/BL
	 ihTdb+r6CWyRzt50VFZ/YB+JVKOvIARtFY+djto+JN/GxoHf4sKsQ5gEZcFnG6iYZ1Ftt
	 UVTd8dR6h06RNWSZwM2HOfgtORwbGxCgmVrcVevQ9k1izxHOi2WCpFwef1Elv19VV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO1vqLpr;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34448606A69D
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34448606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO1vqLpr
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so323179eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972802; x=1798577602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
        b=eO1vqLprPhT6hNaGodqOgVzN8iKYnutO9A0wrEQx2intCgaXQmcivXyb3lugVsq0HH
         G2WUHg730A65rui61BtKPb4j4RlfEsl1Obo7Bz5ssiWhOn1tjhXSpaAPDPIwwqSgWxT+
         L7Q1Oq9BNwistQcdiYGa1D5xKytiEYtcyE3lX7w6/Ut/hZvx5402stRE/eq7Fx6jG5aR
         Qf43c3ge8eNnHgrKuu+phUqizT3+cEdstDrXTmnpPxwLRUJZ7CyJUNA/Q81cDS6IIhRw
         yPm+cTcGeImzH9DCS6ITFcf+GXVA5JfSPQZyje0Stjuy88g7A29U9mKaBKm32KW2YYbt
         JsuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972802; x=1798577602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
        b=XiB9DLT2H7pC3Lypruzy9CZLTGRh2hWZ5ym1yXNqH5a7dBLyV7YgCyEJaaAhEK/xkR
         F/l1PrIOHOhrN0PhcG2lnTPxupq4XtlZRtsnBK93BxxjE92eCQZfDL2ADSVXd3XsD3TO
         FLK45Z2XxCVjEGrL+L/NqG5mpw4A3pXw9Du4WRMgQU34PxMYZ/pN+9NjYlZlncfettfg
         RlGoRRAH4aGSRNGlgiXSjMFI9k02y1Qa58O7YL4yIw1EmGjlotgiJ1mBAsF+rveW+7YT
         wnr0Ls+69V09J7UDIK9mWj8HJWB25F+CYnJ9w8JmibjeD+SQrrdEBSApj7/OHxSwpP8X
         Jy4Q==
X-Forwarded-Encrypted: i=1; AL+hErFZdMHdBPOkWkPDspcix9xUO7bDjGdPP6lISA7IhEmz61HwU81Pdovww6A6gVCoIdkaw+LjNB0lu21SDjDj@vger.kernel.org
X-Gm-Message-State: AB4q+uG6RXnh4vWeVKpYKYBHTIbNVUjFQxWZJkjDzAnNcXMTJUStDaR4
	OUIiaTgbEbL8z7yjNC5SKZUQjs+Vm0P970uo8XjG+IAc6v2Gavtp4d/MZ/ep/7f76Y/bQRZn/T4
	U0Xn0S4g=
X-Gm-Gg: AZFdTZfvnhDP7cjKatESQZ2yByYAjRdUaUm+V6zVw2VKw+tYWuxBzmVjP8YqmhJW6dP
	u2olBcLElwzYfQtAmU8rLIy2dkLJAm9gXUWxtwYRl0cQ93s3zs+heQw4JAAhahnp8IYm1tGsmmP
	5CH8ANbwe/W5gygINIFNXZ9EbnO1BCh+rOaq76K4R4+0o4p4KQYrQYe6o57uAv6Cu1p1fT4rLME
	qfgaU7IgZZxu4Z1kFqBIZhzWYDU5xlW1jnJZufLGWxs9WrHHMRXAwcrscIYmgXXPXLznylex2+z
	upy5XuRGZLFsTGXhCVQGH6FUqZYkpreP9FcnJa7QLgrY6wHnNlwwCkvOGmqceBgO6Zb/njVAxjV
	KjyMTA9rqDKyqXA+cMU0KUeMNHes2OiZm1rOYZF0MJrCk7+aps45ZSqROtUvnYmp60fgvpFJGqp
	onvWTFWR1GzAY9WXuEhNUntpKk3ahQBKP+EXgoMORVJtTQUok17EQtUOzh/tejgDdfi86t86/S8
	nK1yP0H9uwIk5g3fiklQnBf4w4HsFZU31f/kd2eRb2NypiA3j6yoGUyTlIoVIV3aAkMjOtrUALx
	+xlzx7KHkaRlSPV3HmIQ1vsRrtF0mCa4sDRxQbncu9ivN9PaBkQ8KOi0ptUFSU84WgWNk1t6VLq
	lPn6z8v9bS0V6xXzr0pWI7TNW/J6meX9fKYKWaF2LMQUq55n+qxglbIJNt2sO3fqjg8E5ioVQn+
	Un0oGHEj7MdZNtPrgaOATqDnOksxOfvOVLmmeNqDRw
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr4582561eec.3.1797972802355;
        Tue, 22 Dec 2026 12:53:22 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 09/13] exec: take ->wait_lock to switch ->sighand
Date: Tue, 22 Dec 2026 13:44:50 -0700
Message-ID: <20261222205311.269442-10-axboe@kernel.dk>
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

A waiter takes the siglock of a child or a tracee to report that it has
stopped or continued. Take ->wait_lock of the parent and tracer when
->sighand is switched.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/exec.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/exec.c b/fs/exec.c
index 48c448afcbb7..d771d48fee9a 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1074,6 +1074,7 @@ static int de_thread(struct task_struct *tsk)
 static int unshare_sighand(struct task_struct *me)
 {
 	struct sighand_struct *oldsighand = me->sighand;
+	struct wait_locks wl = { };
 
 	if (refcount_read(&oldsighand->count) != 1) {
 		struct sighand_struct *newsighand;
@@ -1088,11 +1089,14 @@ static int unshare_sighand(struct task_struct *me)
 		refcount_set(&newsighand->count, 1);
 
 		write_lock_irq(&tasklist_lock);
+		/* a waiter takes the siglock of a child or a tracee */
+		wait_lock_task(&wl, me);
 		spin_lock(&oldsighand->siglock);
 		memcpy(newsighand->action, oldsighand->action,
 		       sizeof(newsighand->action));
 		rcu_assign_pointer(me->sighand, newsighand);
 		spin_unlock(&oldsighand->siglock);
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 
 		__cleanup_sighand(oldsighand);
-- 
2.55.0

