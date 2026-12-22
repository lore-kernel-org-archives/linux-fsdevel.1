Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972801;
	b=xB2hxP6KeFjFST4WMqo4YVyhhCBHrn4FqQDp0re4J5D6zSONOEEOjrnj1iL7d1BYzegw
	 zc8szVrF84UgwazrNcse7d+IoSz1lftwMxzCBTrEuJ8+HwTtK777a0xRAAj3/ShvF37Qt
	 qkqjNrlz+PFt/0w3wAKb924YlA4XJD48DpIgyW05qIdUQ3SbuAQvrogE+DFKxjlFzxrjY
	 4iIizknik7i3pLdLR2vh8b8AF/WX1HGgFLR8D6QoZT94R61Gi173Q8iRa2my0PQ9DaWN1
	 gy9wdYUiDFVg4H9i7ZpHDpMPy4rMeiWIGSbWdZETL8dO4AaY5r9RHCFwBT/CdvpI73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
	b=EoQxujl8JMX/TofUy6WalkFVMOHakF2BIK5JIQcjAZ4uFdgL7jSs8sIMmvJyexh1CM8j
	 FD2Fefh/o+LuOd9KUOj2mEYqfc/X8xRBJQ2JnlPfBIXLn6QPW9TrceXOmUd4ku45I+Vvi
	 lCthvrORAR9Ur9oCMlE3vQ48sLa6DS2nRj8qrdcvbgkjmRgMS6CKv7dNBX6A6p9D4+Zwh
	 9TvaownJR3CnQpU3dQqLKBD1Ca7iOHIAauSyjlB/OhIXour9YkXVxqa5ut2rpKAMF57FV
	 JFCLJ0X/fY2LW1qouG9kc7El0qm9JdMp3bBCpOZc8jlB0mRqOESGoOp9Vo/jusq7YnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OMZqUydB;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46E1606A68C
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46E1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OMZqUydB
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so1570940eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972800; x=1798577600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
        b=OMZqUydBXtVKyD0RrResamAh38VuIzXfsHXnxvsEpwxiUhcUHxTC13y3Jnad/8K0Az
         SLMq5MyvfwJIMs+GeYsRZUoOKUXS4UJIMnYSXocsIislvx3gZq8If3RKsEqv0PnQkb01
         QSCTdgbuHq/SaFYUaIUNHHP0umRNo4hrInzj0f1w9reD3mCEKcwv7TjZVdzKfWssmDXy
         drU6RzOKu0kdRd/6iI5fGIIGsz1cxWL7YqqXdcrY7VPvQjoItdnXgbpa/O2qDhStMwUP
         9/+CKtuB/kxiRiP3pCit8CbLlqnsdqqCHQ8foG2RTbG4BYiil0Ryn9ryM+rttD8abapl
         QlCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972800; x=1798577600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLmd2AX2HT7Sfw+EMjRXedyH0TE3zB1ytx4HhawJEiY=;
        b=amFGVrS22jPJRyWQhjVl5QhUi55sYzEssyBF3KjgFxV4A8iU/XZIqsfEf3zn+CILyD
         VlhLnp2IdblomPxqzDLKhQWw+7FB1k81EycbIVXtK208ogb8yNglJXrpbaD6FMtouySp
         7//cSQap7AiUn4HxMzVcs8nqS9Y3AoCyaOuxtfgH7WMqeCATnfQFeUelkxpo9x8EwvtZ
         oSYLLAKoyVYR2158sQHHnrj+ppgEWuIAi6YtQOYOWgvHrRzRVeHzx2QU2wdowAZPWrWk
         nQ/QG0SeI4HEPGUKmByrdrwRic9QAs7AqH8WkzI2NDumdCVkCa2MNxrdh4qFffQtTKuf
         oB1A==
X-Forwarded-Encrypted: i=1; AL+hErE3Pr3BVF5dwGQKoq9dqa05m/bIIJZqBxFbGBgTQ8/8SClMPzw+q/A84qk3AU3jVNsIdvKKGSAkz4Y4igoO@vger.kernel.org
X-Gm-Message-State: AB4q+uEMl8ppaZbNWHFzvcVWylnegCUwUQbuhXKoll0cLeVVA6vInOKF
	Y3jvdStOHdD1eMWuSruCBI7dLpKCzG/rQzyi9EEH8TBNUzfTKwRlmxFnOe12b4o5LD8=
