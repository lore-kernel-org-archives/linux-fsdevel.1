Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876462;
	b=MU06TDTExHkDSrRQWBeoKpfMDiYIxcJ29WenImBHPDy1YitmIWuX8xowdeNDnD+IZjVK
	 RCX3UHPfRZDBMB5gnKDVr9pk9LqivMcPqghyEMxjLz8uEd7pIDFDl056F29Ejg9bRFam8
	 5tzNUCytmPLFQHfNG5pF8+k3Z1sYtVyAJ5zBHvJctYSxBSpN5PuZv2X4naNWEcK6IVZVH
	 uPJiKUk5qXpALwRYmO8u3Cqf1sGDaH5mbPmKxk75qJKauzzenLWU04viKAffBbsbLWHmT
	 f6+LmeLaDNcfyEHTiUigOwW8R1bZQed8IbIHRYpLUJauduxvfTpF4U8ka8EdTcebWcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876462;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	b=WO2sLY8IRi7Kq/0mmTXMt/BcTm6r+IBr82z33k56vyGiVN5eqkvF1n+mA6OErRJHg3ER
	 UWFlpkO4U01kHaH+udeCHhdIcsZbC2u3P9rjC8vHjGf2R6j0QwJ0Skwj7QbpQdMnfdbby
	 QBOGesqMZ9VyxgegkEEZTvdtXMeGbNTMctwGVcLat5s/1GQHcir2FLzy4HWqFf9oa+uvU
	 61BV2CdEQ/FZxi1c2/7sO7qtGJezzBimlY/d7mAeVmNaikCRMircMYTx7uLUGRTW4xYea
	 /xfV1XErK4zG/cr/q0offYUKa1oPar7Igf611kAdgnWcm2H7W2aiTAWljZ5ywevedtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgtP10fV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8565606A64E
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 18:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgtP10fV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797876462;
	b=E1r4oeaye4iwi2CVCTSGoHBTvvRtIzA6IT4E5O0XH4TYw0dJW71rpG+bHa1YrTaGvwg9
	 d9eNQm/6reE09iwW7SVm+66VL8MgUQYgaWmBuHR0NYl3U7WzeEg9ZfHxMZrsHR8wBqInc
	 mmw1cpmzhlxZfEy5Z3K/56zxrqK0jqxQh7sZpJQL/YmbM/NB1xsT1U0Pfo4QZgGCvQ8OS
	 ui2UrsEz6qVQVdQE4FL5h/EEyQkw04t8dIYgEGu0Gjd8WbeIpfR3O0yHB0SVVF6E7pgSL
	 LvQu1rP2bGGQrXP0HobahX+vHuHF7/iEEBpfAbHRWGLWQgMShJSetRydgs/JBMqB9Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797876462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	b=26566Hp+toH5PciJUMlferE5nF4lKnIxkgtTWoaCDz3B7OLD061QfKF60i1ji8qDvJPa
	 AkyE+AwyVR6vvEaR/pFGme5530ZrfvE0qDwQusEbhLvlCHSYsdkppPqdKnAoc5q6ngbCe
	 iGqV/eG6/X9qg51ZHr63jCBpJzsXhZAnA8C6790qzVg5sD9CWedGoPdjdeM9PGNFPYxgN
	 H1EU9LQEkvYSr79l0N9gAHbIkoxFmLlylEnLWB+lGLkMqpo1t/clAgauiy1I6uyJFb0Ue
	 Fb/8rZvnuBFkYCY+T6mBLZ0VsU5KHNXBvWxC8tywpuAf11bhA3WAdEQZL4VlS1h6OOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBE141F000D9;
	Mon, 21 Dec 2026 18:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876462;
	bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mgtP10fVAF+CD4EOCGugPQJGtD9XhNG+XVgbQXJsIY9demr6yD4rF9WAZSxSkvEv9
	 x/zXlneYMpW8hhiT31fH0OTOc5mvNStG5jX4mtUtkRRXcvLa8+02tupHVQHUt5h2H+
	 r1bxsTlDj6fk1/h+DElApKUVnMDMHC01Jqer99qTfO4ONan0t7o+0yzIdj9O2JzGWO
	 gaNAArbUy6a1QauD57aZ3lBGB+3QVpQbgS/JRRXBReY4RgwQWAKAyKT/8eySJpQ3qc
	 KQVOkfdEITjaDF7xISgiR9cZQcsF8MsQVithZQOMRHtEQMMbcXJG9OU6Yd5iYtR3DS
	 U8ET50V5lVFrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EC68563E5;
	Mon, 21 Dec 2026 18:07:41 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 19:07:33 +0100
