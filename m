Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972800;
	b=QqJJHdcpOgEOnImXOPgm/hX4JJsDox3LToIB9k6pUyLkNxnwu6L9uQFHqz+MQXAmE7nZ
	 BpDXaygdg8lhqxeRwbXUxoah3g7LR/gzEh6GyGwyMgngqdFcKIFRUP1FmRvTe7tAvzdHG
	 zprIucuQXANy9mURY05LxpYchYc6UAEwYFr2e2qjK+BrDTXKf+uKL70uNZuo/kBUZmHrD
	 cwi/cWSBjv9AJlL3zxTbnuaOgXdqhodRpnVyy4ZY7aAOQgUqsoQGgFOJCbvPxt/aLnfF/
	 i3F0dwJTridV2S/MZD0RrnM1wB8mLKKX6YM3zwJRi6Qvi7k3bTeZBlZaMXpJcDczdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
	b=oi4AcQTTlJOa9opsjD1rNvIVvX3O7YmTtBjubX1A+bPnP+LNgYlMNO0F2wQXBnvzeD0U
	 DruCAHdpPsIodqJPRo8pprvH0Qud3Nqm8t2bOyebXS4Oyb1fMgAUxfYM/lQk4dFdj5ytt
	 Lzpp/H+5BWwZioWc6Rt43vEv0kFBqNx8gwRiEcNGqq5h7PqthLEWXkLDDA9IliAwLoMJh
	 26XsnR5nJijTYpthXedHTGu56uF2IPxGu01cEbP6kgbuiuGuBhn0narxoF3hlB0AEaDaQ
	 MiaVnfnEeyIlpjQEMZ0zDiqA2W0P/U/DnucL6WZPYxB33q3LCjgb86ZXE6XuCYCZ2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="VR/gNUHk";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA176606A6BF
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA176606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VR/gNUHk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2775862eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972799; x=1798577599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
        b=VR/gNUHkb9UzMGgluLmzDwXN8ZQV0YEkyNcPFV4pKJJ/lRIKcK+fAXU0ih3rgu7XJr
         7D3Z8gXWctilINbhpN5Z/TI3LFvzxQxvTC4OYTvs81MyiF428t9mqe5v/hYk87lWR6j6
         bvblhq6lk5Wl9E+6svrAIp8z17gLFqHzrYvTiYQs53AmtLwHtaDsQH2ERaLi49/w1QbK
         O0lOClCswMgJyRGilu3S2b2f3S7IivBblHxVDhDjBeZTQgaQLQKetzEy5COdldRYO5Rf
         EiNKoA8kbSh6z8WDsk8vVaYCxSiX2BeDOs5GkJIKyEBrzoaiu85zXw7A1OYGF+dGQ+hD
         hzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972799; x=1798577599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
        b=w6o50J4tZorxZf84B5MDl47mrQ1ikVS+jTRt0rYFC4/O0gjIvFpqpEuJw5dLI7nZlN
         aVj9h6aYKV6K/YD8SG2PqQeKoDOxG1JbtBnQUcy6mZcfUun1pBsgfpDNvQNFEo4pdmYa
         6A6eaxH+/a5EcttQ/MJNZaXhalf88jMdd5+k1mh52YKhNJm4M8PIv7noImxp39iw42sa
         dtO5QvTl+dDre21FDrT4DKBwdkpEK4CCWkclC0jveTuss6RMKKE4Xg0YfCQXkZYf2Gu0
         NBGx4e52bA1W5CGQuPnjcp7AfZZfzq7wdruQhnSy0gklqbFzFjUZUQIoNK8FGhbPkxXb
         X3aQ==
X-Forwarded-Encrypted: i=1; AL+hErFWQoFaC/mSeasPrtVxRp/FEBPQyCKowSO8SxftSJpPYpc1VeaH2roaq8cy0A3KZNIAY643i+yn0htnbG7Q@vger.kernel.org
X-Gm-Message-State: AB4q+uHCVFGCGfV0D6g/8OPdauNwtBbaUZXTsb5T5leH+za4ZDcbkrGD
	LTBvAJOMCbXb8zLggPtue3q/RLVdxDYsUXbFxFrshsGDzWJWP+0JrM2GfGGtCNaFaCA=
X-Gm-Gg: AZFdTZem1bgjGrnwWn1KoIRu05xsTP5YJ4+PH9O8wj8MoBAbpIcSvwuHJ/uSTqI3sNU
	lT+tRY5iT3i5WauxzqtvmS+V9REPkeyWBerBRFB0pQ8itgfY24uNrdHRVOfaJzUtCDJteDYWwgU
	VrS9XkdgYqgGCjNGE0wd+QpxIv2Pp93TYhUT4+yE/rdIsRRfQ+3iYtN9LY+RSlG8Sg7AtBWKKBQ
	6Sa342QI9rHP2hBzybIBYP384shlQxdriC4gmCAlqx+n7Sw04MWtpptPiraqPzIMTgaPUDBap1+
	HArBlDHiyQF+XtFz1VJvRZPqknmeo4PSMiOptGH1F5wVynpHYxGuouaBey7t0pyT9YfH0ty82pC
	lLis7dwgqzSmhx+cNuFAps/Rcq55yIEvVm/cuI36Zl39F7U50dEVs8OHT+9Lw7ivncdO+jRfF1z
	AzxhAj1IpswQznPjBVsNvjyKd7q7RwzJmRGLSqZjhOkquZmvHYeDhbOLJRHM6tUYbddBR92JD52
	usxGGLAQ+PZvYepV93x+x2q1mmNFkSwhOwjyUuseWrtnUhesU/0XaDv93BspVup606t+rLzuoBH
	DvSwsyouLDa+wPutLhbBSnrpy5qT2/pSo6cGA2JPHi3gUrmoJJEu/HtJVcMfUz9tBE5K64hMj+b
	ZsBEXcELzXIR3H8aPMx/qOBGkhGDtPYZEG1Ex4uPyiioR38fhY+AxTy5wYCOaaftNLXBSvT0fRy
	KtXizCkh00+NIyBmMHdCwV88HtLWOjHtFTu3hfa77B
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr4463545eec.31.1797972799085;
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 06/13] exit: take ->wait_lock to hand a zombie back to its parent
Date: Tue, 22 Dec 2026 13:44:47 -0700
Message-ID: <20261222205311.269442-7-axboe@kernel.dk>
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

A tracer that isn't the parent only reports a zombie, it's the parent
that reaps it. wait_task_zombie() unlinks the tracee and notifies the
parent for that, take ->wait_lock of both.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/exit.c b/kernel/exit.c
index a4542f482968..79181f09e61c 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -1302,7 +1302,10 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 	wo->wo_stat = status;
 
 	if (state == EXIT_TRACE) {
+		struct wait_locks wl = { };
+
 		write_lock_irq(&tasklist_lock);
+		wait_lock_task(&wl, p);
 		/* We dropped tasklist, ptracer could die and untrace */
 		ptrace_unlink(p);
 
@@ -1311,6 +1314,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		if (do_notify_parent(p, p->exit_signal))
 			state = EXIT_DEAD;
 		p->exit_state = state;
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 	}
 	if (state == EXIT_DEAD)
-- 
2.55.0

