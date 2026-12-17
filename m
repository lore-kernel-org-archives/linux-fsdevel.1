Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533214;
	b=3iNJGnyLCi4gDiI3HOF6czJ+2hA12ZFttwds+3Zc6ruD3ZF/9nP+Zi65xfmXr8Tnr3tI
	 9ln4bpQt10yX4RHcEHGQfITFfEVXbgf2JobRHiiVJUjZUtTA/138BpNy9F+XUB6XdFhJh
	 hfNdP3zpEtheW1OXgKNxeLzTLrzr4JSX3xhzOtIJq/EfnCg1n8RFfVmNR5lli6VAdOGbf
	 EPChuTDQCG1VWpe8/rrrCpcHMyVsH3L6Pw3xbopb1m4oOvo5Ltynd2xvbquTUqZ7P8Wrn
	 YYENg63fv+4xjURo4p8fFR3YbCUnBNmQf/Z8Fh0aU5SY1ufPs+IAsIr6If5Q7MAeBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533214;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+lrQ2R/4ZJKFYOGjoNCPpxzU/3u1BZOnx8ssiUoJhBk=;
	b=pvZFvrD++CMpbS5g9Kz6TF8wylU6AByd9Wpt664xDABuSQSLNsk4tqC/LmqsBPS2MQZN
	 irK9EqHYX+CxO4B1oRTpxujRhdfoeMZJTEatib6TG4Pe4T77Ok7HOJPatsxZaKWOxP98p
	 Lih2uac6FqRJIpIFhOFhZzkAGocV8Oydqihr5xvhBTWihsrrQi/qGYNiYmvvFvuhztsBA
	 7KrgElOY8C0BrmLnxkk+R8qlWSvgwZ4OPqWVOdk0NDJTJrtmQmnUAkvg4UA6DN7c4Y0+3
	 esWwP1FPsjDmbhUUh3oJ+baLgnaS6y44HDdKzEz1SVY28qYQWVTOlyM2pGgTNveI8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VKdknx56;
	arc=none smtp.remote-ip=91.218.175.233
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947EB606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VKdknx56
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WtdI/soOKmrULmcaxczciPnP1mywnDHXnImWG4SfABs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797533210; v=1; x=1798138010;
 b=VKdknx56qTxc1v7hY6rWCde9PrVHgrLfIQlwj69H0K/vJtrylu6ryuQMYhLWiPeDjUpo+m/B
 5RcY0aVNb6etGoe9lJr6RnL0Ey8FxbUSgm6nMWOb18WHnF+u+FcsO5SzW/7ssbaUu8xwKvFn98M
 9zKYLZUnL4hQVR/jPHonBX4c=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id c0f7df16ab70121e;
	Thu, 17 Dec 2026 18:46:50 +0000
X-Mizu-Trace-ID: c0f7df16ab70121e
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: brauner@kernel.org,
	oleg@redhat.com,
	adobriyan@gmail.com,
	avagin@google.com,
	linux@rasmusvillemoes.dk,
	jannh@google.com,
	jaime.saguillo@gmail.com,
	rdunlap@infradead.org,
	alexjlzheng@tencent.com,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com,
	Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] proc: print signal masks a word at a time
Date: Thu, 17 Dec 2026 10:46:46 -0800
Message-ID: <20261217184647.3297903-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

render_sigset_t() prints a signal mask one hex digit at a time: it
tests four signals with sigismember(), assembles the nibble and calls
seq_putc() for it. On 64-bit, the five masks in /proc/PID/status cost
320 bit tests and 80 seq_putc() calls per read, and ps, pgrep and
friends read that file for every task in the system.

That is unnecessary. Each sigset_t word already holds its signals in
output order, with signal 1 in bit 0 of sig[0], and on every
architecture _NSIG is _NSIG_WORDS words of _NSIG_BPW == BITS_PER_LONG
bits. So print the words from high to low with seq_put_hex_ll(),
zero-padded to _NSIG_BPW / 4 digits, like render_cap_t() already does.
The output does not change. The "sigmask" line in signalfd fdinfo
uses the same helper.

On AMD Zen 5 this makes reading /proc/PID/status about 7% faster in
a KVM guest. With the SRSO "Safe RET" mitigation, the default on Zen 3
and Zen 4, every return is expensive and the gain grows to about 13%.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/proc/array.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/fs/proc/array.c b/fs/proc/array.c
index f6f75d206762ac..c56208061f82f1 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -55,7 +55,6 @@
 
 #include <linux/types.h>
 #include <linux/errno.h>
-#include <linux/hex.h>
 #include <linux/time.h>
 #include <linux/time_namespace.h>
 #include <linux/kernel.h>
@@ -229,19 +228,8 @@ void render_sigset_t(struct seq_file *m, const char *header,
 	int i;
 
 	seq_puts(m, header);
-
-	i = _NSIG;
-	do {
-		int x = 0;
-
-		i -= 4;
-		if (sigismember(set, i+1)) x |= 1;
-		if (sigismember(set, i+2)) x |= 2;
-		if (sigismember(set, i+3)) x |= 4;
-		if (sigismember(set, i+4)) x |= 8;
-		seq_putc(m, hex_asc[x]);
-	} while (i >= 4);
-
+	for (i = _NSIG_WORDS - 1; i >= 0; i--)
+		seq_put_hex_ll(m, NULL, set->sig[i], _NSIG_BPW / 4);
 	seq_putc(m, '\n');
 }
 
-- 
2.53.1-Meta

