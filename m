Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972796;
	b=jxGJ9EeWuSuWYG923onoPMS6VPe0EXoQ1D1zVcJNmh62xJUjnwcBEm2J2A3AiB4dwM8h
	 KZIV+oWDtMRFs4HreD2fJZNimrlOBHjBw5Nb03GRF51sQEPwWttwd1wxVC2SUnSFxurIV
	 i4XS9E5797y5sFjy4eKNHTPhNUZL6je7xFB4kxlzGBxKCs8zWp0D4zVnlWwN4VJaTxGlk
	 Vd6bOgWoYGLltnV12fqvYll6pSlE0Ll/tNQiPAawi0M1Btawh3uQv59TFDvxSz6qfDTCI
	 Iy8u9EIdlezWutr9vY4kydAGVCv84ulIZnYhdnkqn4+yb1x7yL5my7NOEt99qj30qnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
	b=xnDd1L/f90wd02UH4m3oCl83gW4p1IO8IkRPCIjdjmrJEcYvXRTPWQWKAq/Ed7w/mj3a
	 CQK6IaYazfQFOT9zZJKbBx8QiIVTwPEN/bQ2MEPBs9FGHQ8HKK41k+jp2I6vEBbvq/aoW
	 Xu8aa+CcOCngFcz77TSFz5ffSFxp/zxDwBaBBR7bmZbe2TxsO5nfxXQJHls2dSG57jUU4
	 ApzsmtJjh10Pb0+cf3wwpelo+Jl0hxZn+nR8Kh6v8wNavOm7y05/GTawu6WTryAluPPNg
	 yoiboqnIXu+uwM5uoe2EfUFd6ZlVLCjRt8z2RvXlUCcJS38VMdQOaTX/39xNrNodklw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pjUI0Gv0;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879EA606A69A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879EA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pjUI0Gv0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2170964eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972796; x=1798577596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
        b=pjUI0Gv09J+1yJ6G4tEhE4j9TQHZQzSkgNO1s6loQLy8u8sQ4rrotuwvBwgeHTZyhi
         FrtjDO5w2plqkXIR6Y9qpjPhBx8WOo63AmW7HCHx1AzUXb5xnGaeZSdm+sHgKKpiMOeY
         2wK1wo1S/VtwsjxzuNnv2GCchI3cO5OLuKermvRYtoscwLHpUHX1G1zqg5n0vaOhKejb
         PvAWXhMzQ5UfNfwz9ompTxrEYVveNo/0zGuA3xqxfjlMQtNwLJ8w0JQDpf5UwA2UVBAx
         Ga+f41Sq1j20lcgOgE35MW2cziWOQ49khjew5CQlolPawneZhUq2WTmI88W4GA5/+0Sl
         ZW+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972796; x=1798577596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HouieUuGJwv+Uh2/XMsBXC70vaQVGV4IxHGGhbmv4F0=;
        b=hR9B54bke47hwXsFdAcYgWxq7WpkSB02K/qCOV3VvBIy4tHyHzn6SQDnayHVvX9rLu
         p+nGPRcguE1jbSiqFflB+Op3RYijM88qRFVRSqdwUujgSydh8O0ur5oTeUMs9JaRAcTN
         dDmi9lLIMwWwyDHQeo94coRbjKogLqitJJbbFpTBoTn/+ciUd61WvvHLT8aohUIXDD5V
         L+7oZOp7z7dvIxP1qYe1g3Z4new2lzHiRbRC4tfJFHN0o8VRJlP4pg0StC+gWF/kv9Vu
         qzxdBZuvnOwGV+ehnOY4qf7AOGvt//t1Hb+FdjWCA2tR++tnCwHze9DRW8ReP1GVp2TM
         xOPw==
