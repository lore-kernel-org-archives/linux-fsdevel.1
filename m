Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854313;
	b=njogvNAPRF1cF3CU5k4R6bn9hbhkkomWGngf3MTzE3s3i234+tIpVRqMxUXNxeWOhRd8
	 WSwMstBpVroTWNy+TjHwj6SzNCWU4IqZtbVJ29kaamKdPKXPmBTHlZKPavKWNPclOOb2p
	 jyUaB9/BbGkK/pMaD98KpLkQvnV7sCkl5AsfRDtD63LMNhYySGupTN9lP4ONICmrPJ4u5
	 YK5d2TmEh1Jj5+aIRzKwU40x7FJ7N/GakYCmSvqS/KwpvOojDKQ8KsEjO9Yl4rZg9UiXU
	 1jv5LuaJRIOD5za6uyC4W4NybRUPlTpp4Zq7tSH+zyMcvUDnHoEQrcH0CnshsMwtP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8cdoH6DPvJMkGd2c2ofLupzFDQ8ByCbxoea3MWwWlk=;
	b=FieXOaGhef3IkA7idc0YU9xLhkOdI/ZkA5GBDcmXljC05rX/Pe82Hl9hkIdjRx/hgKtw
	 vBLZ+FGnabLLctuxPTBLvzdPZeoEYE9KSJoS91BqWLK7OZRDOBM5EH2bkHn6x5i4zk4lb
	 3zbveEp6HmeCgn957qhRcT9x7ZJIWMQLLmbM6tivH4ooZUfUP3mckjnWzHd7U7fYVodj+
	 K9t6iNLke8zM8cyJIUooerD0rrQSNXp20V2E/uz54srxmG1/FSlo14mRR6lN2Duu3RHER
	 /RqlN5QLQeyejId7d3Dn5A76AxlIX+pGZdSEfz3K0n9nBFZW3j7UKfBCeu2y83XYUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+N2AYIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9BEAC606A31A;
	Wed,  9 Dec 2026 22:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+N2AYIl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A7E241F0092B;
	Wed,  9 Dec 2026 22:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854313;
	bh=a8cdoH6DPvJMkGd2c2ofLupzFDQ8ByCbxoea3MWwWlk=;
	h=From:To:Cc:Subject:Date;
	b=P+N2AYIlRC0ZBZQ3Di3THVWYnfoz6Qfl0TQ9F4xmsAE9NS14l1gjvjcFN0GsoJJUW
	 u+y5gFHXiwXsaC+3pDEClK0SDRBPu9c8l7R7AKd6AbGJdaQ0Nodd8434ZUWzaNGhq3
	 4xG/eU0FbhojMyWZv2OXnTVbbn7s2Eei0tBstOujfkOlLDtkbFONNmASVOV3go1xh2
	 frRFOsweXeVW5Adf1fRfqNZ5fi+/dcBT9KhN4gnVJJWeq3NT+zC3LGA7d0CfoHUOvb
	 p2XvQrdYnjjL7UiLewbO78MS5c/iDfFeUSzzrdgJF6jkOpcH3ZmijHEo/8dOXxwRYR
	 Mo9ytbkEOJbWg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andy Lutomirski <luto@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar initialization
Date: Thu, 10 Dec 2026 00:11:45 +0200
Message-ID: <20261209221145.1259129-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Concurrent time threads can see frozen_offsets before vvar_page is
published. Synchronize the froze_offset update with smp_load_acquire()
and smp_store_release().

Cc: Andrei Vagin <avagin@gmail.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
Cc: Dmitry Safonov <0x7f454c46@gmail.com>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: stable@vger.kernel.org # v5.10+
Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
I found this while working on multi-threaded stategraph driven randomized
and artificial container runs for runfd's kselftests. There was no failing
case but out of interest I recorded syscall graphs, and was skimming the
functions around the near proximity of CLONE_INTO_RUNFD, and spotted
this.

It's alien code to me i.e., false positive risk is high. I merely
putting this out as "just in case". Be free to nack.
 kernel/time/namespace_vdso.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..a61e5cb63e41 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns == &init_time_ns)
 		return;

-	/* Fast-path, taken by every task in namespace except the first. */
-	if (likely(ns->frozen_offsets))
+	/* Pairs with the release store below. */
+	if (likely(smp_load_acquire(&ns->frozen_offsets)))
 		return;

 	guard(mutex)(&timens_offset_lock);
@@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns->frozen_offsets)
 		return;

-	ns->frozen_offsets = true;
 	vdata = page_address(ns->vvar_page);
 	vc = vdata->clock_data;

@@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
 		for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
 			timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
 	}
+
+	/* Publish the initialized vvar page to fast-path readers. */
+	smp_store_release(&ns->frozen_offsets, true);
 }

 /*
--
2.47.3

