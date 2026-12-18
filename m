Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552435;
	b=Dou5Y7Q1RO5P4kpZHJoXJ7IC+S93i7BhMazKUMRDl4eK1WnN7sUf9jgXLISywWb7iHW9
	 DLTGqfkfqe0MVE7LRRxz0wRfcXHpAabr2/n87bViJUVSbpsspx7F/+/uoF61Kiy/ijbX5
	 OcdOltFCO4hj0o3miDuUV+tmwN3HD1XbSA9/c+XldjaJlsY/TRV2eVMQlO0Yb7NwfrTxJ
	 y06z8+39fF3pjMGKbFgN3efOnJVkLOraqcapia49OB+XUkGJR6udZe1whHh1cEPWkY4Cc
	 /5hCP4gmqGyMTk7wIM6tOv0lqSaylQDfz3IOopRBwm9ju/dsbtq4JHtT3VNKMMJkHXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552435;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rs9bMVMNk9xhCUZxLJF7kAeyxz28A+VXq/gcE1vFitk=;
	b=Wtj8p/0yAgSzJyBgViJY8CLw6VUDquytAPWvJOsDn/YhQ28gq+UaPFsDDtglsAU0KLG0
	 QC6QyR5I3opEi00ZBWbQeC8VhUNWMj7zn34DbFLY/U7V9kCFgBD+o7hkWYF5k5a4D1Caz
	 1Tk+D7ClTq5hXL+3cW19YT+YsiVy2X/4QAL/uVh3C8/ZBQ/gulEp4165Jwe+hA15ffpu2
	 BQT4TTdHMli/MejnO7Gru2q/UAkAK9Yhxo4kwfuhQhVUREX7DeEICndLZ6B2f+yHY623w
	 RswdVJDYjlxZZCkJv3znnnHevoPLwQ5ge7QLVumDBHYRHaxC1KIdGziFnwTjX4ck/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ksJHrEzG;
	arc=none smtp.remote-ip=95.215.58.116
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4166606A323
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 00:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4166606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ksJHrEzG
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AL+ULi4ocgLuZpg9Mw3FYF5rPiCpzf9v/5UFqsYJzVk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797552431; v=1; x=1798157231;
 b=ksJHrEzGZ4OKjjHKO/BwnThwjsVLdEKGhcTnKl4WrHAcGsRqMxvaiUEv2qQ6UosedUwiR0rP
 D59d+mNVJpw6mIMmONxpLmK9yGI6cMl5UhWkWfM4iqGxymkYlhtt3lcbkXdXLB2gymlhN1Be81V
 45sIO3iPkMVRcmS+Fbvd5ZY8=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 29cb0b01f07eec9f;
	Fri, 18 Dec 2026 00:07:11 +0000
X-Mizu-Trace-ID: 29cb0b01f07eec9f
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: brauner@kernel.org,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-fsdevel@vger.kernel.org
Cc: jack@suse.cz,
	linux-kernel@vger.kernel.org,
	avagin@google.com,
	adobriyan@gmail.com,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com,
	Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] seq_file: hoist the buffer pointer out of the seq_put_hex_ll() loop
Date: Thu, 17 Dec 2026 16:06:58 -0800
Message-ID: <20261218000658.573422-1-usama.arif@linux.dev>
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

seq_put_hex_ll() stores each digit through m->buf[m->count + i]. The
store may alias m->buf and m->count, so the compiler reloads both for
every digit. That is cheap on its own, but arm64 CPUs affected by
Spectre-v4 run the kernel with speculative store bypass disabled, so a
load cannot pass an older store whose address is still unknown. Each
store address comes from the reloads, so every digit has to wait for
the previous one and the loop runs serially.

Compute the destination once and write through it. The output does
not change.

seq_put_hex_ll() prints the addresses in /proc/PID/maps and smaps and
the Cap* lines in /proc/PID/status. Time per call or read on a
Neoverse-V2 host with the default mitigations, and in a KVM guest on
AMD Zen 5 with spec_rstack_overflow=off:

                                      before     after   change
  Neoverse-V2
    seq_put_hex_ll(), 16 digits      51.3 ns   10.0 ns   -80.5%
    read /proc/self/maps, 514 VMAs  106.6 us   64.8 us   -39.2%
    read /proc/self/status           4207 ns   4043 ns    -3.9%
  AMD Zen 5
    seq_put_hex_ll(), 16 digits      9.95 ns   9.50 ns    -4.5%

On Zen 5 the gain varies between 3% and 5% with code alignment and is
too small to show in a status read.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/seq_file.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/seq_file.c b/fs/seq_file.c
index 456c78719fd063..f1f29f25ac19a2 100644
--- a/fs/seq_file.c
+++ b/fs/seq_file.c
@@ -743,6 +743,7 @@ void seq_put_hex_ll(struct seq_file *m, const char *delimiter,
 				unsigned long long v, unsigned int width)
 {
 	unsigned int len;
+	char *p;
 	int i;
 
 	if (delimiter && delimiter[0]) {
@@ -766,8 +767,9 @@ void seq_put_hex_ll(struct seq_file *m, const char *delimiter,
 		return;
 	}
 
+	p = m->buf + m->count;
 	for (i = len - 1; i >= 0; i--) {
-		m->buf[m->count + i] = hex_asc[0xf & v];
+		p[i] = hex_asc[0xf & v];
 		v = v >> 4;
 	}
 	m->count += len;
-- 
2.53.1-Meta

