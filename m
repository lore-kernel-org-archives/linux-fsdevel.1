Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731496;
	b=lDfitnXubo+Fe36WTuvz4Qj0E3gOx31nBOXOB3kPLrIHaKUawn2zf3+j4kysvBiXOixr
	 TBFfi/+IDBJGvco4nN45lElS3zHUwoYsB18RVm92WSfnp4kqCBi2G93kFv83TaK3Er76f
	 +RydltO2udsmVjMoiDOWUwTojOiaLn7iQqdDWqvs7QYezdGJOPdxT/Tbj7N9eqD5skoLO
	 aJOIw23nk4KvaPclNTzws1KquTyZ1oJUwVpZMXBohEMkeFWiZDPFk8sENiNW5k/sTT7xE
	 xw5RwtrXAmv/uk3h+cvgUvhFkGa7s4CrLwbfG/ls4JL6g7lccszN7era0vkj6RfXfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731496;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MK5oaPBp69i1AltF0n9Ouh9DNdFZtw+RQxD99NmfUHM=;
	b=eAYUb3vG901aVIQxrjxyCRw6HzwveTKmAz5SGa76VZQxrNY1ymHc9T+4bKXZTaJx660K
	 PXNifAQT0qsTblsxY8GcXJwG2ViTcfK+OZt2599wC6i0iY6oFnBiCte0ixC9JcqXkmCc+
	 CzeY7zlvzYbgtA3vwG1nQ7lFHbAG9zMBZ8GbxgA+dGW7SIyelQj1Zy5WwwAE8d49Q57p8
	 xjbY78Qz7NtXw0/hmP4yqngi2+cVJ7CbAtfJR6TDKrqOV6krq4X6Rvhw5Ds54vXptSAEV
	 Ans899dPiCnz786AfRPR8grlnZ2dFKDq750GYcKz/+xxNTIp6QXuQ6gBM6NeHn7eUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AUz63/In";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA330606A33F;
	Tue,  8 Dec 2026 12:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUz63/In
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D5F1F0092B;
	Tue,  8 Dec 2026 12:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731495;
	bh=MK5oaPBp69i1AltF0n9Ouh9DNdFZtw+RQxD99NmfUHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AUz63/InV6kPqOVOuW22YrsboExEfjb0gwhVDF2A3MeANFPn3yBK0G+tVlGDE0EHv
	 wcLptaUywj5ElYlDx3JrOto+ucceGzEnLQj/JGOOT6qXiHj8fdbhKkllyan8ru5TX5
	 F15yc5x3ocBCJM6pvbC4BVVzkN2J0E8plqgoTz6M4nyvpy5qM7mhvC3FlbDG2xTIpZ
	 WSWJ0hs49ksNmMTcZAda8pXnmfonfm4B6CJUSZ5IQz5dINQ1rdPe6Pv59RaK4i8ekB
	 g1qYKRKK+IuNVzSKN1JWLi0l7syLwszvSIbYLnQ6Wi8I7cdnRQXnJTROtxpPv0itdG
	 0x+/HtgUxP47w==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 08 Dec 2026 13:04:27 +0100
Subject: [PATCH v3 1/4] landlock: use TASK_IDLE in the TSYNC task work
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
Message-Id: <20261208-work-landlock-tsync-v3-1-1ae3f5699eff@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rC7Hi1loEffPKgE2S8JAOxt8rmi7X2/cTjH8h3DqgJk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF/Jap7SPBI2YSzxJ2SqeO6Fn1DadFVq+GdMTE
 6MC70yygx2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxfyWgAKCRCOsFbVPuyx
 LcmED/9XxgcGjTNhaxDXcWNaxMZlaNvquQV0ibDvt9BTtEEXUYdz/MAziU8Hy4a1K9WpoaSFXqP
 r/Zth+V5EPvITrBrypkPjFKyx1mwH7e0VpPrxmFPzFXGLdkwKoSI6jgpe7+i5C++dDZB+2/X732
 9ByDFv0VVAp0xypXSOuJSobzfL/b9vsLpIdzLYGGsYKO4jbXaimyJrYtk5RWy8Xoe5pmCpy9aHT
 cCZbJsfLW4R5LsXapHWNIALOjjxHLcHBluGAFU8slY9Be67HQPV3JkESGi4HAXqEE8Mcor7e5Wl
 tqpXb/AQc/5+IJ9HYYP1e4gvb0JVh58bNYr3r+afPA6MKJyyWSo8EkDQNvpuLLh0E4vg7V6AMn4
 eBHdJsOwGa7FpskA9/HLB8l807voq9gQ8jDQ35PEWDdLyUFY2LZPRn2LLE3lVY+Xy2d01EYqjso
 x8mKQoQBaF2AIE9EdQAZYVHxWlNTX1B7g80IVeOx5ARw8ku7uZXNISipu6jRhHgOnpo4yWXsbqp
 6NAQHp1dXvjtoqAwDjn8YWCYVppE0C4MJ/4JK+BDCxsvmFMHZd/+Q15vUfBgElbe7A7u072VrvH
 3g/sQ8Gbj1Wdj22k0SF8UMoifHSOS5qc8fGTwggc9U+6i9JjuLqmbV/DpOcLixxyF826grwM08D
 ODftsGfL1XFXThA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Once a sibling prepared its credentials in restrict_one_thread() it
waits for the calling thread to tell it to commit or abort and it does
so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
every other sibling prepared as well. A single sibling that sleeps in
vfork() keeps all of them waiting for as long as the vfork() child
likes.

The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
scheduled for hung_task_timeout_secs. So an unprivileged task can
produce hung task warnings at will and panic the machine if
kernel.hung_task_panic is set:

  INFO: task P-S1:183 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   restrict_one_thread_callback+0x451/0xab0
   task_work_run+0x12c/0x240
   get_signal+0x1ab/0x1e80
   arch_do_signal_or_restart+0xc8/0x700
   exit_to_user_mode_loop+0xd8/0x560
   do_syscall_64+0x412/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Wait in TASK_IDLE instead. The calling thread waits for the siblings
interruptibly and releases them on any signal and a fatal signal always
reaches it as well. So there's no point in being killable.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index cfa73a2a67ca..373d1a9ffae5 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -131,8 +131,13 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 	/*
 	 * Wait for signal from calling thread that it's safe to read the
 	 * preparation error now and we are ready to commit (or abort).
+	 *
+	 * A sibling that doesn't get to run its task work holds this up for
+	 * as long as it likes, so don't trip the hung task detector.  There's
+	 * no need to be killable.  A fatal signal interrupts the calling
+	 * thread as well and it releases us right away.
 	 */
-	wait_for_completion(&ctx->ready_to_commit);
+	wait_for_completion_state(&ctx->ready_to_commit, TASK_IDLE);
 
 	/* Abort the commit if any of the other threads had an error. */
 	err = atomic_read(&ctx->preparation_error);

-- 
2.53.0

