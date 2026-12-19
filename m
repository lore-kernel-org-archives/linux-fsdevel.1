Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=fOuIgjmUFuzxO0+M30+8MDV1BRjm8Xs6u5tgxhIYWaevn6fs+INsVRkfCubx5OKLEbIi
	 KI/4oH3eeoOkLRtvXqS6H0hTZwhWNzY6Idv0GuvUsr/9OeGGYXzeeSYq34g+9+iV4mM7G
	 C3D/ld3sKlxRiBe1YhxwUOWC7Nn+Ny2VzynbEUtYP7j/wMtsKjJOa0hEu3RhpiRNvgdMJ
	 DvlF2hEfXeKni3cRvAXSfkdDYej57GVdRcQF81c6W5ijKNLAbAziL4VijJzAZxbLdloS6
	 dnyW+ATYTmg9vTdCSLiW0bLfhI0XnXnQbzVvviIyZvRIcbzPggQ1jLDXfAc6n4AXBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=dlLBkQzR8+8QmtKhxyeLH6/SUznBDNH00PtHf85KvoYafmAdngY7MLTu70jgPyRLBHhV
	 pPCajM1czIHug0BpuUzT00Kzusa5vUGqlLN8htxR6wul20WVqrnumgGvK2z0WBH0jdl/7
	 lqKrKcqxNFfnBQvl/sH/czELXesAF37vR3+/3C4XUzVe8Z2SZTf57yablPqEcWrZgVOW+
	 /a043MG6ZG1yPcfUMdZWm0kCwN0KHLb86wBlEVxhQrJge39DsohPuN9uP7yPpkrkAyR5W
	 4367uhD/rOz7tTpKR5HvMgTQWupqoSBKmNUy+qYOfbDFp8n13Ut9OQX8yvdghemLSvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12DC606A331
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12DC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f11b4d6484so3936865ad.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=nB3SNSmcfPVGd+214esvK471jYPPllGtNGpyAA2us6+BBorPlLtlKb2lCd2mjRHQCt
         CkpIm2RZ04VfXQINdzQ/b7T/iHeEw68wI6hT4UJjYBTQb0PNA7e52sbEUWnCgIuV3OCk
         p0hKWYpFonrEIC2qcVIsAdD6KM+OMRtg3W2LEtggYo/Lq7W62/DgDPBiAtCpm+QutmSX
         0I+r9z46n3BoNcGbMuvUOBwRqPoi11XsecNPYCL7pNsKrdobz4dzb8xZdKe5HMKRyNe1
         CHoafnshByf+iCDrZgNvDF+5gns+0xjFZlR/W64WaMyothUb/NDVD/m3aoP+srHRo7Vr
         liRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=c4Q81Zvg6Ce5W8InN5+rKfGXChwfSyTWQ+FAFWH6PknLQ48b5QbcHLQ9bdT7cschCH
         SBwK9Qil6cHhk6VKOoP4iULFG1revBpiQ+qhJYAxaFgjA/1Ti3sVh7riBNwXMvvH+96m
         /hSEkPpP91orvj22YgDME4pbaPkgLc9kgqHIsv5/Yx3nRqbDZdJ1Oy0W0c/QU3FXpOXK
         1OOfJ2+9unKvJe0UqN1aydn/N8vLn2x+zbTrynS4rWDYnlskAOjZBaGIHwAt4+8j/wwV
         grC24cN2Q2UIvm7A9EfUud+vn4iLTaPExvT7dc9ToNZu79FrbYe9WTLAR1mY7T28Gy0S
         8eYQ==
X-Forwarded-Encrypted: i=1; AL+hErFudXV8UemAc0K5DzvYLjFkWQkNjYbgAHzTauUWeGs8cg33W2fGaRJJx7fjiEF+W3Jj+KiRr6olQUbGGqnK@vger.kernel.org
X-Gm-Message-State: AB4q+uF6UK6lO4x3IxSqlZFq9Qr7B5PYLEacji8asiDs2+5s4/VFWNCW
	vL2GkdleZlSWvoBkCqwB7Bw4m+wcqzwmWtbuvwmVTqnah7zW2B2yGh6w
X-Gm-Gg: AZFdTZfrSTlawWwJgCtLTVPg3qq5cWFJbQt7ILsuNT4UF839Iq1nDUbWXbldl4ATj1N
	ohLWJvSL9o70InXWdMYZHJn0oqD+biddnCfCVFUFkHSKoVxIxvBYQJggMWTqXOD3Iv40fxr62CF
	ih5wNgapiJKGIt0dzx2+0x1fbrte+W4ETb563HOtAorICYyJalzmQh6jpvxnaoBy5t2/lTPr/Qu
	6UJD2lTWUeKaGCPM0bwuihhcPLOfIc7GNnuFM785RxRsjbIR2M9hlT5gXDenN4No/Nf4nFFYFhY
	Xov27F6l5hYwUaDbe49geDkSshSFgd1B5+9jJQNT7lT21c/wSp3G794/Yt1JhurQgerRzYgQTk/
	VNVvA3MQV6zCqXnJiE8MykfGByZENIDWovuyBhAeQwh5hUC0fVKHZn3t7iSVJW5asYWSxrZUt6D
	HYzk+kgpGLIxnN4y4nUBr87qiAdpOH16eZvBVLfbql3RpTDOhcBL2z7gfS1Hno+2QTKXXNTirsa
	WfyDilJgt3QImyZWX/cCtDNkIKMrebMNlVhlj5NbODTs1H/o77Y4yYT6sfWeO7wUXnl21UuWtqM
	7Y/5mOB8EB7HVHftW0odbMfWSjk4EWJDjWLdP9oySHmfgSAFlA5vUe7jKbzLjTFj+GLMYjbJumv
	jCXl4cK7iehukDhXvR40OMBZ7o8VFRrN9swq7
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
