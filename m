Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863383;
	b=HVOQinTvOov9uZHFd8D4mEfDw4XhA8xWSBqAZnPBj8QE0GaZAu3p9ieIsNVjp3ySig7W
	 OXYVYysb7NBJYHeQaCgpNobosVMPBzCyMkGIH761mO5W+t6DlIDXeBcnqyW/m5r6jb6rY
	 WwBRTMF1L8RjaL0tdQLKO9YS08pJJItHmMr+BPsJMiHejupHoN6JNSIkjlTW0paDjVemw
	 G7bGj+5KaegmbZb18WiLSBvG0x7YC/Tra8XFrSjRAS77Jas3/q8GeDN7Jk/w5W0K+Tb3c
	 8MN0Pqcf9QDL13pNrjDWQmzJ5gqeNd5msv999UiTgSATNMF2febmAmlBlg86vCLYpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BsKaX5rT7VZNuHy+NDPNdJRH+VxtSmWhOF15jSA7ek=;
	b=jxO6/qCggFP+IFzOuU+8c+ejHuysOx6kQLIneJ5M+NuYKHApyWm+X887+Zd9OijvBHGv
	 tdrYyvvWcyy7ccAZ5qYVc3vUjklrPrLaWBeUmQpm4RS26AkRQq781AkFBdIUSa+XPzFFY
	 Nqj1BhjPWQk/TKXqi16Ih79r8crGuyA+yxn4xl8ko/F1j9PEoljE6cDJ5PkgEjiasiau8
	 fVCHl9Tq50sSChzOeuTsollIEbW51Y+7f0XyCi1BwnYJHd5/GRdswAuVqDk6cIh9f0f/O
	 4TAA1hi2Q1nFQe9E/z/eWuxlxVIpNza8iOuC9VzXNXtvzLeYqYtVNO6pgcccL4CAdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zC6t61ty;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEDE606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zC6t61ty
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7244a79e1so1855475ad.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 06:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863382; x=1798468182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8BsKaX5rT7VZNuHy+NDPNdJRH+VxtSmWhOF15jSA7ek=;
        b=zC6t61tyqfLNPaGN6uyvpYf8atStPfBDvB6YbEKT0VddV6W6fgU4R0/ZIOUE74j24l
         oxM5k2p+gR57Au5rJ7+ZtEL/ZWiL4+zYEGrjOGcW1XZS3Qom5qnVp1Rm4tjQXLi9qUyd
         j3Mc8GRtmSNk7x8XwZ02wrOMCd2msxpSXSf9Us6jGpjn/UOskGGbMEWZwDf/BiY+CenJ
         5MoDgm3gIN19oa2twNqbqWYA4FlbFy2ja9BO9gakQxtitlhEdNmpIXbc4WulbjHbWUCK
         cIjG5+Nw1IRzBTlUnslxfd/xxMlEhZXj/8wyvjbtWjqH1lz4uNYSldvHvefjAaBW4IBX
         OJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863382; x=1798468182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8BsKaX5rT7VZNuHy+NDPNdJRH+VxtSmWhOF15jSA7ek=;
        b=hbN100AxsF7nWVZApL+3111zmdMC3AG8ktuEqmTVIjCD9rkw/yftQubSZHo61WKOqW
         HnYeaFskFZgO8K8K7toN1CUw50hWrRXZj9IjZByVE7MRkpr89Gelk7QDa3GtnBBKoW+i
         XPT4ncrr7wNPV1I9Kv0+NQei1k2294wzy+TZ9NOSlwghwWBNFdz3t/86HliGryQD6xi3
         aXXf0XMpL46be48XzPTrw7qI67gy+xivAZfyDR2hJqqUQDdGokhS5fnlQHh9ud0qXF15
         v3vMSStWprrS/elquVlOJGAP6u3x3JWMqqhLlGaKyOeuQ8IR/u87McEYGYGwDFPdfsZz
         vALQ==
X-Forwarded-Encrypted: i=1; AL+hErHegAvj9jwSR/O3SafHIVUy2klgl1hHEO8b1RNOVLLNs/7WuloUxVclMVUb47ZjBfJCoabwM0SiDI3pUD+q@vger.kernel.org
X-Gm-Message-State: AB4q+uER1j2X82Y2+obHFIHjKeXQbaNYsKEqnz7+uSr+Pql4eD87vBQU
	/I89w0UVxpaOcA9TW8szwo+1FEt0QlpVZ8AEPKZrSFENqQ/OzYb/GGwV
