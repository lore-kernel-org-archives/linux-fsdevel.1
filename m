Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452454;
	b=PRUE6jpnqr1H6YZ8cTJoStTucCNiiSYNQQejoDxbIhNedJkqFM27ST3qaviQTnOfhwSB
	 ZDG2Q2axrx7Ifk8ahdaJRvy2I3Z30s/nlGU/tBwJbfTOyUgeYHPVx7Yl5UUUSdublqpP3
	 P3cIUKJnowAXfplJ9/p86FiPINAfmoF2G6ZA8lbovtQ2VMMS8bcjSxYkTdv+CCX1rhaww
	 WTqJbxB7/tsDpA7w6zuJq4JkIdTbYvTfEoEwo5590KNlgAfc8J/s1tCcYQ7u1D8/YgY4P
	 0fTWpsvNr1wl77YYUWpM48/K4VHkLLEZxt/tf5GgfPXvZ3pAkbyrBgw+fC+DBoc4FJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qsfKIh6vOhfd1IYwLi7q0/P/qU9lrZdy6EAP0GPK+jk=;
	b=jDVSn3SFcgt95sn7G4oeoAmMhqvVPcjoxUtYHwy7k29aFRPFohH+Gf+YyjLRSq/PlanF
	 l8cCg6jRa4r+YqcWo1JHJqD2tII4ejkn8jVKOtn4R1Y49+Vd5bTQlFL0/ww6aWdAUKlvv
	 b94miqjpVOCfWvZ9dBIO0CGy5hkOIpNmJaICQAyL67moenyUoiRjNPi39S7Ey+9h7sz6S
	 mrWJpNE0EQ62izTU33mANkmCRnaiErYMDNT/vMt+p12azh3C7i4C1b1JDOYkrW1dAS8g+
	 ghp2jXplgGGfUksAPWL9HbGadyy/SWEoXhgUydQkDO1jnDQD0VF74jJhfJDp8GbsA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oy1wu20S;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YWV3kWh4;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1286606A6A9
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1286606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oy1wu20S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YWV3kWh4
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id CE531130070A
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:20:50 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:20:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452445;
	 x=1797456045; bh=qsfKIh6vOhfd1IYwLi7q0/P/qU9lrZdy6EAP0GPK+jk=; b=
	oy1wu20Sik5dO2YuCojAjifzOU18QxELo2POHUi7RNI+xE8bf+3RwIgDBVe4Wt6K
	qLMO+TieXA9hDOon430qL2TBRkJfUbHMivZ3MzGyC90Uc9ZNtqharS2tKpmt39Xb
	+qgAgr0o4SSK5NfuRHyqMlIvheF1wmluop7O2nE10/kvDjaTczlKFM9Drl0GCM1z
	ZAmbfhEld/+B+bIn4oLG0K8SE8YC1RwJzFC9eIS4rafW6SetqcmGIjoXoFjpTIkE
	fNbZsq4CR8W4wDc8EEY5aaxfJtx9muugiOp1WfhUiuPnvG4A7TlHrXXjg0gLl8g/
	vLFP6ej/3RUUjxKp2JTMiw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452445; x=
	1797456045; bh=qsfKIh6vOhfd1IYwLi7q0/P/qU9lrZdy6EAP0GPK+jk=; b=Y
	WV3kWh4FPtX++b4b+0kadTWDvxx5IlkqN7aPGDOuBqmNFGqkUWaSntFJ7JeeXZO5
	TxvuwwB8t+zUNO0PuKF1qxaWx5dnvp7EPjRARkbyM6Z8V9Gj5UmS3hjmPcIZMVAr
	FlAcuxOY3PD/ktpeoPv2RzLKO33R5aOnzTnNsXb/DIiKrC/HEi65bvvl0KbcnNHe
	opp4v7eIAQhJP5ZMAtplbPqYRDZaVhM3ubM+LEUT9m4sokV+PIrg5hYVqu8xPnid
	2G03/2IqQbSCD7/4/Eal5W3GV6IzQu4c5FGAAtSY/TKXrh++bHiyOVPcw+TezgLg
	dQMd4c6l5p4TBlTOdqvWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452445; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:jZx6Y7+CIp7ebUKZpw+MThX1fCftK281jEYVidneVgPkRcU
	Dlq6JYf+gCV61Is3V4G6Py9BuUUHObJPxrHV+VogL2gagqQuBvG8AIqqd9j3wy0H
	AR8USb9dv21wJJUcYs+xxpHYQICID9bm4KV5Rm0RxDOOyCy4u5Fkerol2k12Nblo
	2wNFbea5JDlLijdpJ8CrkTdfqo0dfAEi+6wnDvGT/LeYnohH+syQrq15NirBsA9l
	Tz8YZEpEiq6Z8fMv9knGMS1jwM7Hwu/NHr4u/oQ8GpvJZrf/uIzQZGHY8zPVyEji
	X8BmXB8JGIITbSl0MKspChWhz1Fzkt5wWgugNrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5DOQvAD89b7fZTj+6vWc9u7R3ahwfLOk/KNvKprzleE=:ONR8Oac7LCicI+tuEaINDk5dOCF0NJHnhxaGDflaDyI=;
X-ME-Sender: <xms:nfIia_OfxjUblj36Doif7B1i5g74-cxNnxtrkOnzPKVvXZ4anhoUlw>
    <xme:nfIia0xA2WINjbBq0bL0p4tJ8YMJjCs-NGnNTAuCvrvKGkPSBRa4PLbub3ElfCWAj
    DUZGV_hCNpdEUieHy5bDxDGLrqVVTMQ46xrK690D9bUhXRCfp9MvW4>
