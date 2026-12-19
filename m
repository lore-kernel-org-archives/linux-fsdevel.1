Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698421;
	b=IlsgECZ3cojNNjAXi43rnos7Y1dnUfCx+4LJoSywn60BIgeZhZncPxuZJaozzI4R6gV6
	 6wQacVEHRIarNFcwY/PyJ8+bfcaxtQiSvPRKslJ65EQfJQL/1e3zvs8vd4d87uM08vzqL
	 XWYXsJxoWf8+zYKh7RkiG8/UXvrh4seczeN169T1xjwX8ytlLYdtjJA9eV1foXcu1/aMm
	 eMtmE9x3gC4J1qWMvay41LfkmHg55R58OEnhF7e02yN5pJcjc613Y/AGSLyTOBPdGfsaJ
	 6oQPijAqx4+nCKHl2c5qpZD6Tahpjnc1PEW5ANLvTBj8hyYZ+Gh5Qnr5VLmUicLHVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
	b=5GnWb7gjcXcALm6gATGZRA974fHNp/4LMkHyRXfHiM2kVpx9uYyYpa/Dk88L2FhjerCX
	 KWurxjGtYHz+i1JYrJrwILvYqNkhqmtzjXa21WXtytaOTO6Izoi+OA8RTTC5iaeuc+hgK
	 dcc5nuFujP686lCCOFSiKf/bfO9r/wQwuDUVIXN7QHxjILpgzCot0E/KUHesp35zV67Px
	 SnzqVSRG3aQ+dJ6hJpMhinM5HjIERMN0hsYPDVjg1kobaXXPynHN+fxpJpIAUgn2mrbUY
	 lU9e1NZR8t/8a5sxLLhedEemv6sg8WALvLCcsnfFGiHSRNmGHlvZyLcExuc0NAR66JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9B606A68B
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F9B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1522454a12.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698420; x=1798303220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=HenkkhvRAWb6S/GsogKRHnPsxCrkWNGTb1KyfG1Yxxp6Gmhh6D8rHL8+iAY20i/41P
         1gZrJ4xeFo+hQE1AkLTE96jIvHHXhcVo02wkEMHpYR+sUSRKf+wc+kBHsyrvZgBFrKb9
         3SOsmyFQJAtrzvYzqe6sfmrslBZ1EnxaLTZazsh/kAFIQzPf8WjXXh7W+yoiGOgkVKAe
         7kOLA+SWzPFFM8uZztkUr8cAPJUE3R0IQ9fdqfAuOmdNcH0VshLMAo1yrDlAiv8zqDUq
         nKXGnkUGX5GBVnqKZRTeCn7OQfFwNssR8VJlDN74unhox6ppqhwt6hLCCn2je2xarDB4
         Xpww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698420; x=1798303220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=QGzCov5t70pJMen9O4NmrnBJjlL/+sFPqXpKKg3GruC40ao0qMeoWJOwYaM1Mw4BI1
         ygA6sN4aM+c2nUCJX3Py3N7hgEPcS6W8KmisE6tyzAK0jeIM4G7iLchJJRcrAXshbkBR
         oMrx2qG7Vg7cjmND7qvm50G7EjY0M5qR/rXhfaIu0xQYqXdbrH7n+MML2/gj1oYxQ2Kc
         jRXbwMoxrlHlHXaTdDp4BXAYlnBjrxeFG08pu7Rqi+nRqT1wBhPIyZTqlTVSU7yp5OTR
         dtK77EHx2yp0qO8cQjZfIavbTyVZBgM+xr2DAyUHo7rdhaqzOXEF3xM/sXoqbXOM9tB+
         qrOg==
X-Forwarded-Encrypted: i=1; AL+hErGRRDte3Ugu/RxAn0F8R3TqTE8OR8wHkrc4/fY058z2zOZq97oM8Oil+iCVvPJVIcnMKW7/I3nVLVpP56Qe@vger.kernel.org
X-Gm-Message-State: AB4q+uFG8UzX9eFX1KPzuaXwlGulTidj24e799AGKqjcpfIfDMk2uFqU
	N2abkquh11k4jIaqaq2YnLsxZlf+sCOW9xBtL9hkyLqHnMdEzNC4gJ5I
