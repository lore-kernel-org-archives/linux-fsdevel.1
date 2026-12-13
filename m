Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187450;
	b=bON2KGlcBW7DYf4yuEMo1EelAChedDcXm4l9Zx3eQUB+TI2aFrxaiKkneMVhedSpwVXr
	 lnafgfaBcXQnpPKJQO0kgxdqMryRRmgVRYC4gaMPA6+jBb39MyNHyvT6Y6gDrzOY+P+VU
	 I6JlsirsgWCXof8Hce0ZRQpC/8aF5h4VQgw/AuENxyfOWfmm03k25HC2TmC4RS3sCijvg
	 M+yTmK01fqERo6bTwbHKK/74cwSewrmGqDyHnnMFycQ/ZmDQ6JIQfyWEjimSKeJnSkrko
	 ClB/2DYNnEOilXKgbtpC0dYkNiE1UZOo6gji+DVHW4TPqXK4Yjx1YqG3yinjL52jCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NIVesMOF+JUhaMdN5JF4LIl3apFidh8Mzsn02bPnQ/o=;
	b=w2b/yiVIu1N5m9+R5M2yKoErtG1iKSgx26nByOk9ICAYJSOO2hXGfzn159Gq/kFfJXaR
	 i0AF3/jTIKbEh59T1uz/Bf5lijNZdmVWR9ySLkSVfnbOqd4jLb91pofi6VYi0od6uYwEw
	 e8VtQthwPoYgfQAkY5LceFNn0rTOhjyeQwQAYhv3U4T3vGHVBKLZlVgRKqnO0cL/kjcTb
	 jL4wZST9pSniAVn4g3t0ZirWYE4Sta82uRyR7NNGOE4WUuqD92NKTpcWfWLHObLz3eP5u
	 wLN61Ig/ReyFppAwgcvGzHz9gDuY0v/QyL+QiKodlIgJ+yO9GWxcYq0RoW0knjp6ZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntcaXun2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B9E606A31D;
	Sun, 13 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntcaXun2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EE51F00936;
	Sun, 13 Dec 2026 18:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187450;
	bh=NIVesMOF+JUhaMdN5JF4LIl3apFidh8Mzsn02bPnQ/o=;
	h=From:To:Cc:Subject:Date;
	b=ntcaXun23nO98DoEgXL1yI27O5Hog7esmaW3IqAoKXI9ATNM7Jojc5uhZazprVW99
	 0CEv78prGzGmR7JuCeIgBkp4fe/u5VrwAgJmIoivk4C5y5xYz8mapdlN6dJeJ2UkUt
	 79DrrDRvQZE66j3+PCxi1TS6ojbo6qrawRYVJXOdjj5jMCL2Y0Frp9cGALL92A5hiT
	 WoR3w/V2ewllhB+TFSyox5PCRdn958cq7qZdKiVfFIfv9uMZ1hijviQnoumDI582O4
	 +tPGkc5+8aX9IiPB+zQ9XnD7Ek/x6+ufwnWQotJgqqgEAPrFrxjB0izcCpxx9RgmPn
	 IE1eY+iGj7CLQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH linux-next] alloc_tag: let procfs copy the argument of ALLOCINFO_IOC_TOGGLE_TRACE
Date: Sun, 13 Dec 2026 13:44:07 -0500
Message-ID: <20261213184407.1714862-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit d7c2fa638f96 ("alloc_tag: let procfs copy the ioctl arguments
of /proc/allocinfo") in the vfs tree moved the /proc/allocinfo ioctls
to ->proc_ioctl_buf(): procfs looks the command up in
allocinfo_ioctl_args, copies the argument in and passes the handler a
kernel buffer.

"alloc_tag: introduce IOCTLs to toggle allocation tracepoints" in
mm-unstable adds ALLOCINFO_IOC_TOGGLE_TRACE the old way. mm/alloc_tag.c
merges without a conflict, but the new command is not in the table, so
pde_ioctl_buf() returns -ENOTTY for it, and the handler would call
copy_from_user() on the kernel buffer if it were reached:

  # Failed to toggle tracing
  not ok 2 test_tracing_toggle_and_filter

Add the command to the table and read the argument from the buffer.

Fixes: cbb1481c37ce ("Merge branch 'fs-next' of linux-next")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
On next-20261211. mm/alloc_tag.c merges without a textual conflict, so
nothing flags this, and linux-next has been this way since both sides
went in. Whichever of the two trees is pulled second needs the same
change in that merge.

tools/testing/selftests/alloc_tag on next-20261211 in qemu, before and
after:

  not ok 2 test_tracing_toggle_and_filter
  ok 2 test_tracing_toggle_and_filter

 mm/alloc_tag.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 329dc58f78c72..5067f246174ea 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -483,7 +483,7 @@ static void alloc_tag_trace_toggle(struct alloc_tag *tag, bool enable)
  * ALLOCINFO_IOC_GET_AT. Tags already in the requested state are not an error.
  * Requires CAP_SYS_ADMIN.
  */
-static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
+static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void *arg)
 {
 	struct allocinfo_toggle_traces params;
 	struct codetag_iterator iter;
@@ -496,8 +496,7 @@ static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	if (copy_from_user(&params, arg, sizeof(params)))
-		return -EFAULT;
+	memcpy(&params, arg, sizeof(params));
 
 	if (!allocinfo_filter_valid(&params.filter))
 		return -EINVAL;
@@ -559,6 +558,7 @@ static const struct proc_ioctl_arg allocinfo_ioctl_args[] = {
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
+	PROC_IOCTL_IOC(ALLOCINFO_IOC_TOGGLE_TRACE),
 };
 
 static const struct proc_ops allocinfo_proc_ops = {

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