X-Gm-Gg: AZFdTZd2mzuRhKGkiQpR92dTCW+uLt5b63FUe7DpHoqmYDl0/1gvnV8ahyJYVL0OpmU
	bFQxCKv1gqCRVX9CFCYJwWkI/YvvZVtTycM7kqXAQaNSpgol2Dn++MO4hR2YwRmOIhqfLb5RNru
	v8ZPgmsrQWnWMr33inyHsy3AmuYHfNcBjlnfL8O3voYbFTMYBIH4XVeika436XKSKHjsnlrdRcr
	YGbETq+F0+qPU9r//8xuE81QVYwaspSYhQKDJ4o1fsRjRXHVIZS6jHTS6AAh/Cf8kr7u1Y3ehxr
	BtVcSZfV2aoHylpgT4C78Sm1V6yMgp7t7s2B7kW4c2P7hlThBGa4yYz+GlqblVLoFhkJY1qvHWl
	hCw260k7JM8nPq/58lFw5STORCqpGQeSQJeWTA3sWCfjnGp6NSQXRt2s38/gdVwj9F2Kw79QnMO
	AzfMi2bgutwpIt6vGaClgq6fBhGC/T1CvI43zJzRIbRXhypuF97BVBa7aZcgCXrMrnX9llmtQHm
	KH3Y2ntkUY/xEE37WVwEGfRbg5EP5IBAWCjeAEhlDcLdZNA2y3ZAb1LgyLtQ8xrKk4+E3bsdSol
	EzoShOUYG3Uy2DoMGKIs/s5O79SK5JqsnA1YiGFVSXk1KdxECiPE8XTi1DzczQweaQ1F1nF9fsM
	aiWTa1R2LeRlpEquYVPLwGZxdci61P0NVK0WX/lQ=
X-Received: by 2002:a17:90a:70f:b0:3bb:7fa4:6657 with SMTP id 98e67ed59e1d1-3bb7fa467cbmr3937814a91.3.1797863381984;
        Mon, 21 Dec 2026 06:29:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm11945034a91.16.2026.12.21.06.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:29:41 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 0/2] affs: don't forget the file system type on remount
Date: Mon, 21 Dec 2026 22:29:14 +0800
Message-ID: <20261221142916.6723-1-zwwe1f@gmail.com>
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

affs_fill_super() reads the file system type from the boot block, sets
SF_OFS, SF_INTL and SF_MUFS from it, and mounts the directory cache
types read-only.  affs_reconfigure() forgets both: it replaces the flags
with the options of the remount, and lets remount,rw make a directory
cache type writable.  Both go back to before git.

Patch 1 keeps the flags, patch 2 keeps the directory cache types
read-only.  Patch 2 uses the field that patch 1 adds.

Tested on arm64 in a virtme-ng guest with KASAN and lockdep, on Linus'
master (64d0b2eb8742), with affs built as a module three times: without
these patches, with patch 1, and with both.  Ubuntu has no mkfs for
affs, so the images (DOS\0, DOS\3, muF\1 and DOS\5, 8 MiB in 512-byte
blocks) come from a small Python script, which also checks an image the
way AmigaOS reads it: the checksums, the hash chain of each name, and on
OFS the header of each data block.  On a loop device, for each type:
write a file, remount, write another file, drop the caches and read
both back, then mount again and read them again, unmount and check the
image.  The remount is mount -o remount,rw, except on muF\1, where it is
mount(2) with MS_REMOUNT and no options, as mount(8) passes mufs back.

                                       without   patch 1   patches 1-2
  DOS\0  files read back the same      no        yes       yes
  DOS\3  names found                   no        yes       yes
  muF\1  owner of root's files         65535     0         0
  DOS\5  after mount -o remount,rw     rw        rw        ro
  problems the image check finds       2         0         0

Without the patches, the file written on DOS\0 after the remount has no
OFS headers in its data blocks, and the name created on DOS\3 after the
remount is in the wrong hash chain.  Without a remount, all files read
back the same and the check finds no problem, with or without the
patches.  dmesg has no KASAN or lockdep report.

The check also shows something these patches don't change: on OFS, the
header of a file lists the data blocks for the rest of the last page
written, not only those the file size needs.  A 488-byte file lists 9
instead of 1, a 5000-byte one 17 instead of 11.  affs_write_begin_ofs()
allocates the blocks for the whole folio, and affs_write_end_ofs() then
sets mmu_private to the end of the write, so affs_file_release() does
not truncate them.

W=1 builds of fs/affs have no warnings with gcc 15.2 for arm64 and
clang 21.1 for x86_64.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote these
patches, the image script and this cover letter, and ran the tests
above.  I reviewed them.

Chung-Wei Lan (2):
  affs: keep the file system type flags on remount
  affs: keep directory cache file systems read-only on remount

 fs/affs/affs.h  |  2 ++
 fs/affs/super.c | 40 ++++++++++++++++++++++++++--------------
 2 files changed, 28 insertions(+), 14 deletions(-)


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.53.0

