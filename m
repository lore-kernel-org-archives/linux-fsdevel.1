Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972798;
	b=NursGYH8hs7kXsOIyccVj8eNRpYD9SipLWNrV+8hJ8rSf6jFT3DxLdsgC736ITZ6K8Iw
	 CDLBNXvP5dSmx+JBPDFyaoEGwsHCjeX2HJAieK+Z0TBoWYYhqMbr5XjrJWAaHyo8JAZ8q
	 ytOdH4qNIg8OD/T+puGslBRWF4FQnk+SfK6l+z5BZeeVHZ7RYOKI7aRIBsQp/5Mv1bUFs
	 aX3jsOq1nv2eFVKd5IyPa/IsVhbxugLYsFP2OCjZ5OQTeHu+1xawBmj1I3veWTWHUas4P
	 40bBG9ajq5ug9h7wpQSESFV3Qa5TTtbDMekAcyHI1IVzJhMZSZe9k0GCXbpEomjnR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
	b=QwyQCsqfvuFOteR0+wrwb3Jo7t4kY/J+BBZzb+hqw8tT9+h5mt0/Ga03dyvuP7cfTEkK
	 PdMSC31/IkNu+5DJtxKI52/BhtlOak1R5I0C0s2aUgo0aOPFk0SsnQEtxt6l4NvRcTbq+
	 gg1IbWFbjrnN5YDbSyVlMz6bL6Bqhj8rO/GH7DaRjJUCL47oWRnc0EnUOi1PpvrDm+uI5
	 PLQjjozn0YXtfR+sKuBVPeKlYuYpUDhfWSw2ce9qyfC02mlmLRTalhgWTgyvJi+vxLi5C
	 Be5G1MnihBRpF8gyN9HarPRPx6lLWCTPD8rI/8qOHg3NzBwaDa9qTK+YHhaNYgLiP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O6MUPdNR;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F164606A6BF
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F164606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O6MUPdNR
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2775813eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972798; x=1798577598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
        b=O6MUPdNRqQLbICHO2HM0lm936j9T42yplCdmPSQZTK78y/dgcV2f57zIApgz2g1Xwm
         vxWTh7i7NppgDCkQlYUfgC6PKz0xRciFV74YjEOGyPZeblZvE4ifF/Ix0fNylcm2E2jl
         SqDvhUAJIDhSPk61yRc04VpLF9vL2OP2j/Lt0zki6a/VYO+8bDpohfUOM9d9zDOL/NeW
         TT5YNqlf0m4wywBQBTukgG+58/a3uOROtOFmQ+T/Cw4Nju6O65+gyknUi/DvbzaYjrVv
         atUi9cp8Wfgb7N/e1fMJYV11rqrnVV8Kbut0gC6gkVJqd0HeJnYuQZksDTbZKeLw31LD
         br8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972798; x=1798577598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEHB5m+LohWaxRIwZhdLLX9ZruvoAuiNDS3p+PWSz+s=;
        b=KTOQJuXsJiLMN7l1ur7lemmOhD133Zcb7AsqA3dn8YMFnfIs79FJzE9QuLq1wg48IN
         8JqpMzbC00CpW5+pwI0njXvy/AM2e+lYmb4SqCYCevoSlY8yduIRXLiNsPt/RFeoh2KW
         tLY9lROMZOcJsXP20toW+gQAhA/Qh5Hv8e6dQrKBVhclYlervM3Vdrbe+O4YQJlYGk+4
         2En5ai1jFm2a8mW9AKWzyJgYn11gpi484XhfJfl4vTSlFwuGOXQfl/U+pGaKbVGCCNS2
         QZMzUMIadPefAmALn2kEALE0WAZ9+Ns+MajQQmNqv69FSycskoXzmSWlQtjz9aJwGz9E
         Qqkg==
X-Forwarded-Encrypted: i=1; AL+hErE1MeiFkHZOGuUYjmQ3XNcCWouwfq5swLkFNNzpvxKTlnSGOh2e2kXomJ7H0cXtdcWMNsiGEgtgz7S9QApC@vger.kernel.org
X-Gm-Message-State: AB4q+uEAlAwxbfyghxGtRUP0c5cskxiC7nWkccNIH/kcZGHAi454hRxp
	EPTroP2xfHzQzAvSMUyal3TevrhyB0QU0GEiFdY6735/hBmnVhx9HjNPRRzVFeRfRcE=
