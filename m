Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848544;
	b=LtZcV6ET0UzprHH+By/6qdb1J/qqm26xd159svPhG+Hl7YqxdZ1MiN3FwP3ou0ns2r+u
	 /+tNCSMyvlLCYMhyZDjpRB45AicTz6EX72o9jLSAOpYOom941DwbD3BMfRspFBLNoXR4q
	 jf+7wBEocfUmOVkNlLzU2Wi9x8OignwqBBRLVmZ1r/KCh0h3Uqo3DNax4lm31VVK/SuRM
	 gTKlwHu3rTNI1p6Vn9WfCMGkOoMHCupn6Ma0e+L+Zmo+IWH6NvoG0YCLTdaaRzgCL9pgr
	 bwnDVsB9FSSU3YI/EwHG6TNVdQgbjMVMEy8ikoOaYShdIjAdWrcHf9f3BAiNKnLhN4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848544;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fUwuXIHJLj/vlMkPQq4a8Nv2awA4yt4SiDl1eZCooRg=;
	b=Z442n+bd7kWRfbXJJCbCj9BZ2O9dBOhVfHxQHI5bjUNeLGHe41rgXGVF844m21dIJmjO
	 rdSu/6Ej/8+F0bTRFkYnVsn07CjfEbJ0geUm1JWs6tdrRQPj6B/8vom9/kNDCft4PonCk
	 EqUIWXHjfF6/rP+9zm7TNyszFcqzBHgHhimLpUZyQrqUXLc9aSNUvvny2Sy1bPbpqJJ39
	 YBFV9xn/rZeTgoiaz8rGPUdchLTHX7g1mD1hPNP0T8QqYS2/zLYmwufEgPJCS6ec8UIqH
	 1AgS9uncRHQo2dWc74LjklP3zkG5Lpn8Zse/ePRXz/MQ1jqfnQTUUuWiVbaZHTnL/xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVaqV7Qn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C8A606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 10:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVaqV7Qn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848543;
	b=IPxeEkQIwQHAMBgMMuheXEmYa8XbAcbKnQcOLaXnfiMaHgoiuqS7rUHhwOsV9TMOy9w6
	 OYBLXwRyvi9FHmD9+5hLbcmWQUG7fUdZWGb/cEZ90QsZMB8XLeXR0u2Aovtz024ff23cU
	 Df9w1lBqiU4ykOwma3SIaOc3Bep0Nj7/OV8yxYuht0O7FfUX/CA4W5/a0SsSSsUFgnvxg
	 0h+p5YGw4PEfwFp7B5rNtAZqhMdJJmzYkKI5egOAVnbV7KZP3KG9amZToU7JfCTyEt/PD
	 ErqBHmPyDNEJDM5dlvx9aCo3XAPUNtXjJ66XRTDh+nkdAQbxZScEaymVD/t6l7FY45g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848543;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fUwuXIHJLj/vlMkPQq4a8Nv2awA4yt4SiDl1eZCooRg=;
	b=oLDEv/ezt8/iHrVajy0kMo1VEeN9mv3Mtlg5+5OM9ezgd05zFtZyedfQEbXKx+WixwZl
	 bp/79jmbkWSUTDjZsfTqhSC4A3AILcDZRePHdKjzcG/o8qi0PpN1xa8mW5NepGJnwAsoC
	 oxlwuLB6ViWWFs+PJo7v1hlfm2t7VXmrzHimw4vokgDOWuPVcBj2qobY6kLLWUnmZ8Zo3
	 re4ZNh/zLSGzZNw2/HK/hWbNFd1JRZvNkEwJDH4/hRwlaHsV9wpiGRZrExXk+xv6P/Z9w
	 7zT0Ap1HlDOfDFeoBjCiSoNzMdgqyKpGxzINWQTH/HD4e8AThDlLux0RKJArya3IsMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 530F11F000DA;
	Mon, 21 Dec 2026 10:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848543;
	bh=fUwuXIHJLj/vlMkPQq4a8Nv2awA4yt4SiDl1eZCooRg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PVaqV7QnUveucu5ISUQVDGZs2h2G56ikvetZQosOGgB8WFBkJCmzYM9dTSJqvTEQM
	 9oOH+wFU8OpVJCWydSZB0KZd2q2LBWYZoXQlUjfw+ztD4F92K1h1HRqi1SRlm2W58W
	 4dZgnCBuj/e6h3gqp6cEkYKqCLb5olRwa9szYUExfuytryQkpihoIbYOhcqfcVDuj/
	 kHLMBz1C1pGgr0VxRgI0WG0+VkuthEe6s4z52wqfjqj2tQuDgFCsdPMl7UyLJVOKJp
	 eTUf0HT/ZHidHqHeuqZlgVroiziGgHRfl6X6o9sZQlrEZ2tLpCOlwN4wK9mpaSn8wt
	 KxGTGo8A6tbsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D834056165;
	Mon, 21 Dec 2026 10:22:22 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 11:22:18 +0100