X-Gm-Gg: AZFdTZf/yxjwvfquVzqdnCSYRdNCelL8lBIvONAcDiOS7JY8dx1pUtMSUV/OzGPDELO
	sopqXSI9WyyGhdj87B7LmMdcc91tVEjM8E2eQ36G8rYqAlIRWcbcv/vN1bU0WM3CAk4A1f0qAPa
	+Q3jLffIkLeS9W/uqGU5ZL2BpGVLILI7Ml2Y1Yp+e6jaEv0gjkpxAKLEUbq/NGpnr+WzBydMH3u
	HwtxIGNwMGvpZRE5OLlWviJ0JDdXOpI1zqKHk89J1rEJIjYOB69G7cfX9ey1xQSryBOY9gF5vL0
	np0rxtypDucWWbala/38LkhIy6MpDhp/JSTxTULZKBFDsjGFkSqzvL6f72Ayz+JzQffsH17twf4
	VYCHK7+el8OVu+id3gwhZzNEqLJ8JAs5bFZAyIFon15DxNwUW95n+B+uybtCY1WaCw6flLub3mV
	0r7+aovcTNEftYEsqBBK9LeyJgOWYierS5cucR8Ynfuy3iFg9SktlueWkEETp2Sfwmu8OflTm71
	Dgtp9JzrRWVmui+vY/FtrjvSZY3UkjX5PRlkG8gTSUUuQCvm/P0U14d3A+SRY9dsnsRrN/oVgj5
	GCDQrapZxWJKW04zANbss299SgLeUb2gXfwCbzRtDmQHT0pp/8umb1qZLYMPgusKspSMUV+ocQr
	4iXf8UQAas7JvDCuJNxZ5nqCUhn0MwTXCaTIwDfsIeTuIKJUvWeJNkHzkQEJzo9LI/lPDhFnUWr
	cSYi+dE9cqsHdC6oxgMFN766PvsFEvRZI04VDATrAf
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr4955647eec.4.1797972799876;
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 07/13] ptrace: take ->wait_lock to attach and detach
Date: Tue, 22 Dec 2026 13:44:48 -0700
Message-ID: <20261222205311.269442-8-axboe@kernel.dk>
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

Attaching puts the tracee on the list of tracees and changes how its
parent sees it, detaching undoes that and may mark a zombie dead. Take
->wait_lock of the tracer and of the parent for both.

ptrace_detach() also stores ->exit_code, which relies on a waiter being
kept out. That's ->wait_lock from here on.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/ptrace.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/ptrace.c b/kernel/ptrace.c
index 8024d80f82e3..9755f34f9924 100644
--- a/kernel/ptrace.c
+++ b/kernel/ptrace.c
@@ -471,14 +471,19 @@ static int ptrace_attach(struct task_struct *task, long request,
 		}
 
 		scoped_guard (write_lock_irq, &tasklist_lock) {
+			struct wait_locks wl = { };
+
 			if (unlikely(task->exit_state))
 				return -EPERM;
 			if (task->ptrace)
 				return -EPERM;
 
+			wait_lock_sig(&wl, current->signal);
+			wait_lock_sig(&wl, task->real_parent->signal);
 			task->ptrace = flags;
 			ptrace_link(task, current);
 			ptrace_set_stopped(task, seize);
+			wait_unlock(&wl);
 		}
 	}
 
@@ -515,8 +520,12 @@ static int ptrace_traceme(void)
 		 * pretend ->real_parent untraces us right after return.
 		 */
 		if (!ret && !(current->real_parent->flags & PF_EXITING)) {
+			struct wait_locks wl = { };
+
+			wait_lock_task(&wl, current);
 			current->ptrace = PT_PTRACED;
 			ptrace_link(current, current->real_parent);
+			wait_unlock(&wl);
 		}
 	}
 	write_unlock_irq(&tasklist_lock);
@@ -580,6 +589,8 @@ static bool __ptrace_detach(struct task_struct *tracer, struct task_struct *p)
 
 static int ptrace_detach(struct task_struct *child, unsigned int data)
 {
+	struct wait_locks wl = { };
+
 	if (!valid_signal(data))
 		return -EIO;
 
@@ -593,11 +604,13 @@ static int ptrace_detach(struct task_struct *child, unsigned int data)
 	 */
 	WARN_ON(!child->ptrace || child->exit_state);
 	/*
-	 * tasklist_lock avoids the race with wait_task_stopped(), see
+	 * ->wait_lock avoids the race with wait_task_stopped(), see
 	 * the comment in ptrace_resume().
 	 */
+	wait_lock_task(&wl, child);
 	child->exit_code = data;
 	__ptrace_detach(current, child);
+	wait_unlock(&wl);
 	write_unlock_irq(&tasklist_lock);
 
 	proc_ptrace_connector(child, PTRACE_DETACH);
@@ -614,11 +627,15 @@ void exit_ptrace(struct task_struct *tracer, struct list_head *dead)
 	struct task_struct *p, *n;
 
 	list_for_each_entry_safe(p, n, &tracer->ptraced, ptrace_entry) {
+		struct wait_locks wl = { };
+
 		if (unlikely(p->ptrace & PT_EXITKILL))
 			send_sig_info(SIGKILL, SEND_SIG_PRIV, p);
 
+		wait_lock_task(&wl, p);
 		if (__ptrace_detach(tracer, p))
 			list_add(&p->ptrace_entry, dead);
+		wait_unlock(&wl);
 	}
 }
 
-- 
2.55.0

