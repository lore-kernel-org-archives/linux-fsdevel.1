Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839902;
	b=4JRsMLpOwFLAcAA4CpOIoCDdxaDrRHfrEGX8JZ2XImtbqJ3H7SYp0J3P8QNWmNd9EM7s
	 Sw2YAdlirsv/C0Yp6o+PlMkWtsStyJdxvt2jOXAIs+SuZ+fesN6N86vdOsglSgqusyACF
	 IGams50wKqLwUgruzV759H9duqZrC7ZrjuFSpnVZVFLJnmClaDiUuZarQRWkZ7VgnVD8d
	 /bYLsXPkqujeEcJ0TZ5p5f0TOtp/C7DVCoERg6Fo7PYt2BFoswqeoJ+SQ0EfQvKw0gm17
	 Ua2u5RTSJz8TRzbmmAJlgSpSbt3eccdkGaaaEj7Bb+yS6b5SRZ4Yx+uKzwL0wP7z2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839902;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nLNSMtLyzInpSZVw+AtSlB5aqpLNJRS8Ap1zyvcCDUo=;
	b=YndzBvCcDH4PxGAeQwBqCznHdSMVCs/Yj6+ok9l4sC7b1e0TS1hkLnD24PDhZxIcXc4G
	 B8eS2fa9/TL/MDBoRuIMM0pVDCg0qA/9UMBjAZu+utOp70o4VvNV6bSc7wK8KS7xYMSXm
	 3Y5YsvfZWBV/rt2sOFsjS4lZpBa5ft2ChD1UqRh8bfm9st39AKF8qn5uWuevM5xjcm3Qa
	 T8E+T63XXSb0dj7QoNwPBqgPkmE6AJC73/YyFdYMuAmtFGko+ZuZz13D4UqB9I095UIFn
	 UvA2Ae9ZpEslxjlTtostM4sGiKmzjVH0tSQ4l56PzZ6IEG1x9qgg0PzfgmK1canWvrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ufF9tk+u;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CA8606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ufF9tk+u
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=86U14wNI9by/fgigaaeRb1UK4IseQTBHNxqK/qKvRX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839899; v=1; x=1797444699;
 b=ufF9tk+uXiiYXJE+4EaI60hZpkmgAy1AQ+w/p1CELrrsYzkiNZzd7cPphjc8/Prhyopz11yN
 2urlkuKzyZp8XvftryhtCGsT+lqEoUDe/kJGZDMT0NKCEfN9knQIdMVOsqHKBEYXUJBspqq/QCH
 u7YtEbVRQxB71VgQ5A+BSvj0=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id ebf1623198679509;
	Wed, 09 Dec 2026 18:11:39 +0000
X-Mizu-Trace-ID: ebf1623198679509
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] scripts/coccinelle: add check for ctl_table context in extra1/extra2
Date: Thu, 10 Dec 2026 02:10:49 +0800
Message-Id: <ec70e8d14112e603d61928db2b0c7a8c65290f72.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Add a context mode script that reports struct ctl_table users keeping
handler context in extra1 or extra2. It reports only forms that cannot
be a range limit:

 - reads that yield a struct pointer or an index
 - writes of an identifier or of a call result
 - initializers of the form &array[i], in files that already read
   context, as an address in an initializer can also be a range limit

Reads that are passed on or stored in a void pointer, and writes of an
address, are not reported for the same reason.

Suggested-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 .../api/sysctl/sysctl_priv_context.cocci      | 117 ++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci

diff --git a/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
new file mode 100644
index 000000000000..6e3bd4dbcdde
--- /dev/null
+++ b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
@@ -0,0 +1,117 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Find struct ctl_table users that keep handler context in extra1/extra2
+/// instead of priv.  Context and range limits share these fields, so the
+/// reads and writes of one table must be converted together.
+///
+/// Only forms that cannot be a range limit are reported: reads that yield a
+/// struct pointer or an index, and writes of an identifier or a call result.
+/// Initializers are checked only in files that already read context, as an
+/// address in an initializer can also be a range limit.
+///
+// Confidence: Moderate
+// Options: --no-includes --include-headers
+// Keywords: sysctl, ctl_table, extra1, extra2, priv
+//
+// Usage: make coccicheck MODE=context COCCI=<absolute path of this script>
+
+virtual context
+
+@read_cast depends on context@
+const struct ctl_table *C;
+identifier S;
+@@
+
+(
+* (struct S *)C->extra1
+|
+* (struct S *)C->extra2
+|
+* (unsigned long)C->extra1
+|
+* (unsigned long)C->extra2
+)
+
+@read_decl depends on context@
+const struct ctl_table *C;
+identifier S, v;
+@@
+
+(
+* struct S *v = C->extra1;
+|
+* struct S *v = C->extra2;
+)
+
+@write_idx depends on context@
+expression E, i;
+identifier V !~ "^SYSCTL_";
+@@
+
+(
+* E[i].extra1 = V;
+|
+* E[i].extra2 = V;
+)
+
+@write_call depends on context@
+expression E, i;
+identifier fn;
+@@
+
+(
+* E[i].extra1 = fn(...);
+|
+* E[i].extra2 = fn(...);
+)
+
+@write_ptr depends on context@
+struct ctl_table *C;
+identifier V !~ "^SYSCTL_";
+@@
+
+(
+* C->extra1 = V;
+|
+* C->extra2 = V;
+)
+
+@write_val depends on context@
+struct ctl_table T;
+identifier V !~ "^SYSCTL_";
+@@
+
+(
+* T.extra1 = V;
+|
+* T.extra2 = V;
+)
+
+@init1 depends on read_cast || read_decl@
+identifier T;
+expression A, i;
+@@
+
+struct ctl_table T[] = {
+	...,
+	{
+		...,
+*		.extra1 = &A[i],
+		...
+	},
+	...
+};
+
+@init2 depends on read_cast || read_decl@
+identifier T;
+expression A, i;
+@@
+
+struct ctl_table T[] = {
+	...,
+	{
+		...,
+*		.extra2 = &A[i],
+		...
+	},
+	...
+};
-- 
2.25.1