X-Forwarded-Encrypted: i=1; AL+hErGAvlgeWBdthdV+8gKK1tMlIq61JClgKycbXMQtoFBrhSuViwYD2/XShfTX8T8zTYAkBSK9GIJiMqsC6dLb@vger.kernel.org
X-Gm-Message-State: AB4q+uEENX8C3oPQVJKmy0xm7MVKHHGVay8rUebjx/Gs4KAJgXwfZJw4
	7adSiBJl0YsseWesFtqyYWQ2yihMFmcCtpQtfUoif4UkzxnlZlQ2NkAhV2hEipjUWCE=
X-Gm-Gg: AZFdTZc8RQSp08pYYUaN02kj15vzKrB6EE+L5GRADP8osf25RGJY/WS4oAQ9PsmFuCL
	lhYq+seTr5S8paJ9lJXHT2a0R7xuftLOYLWJCbLQi1fzIOEAsJbvkNy+w6ikMCeAKzT6gwwxkSO
	+cMqAGy9KE57OOe7PBicgPOHwQBu+VKFomPGlkU/b94aJ3+6rU/gIlw0oIYraNw0HIfri4EG9pS
	TT2pgQSWaskasQFZKOzl3NfSc8jHQI/DCCc0iL98e2We4EiWJuesCii+K8T5ESikY3EV30npinK
	0LpWknxmn/VYx9XHuCRXRhC3olpZrpXBxKC3kDtdTgo8od0U6Uy1AcZpDUMJvGcLwa0EmB/OV0k
	YzIqSkqHiE3pxbzQlutwN77Le1l+RibsHZhCe0LJ9i/lwWAEADxd64NfOVCLGuUb72HGwtIl7j0
	hGWfqaVyqiOB/p3RXG5R3O776O+IWUuYMITTJ9KV0LQKxPaRFTGpp1miq/BVZFES53APid7YCbp
	7/dPhu0LakFWMNedHFyylT0lJxo+X65giTaQL/8p4x1vsnXICu3rGExo7s+MxjobynvdqAoRQ4t
	dn+DSg4z4+kKgilYGzgpXHTpd6x/+q+dI+tTs5ZvJjUPjMmlL8M4imcEh8DwXBjTElbyTHMYmMW
	QkyTgeBkevYELws/EF0vMocJRvhxcglnNlYou/xa5VBerydM5tmFaa4XMQgDgoasv7oTCl0WSpX
	4oZVN31x+oNw8Cu6hK5Tk=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr4400401eec.7.1797972795486;
        Tue, 22 Dec 2026 12:53:15 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 03/13] exit: take ->wait_lock when a task exits
Date: Tue, 22 Dec 2026 13:44:44 -0700
Message-ID: <20261222205311.269442-4-axboe@kernel.dk>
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

exit_notify() makes the task a zombie that its parent or tracer can
wait for, or marks it dead right away if nobody will. Do that with
->wait_lock of the parent and tracer held.

An untraced thread that isn't the leader is never waited for, there's
no lock to take for that.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/exit.c b/kernel/exit.c
index 1de6417bf4df..707099626457 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -743,6 +743,7 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 {
 	bool autoreap;
 	struct task_struct *p, *n;
+	struct wait_locks wl = { };
 	LIST_HEAD(dead);
 
 	write_lock_irq(&tasklist_lock);
@@ -751,6 +752,9 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 	if (group_dead)
 		kill_orphaned_pgrp(tsk->group_leader, NULL);
 
+	/* a waiter doesn't see an untraced sub-thread go */
+	if (thread_group_leader(tsk) || tsk->ptrace)
+		wait_lock_task(&wl, tsk);
 	tsk->exit_state = EXIT_ZOMBIE;
 
 	if (unlikely(tsk->ptrace)) {
@@ -770,6 +774,7 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 		tsk->exit_state = EXIT_DEAD;
 		list_add(&tsk->ptrace_entry, &dead);
 	}
+	wait_unlock(&wl);
 
 	/* mt-exec, de_thread() is waiting for group leader */
 	if (unlikely(tsk->signal->notify_count < 0))
-- 
2.55.0