X-Gm-Gg: AZFdTZcXRgWQ7C2rqrOjwcIki3HmlKJolyzIof5covUxM/3V8Mtmwm8xOyrrvPHqxNB
	Wr6XXz4a6EertINxHomadrCX0spa0Xf4puDOUwOuInPbxHB11Vgn1T//P04YTXZ9lvCuWwICiUK
	LTGmlFPJb0mh9/32xMoyZVkmTQUT/1aok22fqZispw+STUau1QUSe46m2cZXiBXxi3jLzDnmIJt
	pSSOMK7A3lbgLpVBd9cIqX5hf2Yqqn8nICk9HtEV/0Thch+9rtTUDxLaeYZKlcG7oghQ5Hc/Smq
	5VMlpB9QK14qU+OpFC5IVUkCC9CgqQWns3Y5+iUXVPAcM0gtDDo6veBDy5N4NlnOuqFlsYP4WaB
	l7mAVcsnBfSyGVKtST/sBbWKw3yHDJ9kAsXkEnEPZf8BC1krnAT9gFtMfQfVa6yEk8gjQRhchCW
	undQqgOsggJiCAdX2UjxJS8+p6LH6yRQhaubmzHI0MZofLt/iJ5VMAWcfGaNw0L6ygdwccmoMcB
	+jkQKfxh2zYy0y/770moJJ00Hmjjvte2nMPJImMjqCPSyp6MJ8/p4Xb1a5x8oop+o+o5wUMBqZK
	AcVdB6oSGBAKIVNSSiUami0oxMYYnHwoplz4m6Cd75ivIZ5olI6JC2zahRuci4kv1zp5q0E6wrI
	=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr2126040637.42.1797698420259;
        Sat, 19 Dec 2026 08:40:20 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:19 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:11 +0800
Message-ID: <b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697006.git.zong.carry@gmail.com>
References: <cover.1797697006.git.zong.carry@gmail.com>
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

struct afs_operation stores nr_iterations as a 16-bit short initialized
to -1 and incremented on every call to afs_select_fileserver().  The
function tests (op->nr_iterations == 0) to detect the initial call and
jump directly to start:, which asserts ASSERTCMP(op->estate, ==, NULL).

When fileservers continuously reply VBUSY / VOFFLINE / VRESTARTING /
VSALVAGE, afs_select_fileserver() retries without an upper iteration
limit.  After 65,536 attempts op->nr_iterations wraps back to 0 while
op->estate is still non-NULL, skipping restart_from_beginning: and
hitting BUG() at start:.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y) against a 13-server volume returning VBUSY:

  AFS: Assertion failed
  0xff11000105cb0a80 == 0x0 is false
  kernel BUG at fs/afs/rotate.c:491!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:afs_select_fileserver+0x2eba/0x7050
  Call Trace:
   afs_wait_for_operation+0x131/0xbd0
   afs_fetch_status+0x18a/0x3e0
   afs_validate+0x411/0xff0
   afs_d_revalidate+0x21c/0xea0

Detect the initial call by checking !op->server_list instead of
op->nr_iterations == 0, and widen op->nr_iterations (along with the
afs_rotate tracepoint field) to unsigned int.

Compile-tested on afs-fixes (d748d741920f) with KASAN and -Werror; the
fix itself was not runtime-tested.

Fixes: 075171fd22be ("afs: Use op->nr_iterations=-1 to indicate to begin fileserver iteration")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 2 +-
 include/trace/events/afs.h | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 330654ed16ec..e73607418fcd 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -942,7 +942,7 @@ struct afs_operation {
 	s32			call_abort_code; /* Abort code from single call */
 	short			call_error;	/* Error from single call */
 	short			server_index;	/* Current server */
-	short			nr_iterations;	/* Number of server iterations */
+	unsigned int		nr_iterations;	/* Number of server iterations */
 	signed char		addr_index;	/* Current address */
 	bool			call_responded;	/* T if the current address responded */
 
diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 490b433e4395..32c8fd1568c5 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -173,7 +173,7 @@ bool afs_select_fileserver(struct afs_operation *op)
 		return false;
 	}
 
-	if (op->nr_iterations == 0)
+	if (!op->server_list)
 		goto start;
 
 	WRITE_ONCE(op->estate->addresses->addrs[op->addr_index].last_error, error);
diff --git a/include/trace/events/afs.h b/include/trace/events/afs.h
index 1b3c48b5591d..d01245729612 100644
--- a/include/trace/events/afs.h
+++ b/include/trace/events/afs.h
@@ -1743,7 +1743,7 @@ TRACE_EVENT(afs_rotate,
 		    __field(unsigned int,		op)
 		    __field(unsigned int,		flags)
 		    __field(unsigned int,		extra)
-		    __field(unsigned short,		iteration)
+		    __field(unsigned int,		iteration)
 		    __field(short,			server_index)
 		    __field(short,			addr_index)
 		    __field(enum afs_rotate_trace,	reason)
-- 
2.49.0

