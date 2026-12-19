Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=DO37YuvYh31XgSwiQF1omFJoBEwCAw1VST3N4XAL5fxhS3ixCbKvoH92w/YF41qL+cgI
	 KMj5Ynx2no/WDwSmZGNytIZ6f1lR9EYV/++nNiV6AVDJcjWTt8bqz9dupZmrEqkLw/zQT
	 4qthhiZCK82HMjfkd+DFYgvBhlP5ljRIo/3igZ7Hr2XI+p+ZwH93hflc5A2H6wBFPxWay
	 NMHwrCJpuNxAGcHgbBB9sZotY61wwK8+WuIT4F0Svp0STf7bXAM6j4sUabnHg0i58DQYn
	 jILvdlsKdg0vdGdWFcyMDuTy6Fk1tpvE6+m84gJ4IjxpvM0Z8oAFYuwu952jd3xfQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=lg2dZrB2qI/SzoyFX+j4wz6AGz7uZWKeV/Vi7pjpZOOkPFRXUQDaGVl5PfIENapkAA47
	 mW9HJUVMc4shsaH3cUTrxKOlfgGUldbdar5/+bWgz9OqULzMEpN4qYCQ4+anuxHuapt5L
	 saVg/Malp1veqpbiwkFt4JvT/gGOwwk+UMtVILKowS3Vv6jO7kfpdyauqd7f36ibnLP5+
	 ScWx8+Qj1n9LCruxsHtLAcSfUcO9XVoekxoXoRjjahcYuOfcabULr5ftyIcLCQ1/G+YGs
	 SLNNTfW5os6yO2VhE3Fdj6+qZ+JF9KfN1Niri/7tJa7fKAAJ5iJPnQXpMf97hL/+lsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45A8606A33B
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45A8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so402145a91.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=rTZw78C8b5oVnVSIllBVkZZsUwoiGZgKwlWl8Z5e+f84N5hmD3Uqx1plgF06Ol7haT
         JZqMmhUucPq6UCfjQiOat6oKrowFE4fbz0nxRq0kJEyCXqE/F5mRObcIskt7uKJ71MSc
         A8WvwzGSRPVc6gzEW2GzrPIUXdOXDVtX6hY5EVXiMsJUIfItNG4przfUQlmsnKjX4pes
         PdDc62p3FPM8Ax0rjSpW3Iwq8T7xwAhQCIt6D0I6pPcHPAZ7c8bI+3vxD3RpFAxjAzdA
         R9tajDTybk2XcFar8aOWCmDI7KDtY2u426s7ymBRongF2r/TVF9lUj9jlSlhL5q2pTx5
         9Afw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=xWod1ncq7elF6RkKu2J2pan3eEJI893KTxlnrsOA3jTqme7B8kB6DwX2odwT8fYHN9
         sSRwBLEGz4j6/DEYJjs4TPOjSIb4dlYWnrRti3C0lZC1xCDy1kCQOOfP9L5uzfhTCJM2
         O5zIKCywy3UhkpXp5qEBv6AafDtVtFfpdaZ3f3XCaW30sWLkFk6zqfOJrmg7/CFd6Cd/
         7aLAMuW7CP/HAy6+LxqGNjmSOSyCAWAqcRz80NCZ6vm2ew7ZZVGBA3ZK2OOCiSxlemil
         c4SLKqAKDQ/MHKUpu18ILB2xVl93pPuV8IH1v6BjzradqkKKPtHbksMDk6U8DVSbKnyG
         dEVQ==
X-Forwarded-Encrypted: i=1; AL+hErHaNG9Z+ggOOOFhNf1b5J9kBdVu2QaY2ojYliavjfIUqibhQfZ4A6qfpR3FynmnJbbDERcUJELoTTLsz1sd@vger.kernel.org
X-Gm-Message-State: AB4q+uEXbYynCXsuyDWf+uPDSmyf5bNg9N387pXrA3rjiBPCv4hmSK2O
	eHsv1gWd2TW8DyVjNANIDDRgdEn+C0LCL+W/4M25SID9J88U31cfCd4rpbvaAgM6
X-Gm-Gg: AZFdTZffqj4kW0QQuG7lYUhm5HEefxcw0ZRuNKj/86egI3KGpupB66whbrQVjUTH1ov
	YvYDzmqks2DnOmNmMR0e2UtdQQqAT6AfCVpd2fKubpaLsLQpTR6NCgR+nkOKC83angEOkCar7vI
	HKNTnTODSxP/eKL3N8/o1GGY6Bzqfoo8yu1nsM8YNFnY1eLdrxWFxEFda1xmBj7JyGiTiOULKD+
	VB6S0/bJ5X6dBu6llKjyvw5wK48LZQL9GFXSn+yOpsL+kXwqVjHHuF595Nh1rqc4f1+iq74JOLN
	2NOuDF4Ft9vxwjRpSdH5JHNT2oeEPD5JjL/LZUHxsmCtMAbLOpvWoFbDygohWp9/Wtzld3OjFAl
	4C8+sJt2SEyvtHfCWoptIv+yFw5I7ap3sa8MrrqD1e0uBA3+2PZYxlROotkJI7BzAs8getWETSx
	LUNJBh20kTNN3JWIZPEKXKRPlnyaTI5z7Bt1HFzjXm+sIJWt7fwXBJIYbh2a+2UwnQB/1UV76tr
	UIfk6u6XvH5osbqEQdmNh3rfweoxpMV1vsqe2C1aECYoyI/jl7mkh5u/GK6x6q/eUI1KospeQuU
	CJUgYoS+wZpzN8erdaAyTB0ZaQ7k94HLZtt2h3W4k0/k7Mesw5MZMo0qczCt2A3jAw2EYyQ6Z4B
	UWnb9l06i0KUthTUl5Wd3SD0zuw/Tk+bn8+Tx
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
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
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
