Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797984995;
	b=hz+CdbdIm5OxqIVEjMji9/UW++x5HA+LNGdmXAROFt9LwaxDqVsWutQT/5W/obVNxqKa
	 AFrdpo/UhR7zHnisnVMCVa9twJXCE76qihkowohc2Yjj/4I1f5FAdG+hrW7orxwhfwWwK
	 DHoU6+C/CxF2aVEP3L6lem1ur3tZZGI6rXwaJItGY7t0jThf1EBvBXNQt6dnavKgFte+Y
	 JVE8G7hye0zdDIwA2IoUAN8rytEockhWDCOJmXrC/hTDWoSuCGwFBhveIXNhbFaICWTuh
	 1aq+N23zXvx4+fSJrrmsb78PTrUMNq75MMmxMQU/I2BwS9prQ62cAW3mt2e8Yr1EQ7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984995;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=Us/V7vOqz+7cGUImr9/Gf7Um6K9Q8iCbm/8c/rSntbU=;
	b=pTqewRivBB01xSRd6GNO91jSJXkkIhLwKfp1CO95DLmijER/Lixr3lWZu1HWCi6PgWFn
	 1K/Z9TC8bYFpYB0B+1ZMLPu1Lq8nHyig+Tmi4BufzXEoc7IN0zA9EButCh4XnLn3oclw4
	 WAzQg/bt/9Bo+0/KIlSUac9FsrwJrr/L0C3CC7Sk+G1X8zgZni3v1+ZbneFHlReTF6vQY
	 qwyYKQYwR8VPsZp39m/RjrsZed3coF5f9JPQvouvsaTIHCfhv2LK+yWvO0F/DFlzOGRFM
	 WyCEH4GTvVy9ynSfrr0EbxhUniskg6gGRAUwFsFRO1ksStwKFkQ3loU8L+x7ZuLZjbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=biBhiEX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E23A606A31A;
	Wed, 23 Dec 2026 00:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E23A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=biBhiEX0
ARC-Seal: i=1; a=rsa-sha256; t=1797984990; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Dqd4ugFKx7Ayv+uE6KZs95b681uevkdWhnkna25vNxvb7S5DqcVzI4MSMHL3w3mYLFPtVbpjBpBSXqh0bfqJcUqIHoEudTP4qMXflt0oPa7PEdNeerDbket94pO7CdBXas/QAHHsP2rudrP+eTr9nOaxWwCLoNvWznVDga0dU2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797984990; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Us/V7vOqz+7cGUImr9/Gf7Um6K9Q8iCbm/8c/rSntbU=; 
	b=hDDSgHPKFZ1Hp0GNgb7fCOxnUWxDVbzHaipOmSRic8NbgxhsIibq002nq0RgPDEyhnwS/TzmESyuy5QNfbWquQxvT/DKK/hyckIFMuE64JCXVdArmrccH+a8xKnT9hAjq8MNW/alA7XDB+8Gl8SAzx6jOb0dj29s1YgIwmNlzL0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=biBhiEX0ioZ7GTPvAzAhyY+xRzpZnHFLsuolaSFz+09IWpTEZOFdw69LiyuOYgBq0/CeMfh4Xe09bI8dAiQwLgihZALkzla1NG/4racrKtaxwBp+xlpCuFvQXZIHaU6MUESx75fWKP3uQKWyaqQiPodvwDEfOTC24wP/w8XPyrI=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=Us/V7vOqz+7cGUImr9/Gf7Um6K9Q8iCbm/8c/rSntbU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797984989434430.4678518322469;
	Tue, 22 Dec 2026 16:16:29 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Christian Brauner <brauner@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>
Subject: [PATCH] selftests/coredump: Use small stacks for the threads that crash
Date: Tue, 22 Dec 2026 16:16:03 -0800
Message-ID: <20261223001603.730761-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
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
X-ZohoMailClient: External

crashing_child() and crashing_child_thread() start 128 threads with the
default stack size, usually 8 MB. A socket gets the holes of the stacks as
zeros, so each coredump has more than 1 GB.

This makes the tests slow, and socket_coredump_signal_sigsegv and
socket_coredump_thread fail with ENOSPC if the machine has 2 GB of memory,
because they write the coredump to tmpfs.

Use stacks of 256 KB. In a VM with KASAN, coredump_socket_test takes 1 s
instead of 12 s, and coredump_socket_protocol_test 5 s instead of 42 s.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 .../coredump/coredump_test_helpers.c          | 23 ++++++++++++++-----
 .../coredump/coredump_test_helpers.h          |  1 +
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/coredump/coredump_test_helpers.c b/tools/testing/selftests/coredump/coredump_test_helpers.c
index 85bf5cdf4c4a..ad26d658e8fa 100644
--- a/tools/testing/selftests/coredump/coredump_test_helpers.c
+++ b/tools/testing/selftests/coredump/coredump_test_helpers.c
@@ -54,16 +54,29 @@ void *do_nothing(void *arg)
 	return NULL;
 }
 
-void crashing_child(void)
+static void spawn_threads(void)
 {
+	pthread_attr_t attr;
 	pthread_t thread;
 	int i;
 
+	/*
+	 * The default stack size of 8 MB is quite large when spawning a ton of
+	 * threads. Use a smaller value.
+	 */
+	pthread_attr_init(&attr);
+	pthread_attr_setstacksize(&attr, THREAD_STACK_SIZE);
 	for (i = 0; i < NUM_THREAD_SPAWN; ++i)
-		pthread_create(&thread, NULL, do_nothing, NULL);
+		pthread_create(&thread, &attr, do_nothing, NULL);
+	pthread_attr_destroy(&attr);
+}
+
+void crashing_child(void)
+{
+	spawn_threads();
 
 	/* crash on purpose */
-	i = *(volatile int *)NULL;
+	(void)*(volatile int *)NULL;
 }
 
 void crashing_child_sparse(size_t size)
@@ -1273,10 +1286,8 @@ static void *crashing_thread(void *arg)
 void crashing_child_thread(void)
 {
 	pthread_t thread;
-	int i;
 
-	for (i = 0; i < NUM_THREAD_SPAWN; ++i)
-		pthread_create(&thread, NULL, do_nothing, NULL);
+	spawn_threads();
 
 	/* crash from a non-leader thread */
 	pthread_create(&thread, NULL, crashing_thread, NULL);
diff --git a/tools/testing/selftests/coredump/coredump_test_helpers.h b/tools/testing/selftests/coredump/coredump_test_helpers.h
index e7f0998347ca..c8612829c242 100644
--- a/tools/testing/selftests/coredump/coredump_test_helpers.h
+++ b/tools/testing/selftests/coredump/coredump_test_helpers.h
@@ -15,6 +15,7 @@
 #endif
 
 #define NUM_THREAD_SPAWN 128
+#define THREAD_STACK_SIZE (256 * 1024)
 
 /* Size of the mostly unpopulated mapping the sparse coredump test maps. */
 #define SPARSE_MAPPING_SIZE (256 * 1024 * 1024)

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

