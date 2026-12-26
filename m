Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798259663;
	b=BAZw1JS3QkQAIzqvkRn1ujNHltYhTCifq9/w8JTb8ux6rUUXQ8spXtbV3eUDqj9vPsIl
	 uPL8xPbibUjVUcuc+9tpgMU7Be/xnA3DVNNZL5hoBCVi/Mx6WM9QT1YKobh3s3UFJJMeB
	 nK9CU1x0NuOUnGxXfe8/xaRgUFumUD9YM4RFGV6ffEg3E+jVK1xFGx6mJLHKkyNgCRjcp
	 82YOyDfNJgGwyBuSaNWvj2mAXwcJwofWMN2cUCsobyAnlhJZfhTEXg2Td1YM4KHCwrxHg
	 Rhdq4tXxfbH7F8LFQqEelAZ3FO2H5aQ3osnnB04SjIulvpPMLMXqo3fT2BmZXzEOTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798259663;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=ATX+WA+Idh4AhyJQdNlGG1aD4IXEwt1/BPkT/hqJ6FM=;
	b=h0Wnf9nxickcX6RimfAPSw9YqdC74Di2GoEJ4QlKy4dR8/3PNbyfDACTh8FohaPgVPEH
	 ldH8PRS9CPuVE0muK9ajw2VNdKRAAXJSOPm7b58Z+w5fjpsq7z3h9YjAvxGLB/WAKgeP4
	 m2SZITJntHV2Xc0daCezSY+nbGQtY4hdtWCHTaf+1R202oN23JGppf1/nhKyzXtsiZkvl
	 bzZThvxQsPt5EODbpvPhxLK2qWwk5BlyeasdWemn7UNiGEmcMOJrkBCyEL2Zz4jl8UZ13
	 ngOO1yVAjNIoB7ujcQaVqtzwVyvPcBGnepuo2y9fGD8o1UMsN5Tm0IZ3+AP/LH0ffOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astolfo.dev;
	spf=pass smtp.mailfrom=astolfo.dev;
	dkim=pass header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Mt+7BdDJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QD2jrx2M;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1620606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 04:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1620606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astolfo.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astolfo.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Mt+7BdDJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QD2jrx2M
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A4F8F1400147
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 23:34:20 -0500 (EST)
Received: from phl-imap-17 ([10.202.2.105])
  by phl-compute-04.internal (MEProxy); Fri, 25 Dec 2026 23:34:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astolfo.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1798259660; x=1798346060; bh=AT
	X+WA+Idh4AhyJQdNlGG1aD4IXEwt1/BPkT/hqJ6FM=; b=Mt+7BdDJnwH8qqYZXZ
	nk7H5Ppd1/hTpUfeKm1uHdpMqTFVLxmhqva7PRIg7qX+RQeQT9YrxXGFJJLNf37J
	Cr8b6VgfSXGfVo9Uhbg/RHFC7DFa/BZk0IQUbyrUeKc1VCJvR6NEyCth+Y3FHWL6
	WSisDMlHsY9BeeNlUUKT3hJQ8o+ZflWeHuudPLI1VuZ7WFnnV7+Te1FMSzwrO6/7
	ycYNQB0puR/bGG9F2L6qQzWptl8PQazLXsCId+dcEg0+GS/TXjMAFL70ZjaQiO9S
	687+7NzOJGw3cXN0Mt5G0GPeRSRZOHeASwC3shdW1CPzzdIsp15keDxk/Tdl6nhe
	OfmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1798259660; x=1798346060; bh=ATX+WA+Idh4AhyJQdNlGG1aD4IXE
	wt1/BPkT/hqJ6FM=; b=QD2jrx2Mh8oAqQdwj0IJZBMT/HN8jRon3wPWGssH7gEh
	rTUMFnPNyo64mtJtmxdoGfy0uvDc9rMR9Kmk7risxzLabf+TKZNv5UupfKQ3lPVM
	IlMxOrjrLI5OOn2+oX9e4uT3RnDlQGKd2H0kBcCVBWgwfzEzYr2BBRIknyTzBhcU
	NGd4oZMUki6SYwwETwaw9CZ8YzanmYKEE+NUab4wQoZf0gdiRmrPzTM+O8Szw7rw
	ncXZDLCCfnCfpJZEd+YnxHYm0gnMWv+pGoRI3WW3cIS4dDCAweG6clVJ6e2QskHI
	1CJ8gk2OXbaECGIY2G1WKAWdEk4uI5tBWxFSntrsgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astolfo.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798259660; d=astolfo.dev;
	mf=PGdpdEBhc3RvbGZvLmRldj4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:VGeR4R3KrgQnzqWsGGnQvVYnul31m83hvjJv3HrwycLfQh0
	37MPWeDObxWlgbYZhCkCCZ9B6dQVpQ0PY+CkMyqx3YYBPgFR5doKSps2oneo9BX4
	NK1kt/LXKF+DKMPtWiHQ6BE/FwgKo4BuaTN78G5m/aYW5jgAO1QlOSKShdqUv5tG
	YhVCZjtukZBEnZinUovf3xLqwHht/MDLCfNQItRqT2vbVEA0H42aKVkUvPwZEqEn
	lb7jQOw16iK+Y2MIQsgqwdKtnnk6KzK+gg4mFbeqB9m/PacFbHlPNbzK+LBnK/Pm
	t9gw9TMwnABK4trjc1j3D8adg1HDtGwCziRZPVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:LdUIfg/zJYurY/3fmZPXP9VSD/hI3pCpQAuXpAzKflI=:kLg4JhBTHRPlQRt5MLejVzBLyDe+LmvoRciG0TaS1CI=;
