Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652600;
	b=jacb9Ud7iFcp0NoGTK/JheUhDUu6igTik18HwTZtjoqR9iVO4FUZiC7V6hwkBYqhssl9
	 uFYtpDRqhuFRl4a5Tj3OeaxRkJMDYYmlMpEYKTd5asmcZPK6Tu5NQbP5jMEk5E53OMgJV
	 w9bZCp96ik9VJhX2PqS23EBmy+DvOycrBxgf0V0/TMLLyiC5ZcHR90dI41IJnAlq8A9XS
	 R0aaT4a6g2ravIwxw19Sj5c2AS8+Cp2iOK+Vv7oD8dl3Nfd9/V4Ml1dGT4xYDKb9T8dm9
	 srXtae0b72DPZ1k2Fu1acY6ne6f+/SYfr8OEZ/DaUROf6ShZv4rcCNDg14EMBQ0dpVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652600;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uNcUVHAwRAPpJCAZ8K2lQFnQgib2EAWjhbnuYLb8GJY=;
	b=XLXrqho6kgGJErNiVkJhe1eM6b8aX9A0H2xI/MnUv0+GOT2BJalVsDvvko8syJMx4PEr
	 6wHbqyMZkTNslcAkbfRiQyhyWgD/y7ziF+wJF591hb1Rb7XixeAXBSlDJuqxqDwpCLJdq
	 0JscRLXJy7Uo+ZLPIwGhrq+huElJIlHCx5P6GpgvnQp4Ds8qRFK+Z0W4/msWjjHOBtc8w
	 un5cFwZ5bzoE9NfdPsivXkHgvjg1gvQ/N+MfWOCiFTD9zYhvjABjUq2rtjSiZwit+p6bg
	 NbgVAFznzMAj3+vBr0xvYgHhLlufeTWhIN/1FNdzYTmzrlZNRRLkqIT9/1bu2FY+71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4uzlEw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66FB606A334;
	Mon,  7 Dec 2026 14:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4uzlEw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD251F00A07;
	Mon,  7 Dec 2026 14:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652600;
	bh=uNcUVHAwRAPpJCAZ8K2lQFnQgib2EAWjhbnuYLb8GJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=M4uzlEw1q9HQibBryNooDr20puZ5rkYAUfndnCN2oENW1AUMEXaQcScebVvMuT4Td
	 CrOHuBsOGvOevpS5ZFzFgcHK397d1bOAR50SYQrXpe5w5jSU2eP85QgJZsc7HD7MTC
	 SzFbOJoI+XyoO3MYTafTm0FsgRTQT8KThpOygF/dqOs43UReGu7gN/drSYwPdGQQqw
	 AkGAqQjaoOz2Wt5ZyL4PXnjLPTS1Y37DIZo3ka27l+GRFOAmG676x7JaMNedD9GFYR
	 moYtdYjKyTeWH3VGUY5lFF/umpqbxiYN/f10rImPW48gzB1siyfbbjMPGs4swT2hWF
	 fwXqYrfI7qbFg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:09:35 +0100
Subject: [PATCH v2 2/4] landlock: wait for the TSYNC siblings in TASK_IDLE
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
Message-Id: <20261207-work-landlock-tsync-v2-2-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
To: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2285; i=brauner@kernel.org;
 h=from:subject:message-id; bh=EcTRu5NzLGEDGyfeFFV6cO1qewuyhkEr1gJU6OqW1/E=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFr4ptyklMFGDY9GCnbXt0EhG5tbPRy6D/9ttg
 WZCymE22GOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxa+KQAKCRCOsFbVPuyx
 LcELD/9xWEu6bRvWgt5w0Y1GpNM0J/tKHp7ydn3O4k83lBXxH62aamB/WKv3RSBGR4qjfEfhjEC
 yMn2spSHpvjIqBjfU6hSsl9vCl8QecHp8Vu0SG4VpHg3ZYUEds5Xy8dfO7OCWSK/lkQ15gTea/j
 PSjNnPoeIuT5zSCcz43hhYMfCcpw5TI4tjWGqpM3DDana58fjsPnegf4opaaTMbK7YOYk51oZb/
 N8POOGZYRZGzpi17giXFHJTu39TfPiUpO3hAMQZ8tR4brg+EP3rRKhIlxDAUcNn9ceTY0UrTyGK
 EZjzgS6thvLIUiGvZDOIUj0aFdmJiKr92zEkbrcbQ077XZ28X94ACcav4wXOFXKLePrHo7cIL2M
 2pyrIbXU/ddnuysxvXYEep3LKYUpe+NAU8wyIyWbWabwomhmbnJ7/19cGAcS6OiT8FL2d9anUYS
 gJDDMFdT3ZzONwlDkNdbijrR8i0A9T5U3X0j6w9XloG20aD4pLExKddpZdFoM6vFXxkeP1nkKiq
 Yr1PXBu7lnsQaMZWBL/CdUDgrdSJaXkFP8LEvVDvPkEWv4nGtcD833bMJuhF92T+IFGiH9JOn4J
 2m2sQC3mcyivxErbZGxnczDNWsF0kRBnlkrLfGmt7i8IWL3c00lUu1FeAInp6b1yJfbPdX0guB9
 ND0b3a6ocrVz64Q==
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
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 948acf679b70..2a209c9f5411 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -642,9 +642,13 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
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

