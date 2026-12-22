Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972807;
	b=SVgDDharcBgXQ1kCZUEbrmKISCX+WNfy3B78NADgxwYYjxUikv0yxpnIcfl8IS098fzL
	 dc0lfYQOQUBaBEdNnVKBqyrImIB8lPgXrBQSRQEl0r5DSAOTmuNz7hlZD+ajiv50GXweQ
	 eWeljt0lCkcRwixnPYAGO2lKJcAMtK1jfkgH8ufSiH0psRtokXjkmrYh7I721V+a5Vimx
	 6U9Yju4T/byTFrgXcZhTnoGOApfqx0dz0yXZDJO5X5mqySu/QoE2DLq0nNhhcYT52DN3T
	 4qvrzfsORQjZMbiimaiPuqspwINlfa95tppT3N0mOG/wOfY3o2guyDYBH2LY1ZKd8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
	b=ZX8NMYsHGdvUF1cORmSsdocVhYF4scuOR8qdhZ2+k1Vp40cDUu1kp1Wpnnc1thi1MAdI
	 1BlS95XWxmvBRCCGrsPJI8Iky+tUfi5bFnjY7azSGbBZAars55xs8v5nB6Idxgz1d078u
	 HSOCezc4ZsnEu7J0k0R/nRyF1+0hufvFOgwFtXXncFffur+UMfT/wcaexkfUBMDVT+VJ3
	 BLcjWMcRfaGAewuQt4CFASo1WZPBkMupXz6vHfEF/UKz0ITZrwWB92QB9U8zhHa1jzGHQ
	 vehxycjxR+JdWF0jMLPw2NwxTNjkfEvtU7O05tnS09DsN/XXewDOdZRlzhIMNY8EeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ebRaGbhS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E7A60A3834
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E7A60A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ebRaGbhS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so2454387eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972806; x=1798577606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
        b=ebRaGbhSdrVs5XfGG4VOKfAMbeUa0d5K3SiEQQ6CtJX23aBwIoxpwEcPW4U3ivn9MV
         JqBw8NoprQJXEPvXcbxM1PNbL3zmu4hhPxAwPoU3wacxXnGdiptAtvl1VPlzgr0YpWDt
         /mM0nrimx6XT5IzKOh9sFuP0iqzD58TL0WfwtCE1m2b2PrO/Oj6zhq8gRIRygvm1LK0y
         yzG/5JtZ4lRzIzc+qeoC01Hvh/Z4pl039zcpkpEhlw3UywK8xquhXfdmoggssrkxt53i
         Gsay0Hq9dlAdz7N1TsAQ1qA/M0/9YcsceyeUnKYXmgCZ9+Gs3ST9wMOF4PX95Av7vixt
         o14A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972806; x=1798577606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cy9zlyy4YewSPFeOZe3HuUCXc1+/YU+bc9wnd+dagfI=;
        b=g2t+ICyXkvD5X4II4SrABBeX6NM0yNs+fa9noalBw2UujlfUYnnSWMtXD0E6N2cROj
         TomZ9nGMEYZ4qfxzDIl9/iawBXSBVIo1Up19SOmoNjSii+u4+nkMKtF6jUnKcVJcNc9l
         UQIhj76ML+vwxI6jnzU8gQc5WFWA90q4mT/bUFIpuDgqnNnWaAqClcc7fuVZVFMHoaJp
         kY0sW9j9insIrm7xomv/bKrHiV0qliGe3TjUIqbIvfYhCMzpwnPpkOI4eDzLFPs9l14b
         Ty1vA0/0sa1CzgrGDmRHkalpDf++m4KZtym2ADZzloorG63dTx1yldAsm8ZB5bZcFp0q
         9gHw==
X-Forwarded-Encrypted: i=1; AL+hErE0TfxJZxBRYLqcT5apxhmxhJi8kDnfh9/d3IXp62hClw7Cx7kTmDXZkEL/dLvVyxkmF7kn7k+D2FZdomJl@vger.kernel.org
X-Gm-Message-State: AB4q+uF2EwKP+72qPovQr9Ckc7NPDliS3FDVUXZ5AFwERN6LgmROXhSs
	d1YNaI8oA403aBdPOaCiqUidyFh7io7BSuBLuxlNpsvdkrlLVJc23M+WyRnE97Kmrp0=