X-ME-Sender: <xms:y0Mva9TidPY6voMVUH5iDyJxlf8FiMuLdvsYU5Vel4lbw5RPlCqDaA>
    <xme:y0MvaxngjcKOyo47DnA97JfbQWNOb6Okv96yWp60GrvblgFeyR58ZBoUPn2hTIa2L
    2YHznX9wTz2-sQOzVVUW9EfQvgQUoACBpRlIx0ZvhJVJrFCl7NhSFAW>
X-ME-Proxy-Cause: dmFkZTFNrTLJIJAHKwaQ2TUS8NYJFdBuNDq1G7mU5qliYJkaMysTmLDod3eTmyiKAFzK8y
    nvOtV4Hg+ocFWwt9SQFgjk4IVRkqu/XvtZUhExFOS0I8V7l4U3Pf6qxnhgPXPLBGKOf880
    kSUtus7iClaazfrYPvlZKOFu0fwBACYLWoAiddsOmh6WN7YLdUlTRmyQWlbuxeqh5Du5xY
    NLZuQdpBLG8mOYVjv2h0G4uKv3yRW4nyCs4tEfRuxv7+tcm2w2E2IbmqG6Oeh+efAabaut
    iH+e8r0GtuPCRLHXqLRRivH+3jfBfSt10/NlWldxjs8sN/pXHElF7bdX4rkOvRgQNZ2QdV
    yUzV96zGBpaI7szLoMp1uM1gczSIpwO0G/J5ABRm37kQ//MQ1tP1lqbwt5xhBwoIfOx2IW
    7X0T/V+XV4K+mWWJaUZsFZVb5CaNcQgHE6HVR7mzygKoHyo4dP+dydkDzkUMbKzP9acgxp
    B4UWO6x0Q1ADo8zNlkDIy2aQplENNr9ftJ5UN7IAB0aCKAtBqa2BPnLzXxOLHstRTS6uid
    BOkPsVVlq+pSza4Wf+NUv+p89OqCGqTPIwzfqrcczs9gaQHE7V2WqHpY3syimiDtS8DmmS
    fUvEqkzqfiKiAT0PCHVJAScfZ5FulvYHcAfJtk0vqmhlfZUnP0KQLSUubZZg
X-ME-Proxy: <xmx:y0Mva02wwJFiHwGblirbtnF89yJoPOv_jMak3XXfcQdu9DMRkuJ2FA>
    <xmx:y0Mva3RP3jxr5GneVgw0pIiHyQz-ihaOmU2cjL5zdiJ6Hqs9c5AzUQ>
    <xmx:y0Mva4fOdAajcdZAbb5Ba5S1AaA3AqXixEsci37lDpxT5uP9tDfHmQ>
    <xmx:y0Mva4e_NYrNf1h2pvP9EqA5xlkhfdo8HO8KJ_C5s69BZxMtXysS_g>
    <xmx:zEMva8Da9CqivjEG5SB7CShwBG_OnmULTd6PZRNHWISwVhlfHj3tpN3n>
