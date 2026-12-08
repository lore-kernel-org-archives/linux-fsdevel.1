Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731498;
	b=RPZyX9Djrs4YN+la+Lfd06pKD/UEAOfau88WfpSjoFfnW4s21AL4sjKLQqSVVugpfcnV
	 Jxil7/XDtpS2PD1D336wsqcTbTYAtbf5EI8Zl35mZQETZY0VGPp3Ul4ZnoN6vIn2HBRNe
	 gztt47kaRwq7aIwu7Z1npU3jRJtCothEz6BOKUYfQSxMdQZCQP4cdRcUpR/IhEiht2+PP
	 T+//aPW8l3HbFBjbFPRoN/X6wpucKiDtY4RqtGGdR3TBiNxX+wc/2lzvekNHRXBe05dqh
	 4/qkx4bPjJNaSx4FJ4z229XVlevX08wIM8RQmu116gmKi0UJsQfI9KHhW7+etcjGEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731498;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tvUpEupJxw/yr210h//49DGAkLyrdQF7RpRFdBY0lt8=;
	b=cjHQTkAcUfhdX43cFGGQzRpX4IWosBdCR3TsWK1Mh9yDOU8brdBQRTeRB54Jhxq5+iO3
	 QBJs9/IxzWemzraFDUTRV6AuhPq6FRyy64YDYzI/RZVZNS1Fp235wENwo8h5Qeest86kx
	 Db4mB2CpHIGYSZ8XKt0+vGBh3x13IHNQ+TI8Si9V20R+/P4Kv/9sTsH606Gh70bV1m6rg
	 SCZdkWqCUSTseJneWkrW3WjwRyrbYRQ9aK0zcBOrAfsM8el1m1iSXdHNGno3K/sPuCha1
	 3Rg/PtnBYyrO2yEYItTSxLi/lGiHBwW9cVX4kSTnj0U6lYRegOFJX2D6urNo39sGjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oilo8Lfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C2A606A31D;
	Tue,  8 Dec 2026 12:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oilo8Lfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062D81F00A14;
	Tue,  8 Dec 2026 12:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731498;
	bh=tvUpEupJxw/yr210h//49DGAkLyrdQF7RpRFdBY0lt8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oilo8LfaFg5vV7JO9Lv42Wyupg/L+WTn6wmlBa9t7VvuWt2gdntw1BKH0LgdC72SY
	 G+NbOz/3lqobENJQRzR0r8iDc3NGIK+2FHuFof0NVkiAnRDF8Nhjc2gFd09RuKF2hJ
	 QDZ5n5mmfKkQug+oGxb1ivvXA2cWjyJNrUFgSKqjVzYRYnT/xuzjylR44VrvmET5hP
	 6gUXvopDQrKajiHPJ8b2G7iYgHbwmMS+L6gSg3vmM+6/CQoytE/EBP95DQ2bm4r+fT
	 icd8iOoe7Si3GOpO6g+FrNP4NeR9ODqN5VVbLJbWj1HDCDjfDcbrPL4O/qJnoBbuqs
	 Ju+SbkS1t/Gmw==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 08 Dec 2026 13:04:28 +0100
Subject: [PATCH v3 2/4] landlock: wait for the TSYNC siblings in TASK_IDLE
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-work-landlock-tsync-v3-2-1ae3f5699eff@kernel.org>
References: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
In-Reply-To: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2334; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LNvQ9SaT17xJbyHw2EMsL+ffXoJYKX0/DmytNqe16IE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF/Jbcc1jLIRbtjtQQz5N10XFJphT6/LDd7ZEj
 SNIDgKGHs2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxfyWwAKCRCOsFbVPuyx
 LQJdEADfAogu2QTqrwIhrF1LdcFgJVxitsoQHuv/qEV2ib4gR75DBvmK4W+OddKalNs88HQ+zgj
 MH8zCJgzk0bt5J8ic1eivJY5iE0KOT23e/QDLt3ef9PKyBSQHfErGd7R4NzQLVpx10HgPdRXDCB
 wPXh0+ZyCSws+86zmjcVT6nxLZ/gEXXjh5GycdfgpO7YAD6QvVIXM0gFAjUhxqVPmNKNtKOS2GH
 OFKphFTfr6KCOaPOQ+v7heVPAw4QCnEQpefj+px76P9vA9xKZ9fsANxljlZj5/U5Jd5ZYPy0N6O
 fZaGH3sqD+WAGQJn0eCh3P1hgIorDP+sHnfUB2g13Gp9YTUq+TcQRkRvgQiIRcWw8ik5B6uiFKa
 Faqr7UK4Xr5LQVdfpcdb6coa2XeVbsCWD9Ent9oRJNcIvevithzZQdbR00I4bEvbhIHp1Jtedw5
 8AubEzLBQ1pK9pGObiy7MwK5VW3rNd4p+rSfhldnjtJUDZnlzKpIa/lqWlO4wMEjoA90daVjm9u
 hTPHwlsQt3KIcQd9u7qhu504dprjd4YyokXpzpwl48lmWPBoGVg+jBhpTO8gCj9QRP9HBwe3irD
 QLa/3U/psYLRlYPVWCLHPiigq94J7OsSwLbsEgAid1fSkf3MJ8EKdoNH2IDo/Oq8nBbhf/S58Mm
 qGfRDKYnnHE0vKQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the calling thread gets interrupted while waiting for its siblings to
prepare their credentials it cancels the task work that hasn't started
yet and waits for the rest in TASK_UNINTERRUPTIBLE. A sibling that
already dequeued the task work holds that up for as long as it likes.
task_work_run() runs the most recently queued work first, so if the
sibling's final fput() of a TCP socket got queued after our task work it
only gets to ours once the socket's linger timeout expired:

  INFO: task B-T:186 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   landlock_restrict_sibling_threads+0xc2c/0x14f0
   __do_sys_landlock_restrict_self+0x754/0xca0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

So an unprivileged task can still produce hung task warnings at will,
only through the calling thread instead of the siblings. The siblings
use the shared context on the caller's stack so the caller can't bail
out early. Wait in TASK_IDLE instead.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 373d1a9ffae5..34ba7d109f81 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -634,9 +634,13 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	/*
 	 * Decrement num_unfinished for current, to undo that we initialized it
 	 * to 1 at the beginning.
+	 *
+	 * The siblings use shared_ctx on our stack, so we can't bail out.  A
+	 * sibling that already dequeued its task work may first run other task
+	 * work for as long as it likes, so don't trip the hung task detector.
 	 */
 	if (atomic_dec_return(&shared_ctx.num_unfinished) > 0)
-		wait_for_completion(&shared_ctx.all_finished);
+		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
 
 	tsync_works_release(&works);
 	up_write(&current->signal->exec_update_lock);

-- 
2.53.0