X-Gm-Gg: AZFdTZe6ACLDdDXiFbvbp5D00rijP3QkukQTWokkrH45EA8V5OYww3JQvaekP0SPglb
	C8zpW+cT75YBm8XuF+KbUh8UVvypEJXWQfhXcjQ2q7F4GneMnVqVeFlw9Eh36vjGMiTduUZkbiW
	KldSOaFO6Ew3ocvtEmkl6QTph4ohHMZAfKJ7vF1Dz1BnJmVcjLbnNJz0F7dfY4jkAupRqgnxsV+
	lIdO0O308HfHGEuLocJxLTKs2pmYzYd+iWT0ezBbPXzalCUGTM3IV7kuwjmJOOdVP3xCBsUqReF
	e9IDJx1+V80l8FAlv/1aGBbE7TiX6Is3+DKZtZJbDw+XfMD0gFLjHBulJkNcltgqBv3uJzMjBkm
	i7VkR7cEf+o49WXkYJo2KvVF/0Fkee5l5v+4eJVbj50JrPqS7/LBcVcWzTwfRn815Vs/7sdVwGM
	ZFTwC6TaRJBmi7uoPD7bO0PCdkyqYqKR0K1KaL1LxrkzuotjY7ZErNcyYUbCjInW2Cg25gnB0bF
	Ub4If+hgKg2lU5lVNBr2984ttT0CGMiU/W0N9JfbubNodYozMGY2EgOvJA/Q3jzit3oa3+DxvlU
	AaWtPm3zX88ZD901dtwQe/YYPqFUzkPhr6XoOMVk9NS4WNGDFpSg03uizC+fEkF4vJ5vvkujZvO
	PvETcEXiGjFflnkzPDyQsff9w3hgzMicWCHsLmNJExKTH4BkikBmJq4pKWym3rwPWmpOlTNaChn
	t+riClCKGq4GG2IxNRIlw=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr4193858eec.22.1797972797441;
        Tue, 22 Dec 2026 12:53:17 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 05/13] exit: take ->wait_lock to reparent children
Date: Tue, 22 Dec 2026 13:44:46 -0700
Message-ID: <20261222205311.269442-6-axboe@kernel.dk>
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

When a task exits, its children are moved to the list of the task that
inherits them. Take ->wait_lock of both for that.

A tracer looks at ->real_parent of its tracee, so take ->wait_lock of
the tracer as well when that's changed. Same for a child that's a
zombie, which may be marked dead here.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index ef3360a676ea..a4542f482968 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -711,6 +711,8 @@ static void forget_original_parent(struct task_struct *father,
 					struct list_head *dead)
 {
 	struct task_struct *p, *t, *reaper;
+	struct wait_locks wl = { };
+	unsigned int nr;
 
 	if (unlikely(!list_empty(&father->ptraced)))
 		exit_ptrace(father, dead);
@@ -721,8 +723,13 @@ static void forget_original_parent(struct task_struct *father,
 		return;
 
 	reaper = find_new_reaper(father, reaper);
+	wait_lock_sig(&wl, father->signal);
+	wait_lock_sig(&wl, reaper->signal);
+	nr = wl.nr;
 	list_for_each_entry(p, &father->children, sibling) {
 		for_each_thread(p, t) {
+			/* a tracer looks at ->real_parent as well */
+			wait_lock_sig(&wl, t->parent->signal);
 			RCU_INIT_POINTER(t->real_parent, reaper);
 			BUG_ON((!t->ptrace) != (rcu_access_pointer(t->parent) == father));
 			if (likely(!t->ptrace))
@@ -731,15 +738,20 @@ static void forget_original_parent(struct task_struct *father,
 				group_send_sig_info(t->pdeath_signal,
 						    SEND_SIG_NOINFO, t,
 						    PIDTYPE_TGID);
+			wait_unlock_to(&wl, nr);
 		}
 		/*
 		 * If this is a threaded reparent there is no need to
 		 * notify anyone anything has happened.
 		 */
-		if (!same_thread_group(reaper, father))
+		if (!same_thread_group(reaper, father)) {
+			wait_lock_sig(&wl, p->parent->signal);
 			reparent_leader(father, p, dead);
+			wait_unlock_to(&wl, nr);
+		}
 	}
 	list_splice_tail_init(&father->children, &reaper->children);
+	wait_unlock(&wl);
 }
 
 /*
-- 
2.55.0