Feedback-ID: i353e4863:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6E46CC40071; Fri, 25 Dec 2026 23:34:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:33:05 -0500
From: Astolfo <git@astolfo.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org, vbabka@kernel.org, hannes@cmpxchg.org,
 nat@pixelcluster.dev, arunpravin.paneerselvam@amd.com, corbet@lwn.net,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Message-Id: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
Subject: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

When a GPU workload releases its buffers, TTM can keep the backing
pages in a pool for reuse. The pool shrinker can return these pages
to the page allocator under memory pressure.

The kernel reports these pages as GPUReclaim in /proc/meminfo. They
are outside both the file LRUs and KReclaimable, so si_mem_available()
misses them. On systems with integrated graphics, the pool can hold a
substantial fraction of system RAM.

Include NR_GPU_RECLAIM in the reclaimable kernel memory estimate
before applying the existing low-watermark discount. This leaves
GPUActive out of the estimate and keeps the reclaim policy unchanged.
Update the description of MemAvailable in the proc documentation.

This change depends on fixing TTM's DMA pool accounting first. Stale
GPUReclaim charges could otherwise inflate the estimate.

Codex helped investigate the discrepancy, wrote the reproducer and
drafted the patch, changelog and validation harness.

Link: https://lore.kernel.org/r/20261008-ttm-gpu-stats-dma-v1-1-8660b659fe52@proton.me
Signed-off-by: Astolfo <git@astolfo.dev>
---
I observed that reported memory usage remained high after a local
LLM inference process exited. On inspecting /proc/meminfo, I found
that GPUReclaim accounted for much of the apparent usage.

To test whether applications could use those pages, I filled and
released Vulkan buffers on an Intel Arc B390 running Fedora's
unmodified 7.3.11-300.fc45.x86_64 kernel. After three seconds, I
began allocating anonymous memory in increments, touching each page
and retaining all allocations until the end of the test. I did not
invoke drop_caches.

The following measurements are in MiB, rounded down.

  Stage                      MemAvailable  GPUActive  GPUReclaim
  Before GPU allocation             26347        947          50
  GPU buffers filled                13020      14273          21
  GPU buffers released              13069        933       13347
  21504 MiB of CPU memory held       4897        696           0
  CPU memory released               26441        483          23

The process touched more memory than MemAvailable reported just
after the GPU buffers were freed. Sampled swap usage stayed below
1 MiB. A safety stop ended the run before the planned allocation
target, by which point GPUReclaim had fallen below 1 MiB.

Is there a particular reason why NR_GPU_RECLAIM is currently
excluded from si_mem_available()? Are there any concerns with
including it alongside other reclaimable kernel memory?

Please keep me on Cc, as I am not subscribed to the lists.

Thank you for your consideration.

Best regards,
Astolfo

 Documentation/filesystems/proc.rst | 4 ++--
 mm/show_mem.c                      | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 7d5d3763d..06182ef28 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1130,8 +1130,8 @@ MemFree
 MemAvailable
               An estimate of how much memory is available for starting new
               applications, without swapping. Calculated from MemFree,
-              SReclaimable, the size of the file LRU lists, and the low
-              watermarks in each zone.
+              KReclaimable, GPUReclaim, the size of the file LRU lists,
+              and the low watermarks in each zone.
               The estimate takes into account that the system needs some
               page cache to function well, and that not all reclaimable
               slab will be reclaimable, due to items being in use. The
diff --git a/mm/show_mem.c b/mm/show_mem.c
index ae85ff955..98239387a 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -64,7 +64,8 @@ long si_mem_available(void)
 	 * low watermark.
 	 */
 	reclaimable = global_node_page_state_pages(NR_SLAB_RECLAIMABLE_B) +
-		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE);
+		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE) +
+		global_node_page_state(NR_GPU_RECLAIM);
 	reclaimable -= min(reclaimable / 2, wmark_low);
 	available += reclaimable;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 57400b0d37cb4c4e455b89a9631d79f5b0e9a9da
-- 
2.98.0
