Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181412;
	b=ViV4dpxkzTZ/8vY8OgCRYOOt4q7N8iXqZma/vDN58KNnea81psKFNcfdKu6uUfY1t8SE
	 pVXzinwrO7gwalQC+cyEqDQ8RlcPjGZ5z2mQVO7/afy9IQOBKJ+/ycjbPyDnbLrUKgp7Q
	 X1TgossrEw71jPZZnmtyoLa6Cb9dFn9HBPQY61tLaHsFfyN2DaFhsToYN9EMS1A9LttXT
	 G7cYKuEZrHeXmKHMfyyb6gAm2ZZc3Yn+TkepOCEPkkMncfG4k5gpwivNeWRGWiQjIs1BL
	 p8Vj8HEYvdWDKn5S79CemO4wxhAXVdLb+SWk7NrNEQkqJsSRofyeo5AT8J57d1o2p5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
	b=O76BjQsOFC1bz2qFT5oW2NWQGVBogdy4JB5gAzgv1DolIJkP9lpQmLgdTclunkZCv+24
	 2u6nzDXI3v7WdY/7ryHKkb5UK4qaLp3Ov6fYTJFl20pfH8urnS2ayZ/MgYVH4sOxTB5w3
	 /LujvK73AEk4yIQrr292QPP6NTXkVsDrvRDK5/AWw28EXRlUd2LT5NFLCS91LVP3fnHyU
	 ey+Am/r9x43gWz64QXRCGIwDhmaIY7Jek3+d4zedz9Fn/lqA9kx3a2X305+e7ljJVGlFw
	 8BMdFW+9t05AzYmrThCoeYHOX9KfhPZ1ohPvPfL8vQfd4KuxNsAuomx000xQWddrNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbqZRlOm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A123606A337
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A123606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbqZRlOm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso153532365e9.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181410; x=1796786210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=wbqZRlOmGI3Et/7Kde11goBqZoshwgqX+8fTQbLkysREZXL4xsNuVjQxcroAIsWioG
         UaL1OfZrGCXkNL+w8/jrGBZVmv0HPLED12RitroPe2A31tT1qptBXIu6bwWAG0wtkrQn
         eSvi74Gc2KVf/0ELZOoQAS0pB0iOd9hw5MtTC43VuGtZ1UrLaL8YPFcM12gI1fp5j92Z
         sHi1Tx+c5wCPWvYHx8JtlUx/GEMQjubQIbX4t3OHGLrVFEDzgRFFtTSTtkk/vP3V6N52
         cmzE4ZY3wqviFHheaU0W/GOuo3pN2I3i5eA489rAnSfYvjS8co7XqndaaNM7TV3e4XmP
         hDeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181410; x=1796786210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=Al9fjAxZU2lFPq/SABtcr7YM8w699d8oUJbyBbAvX7ncAQQRsnDskM2MvNf5lhAdet
         Oz8S01M6jmPxKWoVHADYd0H6rWaayJ5oejTZy0g4ui32O980388IPBxRuCVc0dH10G/c
         PEPVyDkI/r69Mre+qMfQhTNPwGn+dmmtHTUlzI3odRxI1T3qH+tC4LDMBvZBWryCkKJ4
         lEwdEmnIBerI188HKYzuxFNPZpBi5NzCchkch2E+e+JYlkL8HcPDehuFrWz1tUm+jUvc
         BwgtlB7LtfS7phEKHjS3u8X8hIuWcMmTnAlWrXxXs7HlPf5c3lsmNGKZZxPEoxv1mFcg
         tjww==
X-Forwarded-Encrypted: i=1; AL+hErGeLKbqekJ53lqjd4ObiKG7YHIvMC7exuv4F8PTM/wSWDfpzzgfVkRKOBH7oQYq/A2SJ3kjkW+vZ261qVRz@vger.kernel.org
X-Gm-Message-State: APuU4Z8C6+FbJkgSo2ETUAA43ndSO7tM4r4MkmeSoWiSKH614Nl7LtYt
	1cKfuW9bzSwW+maz5dxRZKIsAK9hgOLvhyJfnzZuF4e2n5GKABTyVIyU
X-Gm-Gg: AZFdTZdlmfhJhvNp7obSQWBxOXTVkcfTVilMhg66zn0PN1X/xurTdNiqyzM1kzkRE94
	5q/PmxiCfPuarzTGZYOISy0j+wt/DS2W3MRZzp9qcaTIn1TqwHAwOJX+SNB6WCQeqHm+HG0qs7/
	Wa73BrJNWTj4e5lVp43+/JbRkuqU8Zey+bSxwGmzwSrgXNwaSW9IeWV5xiarYTS69Kv2Voa/wiI
	L/2E7UEYSQjr3vpYO963/9kCCJsa+dBGF3tU59kG5sxvtqT7BD5zGKYRSyxcixOa0uUqEsa4cP1
	3wxCicOAENUkXSlLdZoe8jDIcJT3JzFDYAF8g7jZ3TPUOXy5+m65Z2/54X2nZtt4uDiVZAM2mi+
	IxUP8hX9PfIFovX5576SH5u2i4u6QjymSM79D5AwLR6VTuLUo1aIZ3UhW5uF6GI2edXIlDjpge6
	TOUSiW0KeVRZnTVdTYwft9/mnkYJTdxO24tpjniZpadiWriZMJ4V4o8q7Pp4U3cFooxJuJ2NGkJ
	NDycpbBZoqg75qFC/hMGV5wLZRSc/TJMq0hGFfX2mxrTl1RBftcv1cOR8/jnPJf5kCi3i1zExyx
	kxcwb9RTmeUxNBhTuuFY8h7O636cRm8dASjW8g==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr629318895e9.14.1796181409549;
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	cgroups@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-mm@kvack.org,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev
Subject: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:16:21 +0000
Message-ID: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert block, MD, NVMe, SCSI, ATA, MTD and MMC code. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (8):
  scsi: core: Add dma_boundary_page for page-size DMA boundaries
  mtd: mtdswap: Initialise mtdswap_ops with a page size variable
  mmc: mmc_test: Allocate the scratch buffer with the test buffer
  md: Remove compile-time PAGE_SIZE use in md, dm and bcache
  zram: Remove PAGE_SIZE use in preprocessor conditionals
  xen/blkback: Size indirect_pages for the largest page size
  null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
  drbd: Use PAGE_SHIFT_MIN in preprocessor checks

Ryan Roberts (5):
  nvme: Check the DSM range buffer against PAGE_SIZE_MIN
  dm: Initialise swap_bios from the runtime PAGE_SIZE
  virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
  ata: sata_sil24: Use flexible arrays for the command block SGEs
  mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required