X-Gm-Gg: AZFdTZeXO9NpTg6EmFU9OErFY5SJ+co6eEJ6rAZg7SZ7q8Y9wTmkpkYhBmSJaGKC3+G
	R1oqVHlXwasbZZIabLfln6xKuXUOAHf0EfTd7yiX6g3lvHtlKN89AIEoTGhfBp47BHsLcpt+rO8
	fmI6hLdZRuotxICSlaS0JIkW9p48YQH2t9gVwY7/tFiP03OH6vcWbPvhGNEXFp9j4Tq9Mmy6j4m
	w+tUmyaHsyyVI6YMEhDowtImgxYZMNzLij9CaIpb49dp5G5TSFVUYcDh5qHW5EgwCSJHOWWFcZR
	L1MO5oGXkn2ftUJc/atK266tuQKEIf9+51X8maLw8RWQullrdTs6VoL4RQY3NK+keCu0F16KAV5
	kB1ksaeR0ozMOaw4nDH2JZZ8BQ9P62eSbGMGxvIxgqry7PU/ygh11Dh7DwDNCUbBTBeV5Au/Yw5
	OwLdmP5V3dp/WG8ldhz808kztolh8fEJIAgTCxQTkIPq/JLUE0WK9h8QPCIs/0aqw++I0Rzmrm5
	YmOoK03u9uvL6IAmENK4N3NgouG06eJ/cb/4/gZub/ya/379t67mcqhrTk8iKQ55hmt7xfJTyUc
	9B24IgooNYu9wUPTk0GeNXzzq2V78NKm1z/N3u80p6rsyNf6sJv4uCRfE6UUfV1XZuQBfXIiltE
	FNshZYvjYph91PyhOZ+nlAOahfwzFkFuJ0phSYUIYW9bgfOv8X52IgfHA4WjCaGeSi52QYP/J3a
	yE7xZ0ONzcnlKnUetreLQ=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr4506386eec.3.1797972806390;
        Tue, 22 Dec 2026 12:53:26 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 13/13] exit: release a task that nobody waits for under one tasklist_lock hold
Date: Tue, 22 Dec 2026 13:44:54 -0700
Message-ID: <20261222205311.269442-14-axboe@kernel.dk>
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

A thread that exits, or a child of a parent that ignores SIGCHLD, isn't
waited for and releases itself. exit_notify() finds that out with
tasklist_lock held for writing, drops it, and release_task() then takes
it right back.

Do the locked part of the release before exit_notify() drops the lock.
pidfs_exit() must be done before the task is unhashed, so that's now
done with the lock held. The rlimit and cgroup release are accounting
only, those are done after the lock is dropped.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index 01410cd9fd69..f230d9bd63f5 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -780,7 +780,8 @@ static void forget_original_parent(struct task_struct *father,
 static void exit_notify(struct task_struct *tsk, int group_dead)
 {
 	bool autoreap;
-	struct task_struct *p, *n;
+	struct task_struct *p, *n, *leader = NULL;
+	struct release_task_post post = { };
 	struct wait_locks wl = { };
 	LIST_HEAD(dead);
 
@@ -808,17 +809,29 @@ static void exit_notify(struct task_struct *tsk, int group_dead)
 		do_notify_pidfd(tsk);
 	}
 
-	if (autoreap) {
+	if (autoreap)
 		tsk->exit_state = EXIT_DEAD;
-		list_add(&tsk->ptrace_entry, &dead);
-	}
 	wait_unlock(&wl);
 
 	/* mt-exec, de_thread() is waiting for group leader */
 	if (unlikely(tsk->signal->notify_count < 0))
 		wake_up_process(tsk->signal->group_exec_task);
+
+	/* nobody will wait for us, don't drop the lock to take it again */
+	if (autoreap) {
+		pidfs_exit(tsk);
+		leader = release_task_locked(&post, tsk);
+	}
 	write_unlock_irq(&tasklist_lock);
 
+	if (autoreap) {
+		dec_rlimit_ucounts(task_ucounts(tsk), UCOUNT_RLIMIT_NPROC, 1);
+		cgroup_task_release(tsk);
+		release_task_unlocked(&post, tsk);
+		if (unlikely(leader))
+			release_task(leader);
+	}
+
 	list_for_each_entry_safe(p, n, &dead, ptrace_entry) {
 		list_del_init(&p->ptrace_entry);
 		release_task(p);
-- 
2.55.0