Subject: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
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
Message-Id: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
X-B4-Tracking: v=1; b=H4sIAORqKWsC/yWNwQrDIBBEfyXsuUvV0BT6K6UHNWu1oJXVhJaQf
 6+ml4E3DG82KMSBCtyGDZjWUMI7NZCnAazX6UkY5saghJqkUhIzsUMmPWvfAinm+kWjq/U4KjJ
 iupjraAU0QWZy4XPI748/l8W8yNZu7AujC6FhnazvVcfz6grGePzAvv8A6FtJnqEAAAA=
X-Change-ID: 20261221-perf-readahead-empty-batch-32eb065b73c0
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876461; l=2655;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=2C20SLVKKqpTXsA/1TJoEfQF1GIOuV4NtUIP8VsEnS8=;
 b=VQJBAT21Wj5mqQlvu32vOkBj9JFOf9Di4Y629qwM36Ye9FwoFnMjEh1Qm1957lvnLATSmkQ7N
 H45km5lDN5mCHU5eqW9+hMDyKIHMNagiK6AoCgNQ5pm+EnROlxdUjYR
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

On a cache hit, page_cache_ra_unbounded() calls read_pages() to
submit any folios accumulated before the hit. For a run of cached
pages, only the first hit can have anything to submit.

read_pages() already returns early for an empty batch, but both GCC
and Clang kept it out of line and set up its stack frame before
checking the count. Check readahead_count() at the cache hit too.
This avoids 32 empty calls in the loop for a fully cached 128 KiB
request with 4 KiB folios.

I timed repeated POSIX_FADV_WILLNEED calls on a fully cached ext4
file in x86-64 KVM guests on a Ryzen 7 9800X3D. Median reductions in
elapsed time per call across paired boots were

                         128 KiB     2 MiB
  GCC 16.2                 16.6%     18.0%
  Clang 23.1               11.2%     16.8%
  Clang 23.1 ThinLTO        4.7%     11.5%

With GCC the median time per 128 KiB call fell from 203 to 170 ns.
A hit that does flush a batch now tests the count twice. In a
follow-up test with 64-page requests, alternating cached and missing
pages took 0.4% longer on ext4 with Clang. A cached second half took
0.7% longer on ext2 with Clang ThinLTO.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
I used a single vCPU and 4 KiB pages on a7074f67f842. I set
read_ahead_kb to 2048 on the RAM disk backing ext4, read an 8 MiB
file into cache and timed advice starting at offset zero. I took
the median of seven batches per boot after one warmup batch, with
8000 calls per batch at 128 KiB and 727 at 2 MiB. I balanced boot
order on each host CPU across 20 pairs per compiler and 12 for ThinLTO.
The first two builds used frame pointers. The ThinLTO build also
changed other settings, including ORC unwinding and preemption.

Replaying MADV_WILLNEED over 47 cached LibreOffice files on an
NVMe-backed ext4 guest disk took 67 us before and 51 us after with
GCC.
---
 mm/readahead.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287ed..a0cf0dada3d039 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -279,7 +279,8 @@ void page_cache_ra_unbounded(struct readahead_control *ractl,
 			 * have a stable reference to this page, and it's
 			 * not worth getting one just for that.
 			 */
-			read_pages(ractl);
+			if (readahead_count(ractl))
+				read_pages(ractl);
 			ractl->_index += min_nrpages;
 			i = ractl->_index - index;
 			continue;

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-perf-readahead-empty-batch-32eb065b73c0

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