X-ME-Proxy-Cause: dmFkZTFmjcpAmmsUAR+Rf7YrBOqQf0vd1akUcoA0mE/N/iiTkPwUFeQVRYKsbUPeLZhlRq
    yv9hjuuiLnQuBsa1LWENH5AL0zuT3QEEDSkkq1W8wybawg2IJDqRuvhZUodc/SnaDrVMO0
    ggKo5IK47JbZEEHI8zW8rAhATw6HeDYmNCCQSIULGQtieuzXeDhBnD20+2srtja7dJUyTX
    zJv5njYvsstLFTeqvOhhAiGDwhGt069pJvEwZLkYnM8GJFQkAEr2N46LSfKwR23Ou7RsZ3
    mlSPli2Y4HqUBxEV+wHdPCwCl6Yar1djkGB1ItRG8emcRcL/aSihvDQCbE3CNWLahQ59If
    l6QUHn+qemO8+ifEKPbsJXv9G9AZwQGdpB0FJbyM4tndsge+lmtFnnaAn7uZcxrKr+KcBc
    o/Od2m2cjkGUidiMgP/+Vb80ahO4iAbRf8QIAIP68PAEqWm4a/lrFMcyFygI6EnYxhELMp
    J9lQwiJfC6tlqinDeS+skdy5koWY+tMjX//+QCOL9r8Rz10TKZ4iwALP6Jo9PaNeIUZ6EY
    brN9XmiBgRksipRr8+IcUQ0Gz9xjVT11R1ud65R4+NrM7cjZMNJ9sak53MJBvvNdncQvTB
    nPcsfXo/T20HBbJxdo5f1X9DKAp4p1TtYLGwYduZu+0MWBoEu1sjTsp59q4w
X-ME-Proxy: <xmx:nfIia2bwIpKagHDrTxfq5rIUx7unfCZubdDJkPkLeanb2uz_iknZbw>
    <xmx:nfIia0weI83SKXk2KQIXyeKHvQqyy07xOPlmLTo3Exbkna1nLwiroQ>
    <xmx:nfIia6U07ecWJKyM67GlvHAc6OYSAX8Ru85otPLldCXjT_SUh8rDeg>
    <xmx:nfIiawbw0u4LeMUP-W0gtPPy0Dc-su5Mpbzj6Ku5DucPpCkHpWVVXA>
    <xmx:nfIia6dIANa8PEGMjsh_Z5u4BcNGqIaJvPdU0do1alts43La1HNHE-IX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8EB39B6006F; Wed, 16 Dec 2026 15:20:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:25 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 01/15] cred: add a cookie for the process
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

F_OFD_ADD_SEALS needs to know if it was the current process that opened a
file.  f_cred has the credentials that it was opened with, but they don't
say which process they're from.

struct cred already has the keyring of the process, so add a cookie to it
too.  fork() sets a new one, and threads, execve() and everything that
changes the credentials keep it.  So open() doesn't have to do anything,
and struct file doesn't have to grow for this.

struct cred grows from 184 to 192 bytes, but that's what the slab already
uses for each of them.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 include/linux/cred.h         | 1 +
 kernel/cred.c                | 8 ++++++++
 security/keys/process_keys.c | 1 +
 3 files changed, 10 insertions(+)

diff --git a/include/linux/cred.h b/include/linux/cred.h
index 7fb1663a5fc68..a2c01418b0433 100644
--- a/include/linux/cred.h
+++ b/include/linux/cred.h
@@ -143,6 +143,7 @@ struct cred {
 	struct user_namespace *user_ns; /* user_ns the caps and keyrings are relative to. */
 	struct ucounts *ucounts;
 	struct group_info *group_info;	/* supplementary groups for euid/fsgid */
+	u64		process_cookie;	/* which process it's for, never reused */
 	/* RCU deletion */
 	union {
 		int non_rcu;			/* Can we skip RCU deletion? */
diff --git a/kernel/cred.c b/kernel/cred.c
index 5e10e0bdd11e9..90b676084befc 100644
--- a/kernel/cred.c
+++ b/kernel/cred.c
@@ -8,6 +8,7 @@
 #define pr_fmt(fmt) "CRED: " fmt
 
 #include <linux/export.h>
+#include <linux/cookie.h>
 #include <linux/cred.h>
 #include <linux/slab.h>
 #include <linux/sched.h>
@@ -252,6 +253,8 @@ struct cred *prepare_exec_creds(void)
 	return new;
 }
 
+DEFINE_COOKIE(process_cookie);
+
 /*
  * Copy credentials for the new process created by fork()
  *
@@ -316,6 +319,11 @@ int copy_creds(struct task_struct *p, u64 clone_flags)
 	}
 #endif
 
+	if (!(clone_flags & CLONE_THREAD)) {
+		guard(preempt)();
+		new->process_cookie = gen_cookie_next(&process_cookie);
+	}
+
 	p->cred = p->real_cred = get_cred(new);
 	inc_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
 	get_cred_namespaces(p);
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d47ca..f4652c6bc8dcf 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -999,6 +999,7 @@ void key_change_session_keyring(struct callback_head *twork)
 	new->ucounts	= old->ucounts;
 	new->user_ns	= get_user_ns(old->user_ns);
 	new->group_info	= get_group_info(old->group_info);
+	new->process_cookie	= old->process_cookie;
 
 	new->securebits	= old->securebits;
 	new->cap_inheritable	= old->cap_inheritable;