Subject: [PATCH] fs/file: skip trailing empty slots in dup_fd()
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
Message-Id: <20261221-submit-dup-fd-tail-v1-1-b58867e95c96@gmail.com>
X-B4-Tracking: v=1; b=H4sIANn9KGsC/yWMywrCMBBFf6XM2sEmQkr9FXGRx8SOmBiStAil/
 26iy3O55+xQKDMVuA47ZNq48Ds2EKcB7KLjg5BdY5CjVEJKgWU1gSu6NaF3WDW/kLScx0lNFzU
 LaGLK5Pnzi97uf27Wk2ztpf4wuhCarKNd+tTxvPmCIWCi7OE4vgZXzDOZAAAA
X-Change-ID: 20261221-submit-dup-fd-tail-ea2907673691
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848542; l=3424;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=0mW5VYpTalMYUj6oFr/c3mK72fSrBQH9tfY7RLNp6/E=;
 b=xnYGy3CreS9i4oyrvlJ4PdBFeUoEQiBBPbArZp/+nVvHkvSv5UQ9Hf4t7nR3f5Adc+fzFFuEO
 scL3ujn4tzfAyhnpPo+luUFa2mY35q91ey5h6WJAz29ipwBU0kH1pN2
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

With only descriptors 0 through 2 open, dup_fd() visits 64 slots on
a 64-bit machine. It holds file_lock while clearing 61 bits that are
already clear and storing NULL in the corresponding slots.

For an unfiltered copy, stop the pointer loop after the last set bit
in open_fds. This still includes reserved slots where fd_install()
has yet to publish the file. Round up only for the bitmap copy and
let the existing memset after unlocking clear the remaining pointers.

Keep the word-aligned limit when close_range() drops descriptors
so the loop clears their bits in the last copied word.

I timed unshare(CLONE_FILES) in children sharing the parent's file
table, with descriptors 0 through N-1 open. The table shows median
ns per call over 24 pairs of boots on a Ryzen 7 9800X3D with one
pinned KVM vCPU. I alternated the boot order between pairs.

     N     before     after
     3        241       131
    32        300       247
    64        380       373
    65        554       434

The saving disappears within the noise at a full word and returns
when the next word has just one bit set.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
The parent had previously opened and closed fd 1024. I timed only
the unshare syscall in each child and took the median of five batches
of 800 calls per boot. A Bash pipeline showed no clear gain. Neither
did fork/exec when I toggled the change at boot in the same image.

The close_range and unshare selftests passed. I also checked a fork
while a blocked FIFO open held the last slot of a bitmap word.
---
 fs/file.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/fs/file.c b/fs/file.c
index fd08d34874ac68..ebdd0e89c58459 100644
--- a/fs/file.c
+++ b/fs/file.c
@@ -381,8 +381,9 @@ static unsigned long dup_fd_dropped_word(struct fdtable *fdt, unsigned int i,
 }
 
 /*
- * Note that a sane fdtable size always has to be a multiple of
- * BITS_PER_LONG, since we have bitmaps that are sized by this.
+ * Only the bitmap copy needs a whole number of words. For an ordinary
+ * fork, stop copying pointers immediately after the last open bit.
+ * With a range, process the entire last word to clear dropped bits.
  *
  * range is optional. When close_range() is asked to unshare dup_fd()
  * will leave any files behind according to the range and its flags. The
@@ -394,10 +395,10 @@ static unsigned int sane_fdtable_size(struct fdtable *fdt, struct fd_range *rang
 	unsigned int last = find_last_bit(fdt->open_fds, fdt->max_fds);
 	unsigned int i;
 
+	if (!range)
+		return last == fdt->max_fds ? 0 : last + 1;
 	if (last == fdt->max_fds)
 		return NR_OPEN_DEFAULT;
-	if (!range)
-		return ALIGN(last + 1, BITS_PER_LONG);
 
 	if (range->flags & FD_RANGE_CLOEXEC_ONLY) {
 		/* The close-on-exec bits decide what is dropped, walk the words. */
@@ -488,7 +489,7 @@ struct files_struct *dup_fd(struct files_struct *oldf, struct fd_range *range)
 		open_files = sane_fdtable_size(old_fdt, range);
 	}
 
-	copy_fd_bitmaps(new_fdt, old_fdt, open_files / BITS_PER_LONG);
+	copy_fd_bitmaps(new_fdt, old_fdt, BITS_TO_LONGS(open_files));
 
 	old_fds = old_fdt->fd;
 	new_fds = new_fdt->fd;

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-submit-dup-fd-tail-ea2907673691

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


