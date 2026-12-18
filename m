Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617403;
	b=yrsd4Zq+1CMY3n44Y52u5RbiRferV4+sRBoIlrm3R+Jt52Leq7v9UDihZ9cJp/c/jLx5
	 9LV15e5EtYM5shPS+drLw/oxIUFrVgAo5fh2uHmy9R/oBP6I9sVdaMjKCf5Se4+rVMjwo
	 YgGG0BLEQac5UCiA4NYrPTjBpvuR0m7M8+JoBQ23QQZXKSUmvbXVvP31HmfCi1qm7JGqL
	 UuXpF6EU1yx7dYqTTkEt4OvoJJro1MIYKOEoKF30ZZyS1+0IiqhyIe1prb7Jl7aS6yjTo
	 poMR7zOgBMkFIRi+B5NGzM4VYM7bzQjqw0mUbbZaRWGIOEn/g2RTSNrulIPLqJvPtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=VV++PDng7CxX+iVy/sNp0tvlTCej0QbeCpqzX5DppII3It84MH3mmqnueRBzSWkp1PW8
	 i51CIh+AkS1TZlDyhBK/e7/ADbWwMLoI39ZhhipiWrVtsafYcAQ7/e8ie+CfxtIjl0cVN
	 TZPKxcPZJMzhEeZNpN8irZu2kUB7DAXJFAebgxSwgWkw2VIH6TYXvgakMYhp13yDCuNh0
	 erRHgK6v2HFZoq0uvR5FFTPwVmHHDJknJuSuHg0bUK/YJZG5hT8dAuqWAAnHSZsWBN6qN
	 g1eUYlWkIeriY/90IZEGqtWpl4a5lCnkqa8eribAFgYXzZlxuhUF+I0utGs5vV7LCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRdf22Y/";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE24606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRdf22Y/
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365f9a04c5so26118501cf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=vRdf22Y/VIoNVZszBBdsKgrSN/TnLGxd7PW1b1iqtGVt+Kyb+iqBH3eufbSz/wdITj
         xrUa1iEn1ZsaRsr60yRdaGA/n2RO+hB7zaCtdG5UB0wJD6HPkTptzeZ2InCbiFctwnsD
         mn+Yt4G3xD5K3Y4iaKRL/lkAM7L+NFIWacbgZfCN1mkvui3zmzQ3fng28IOJQN4YXnFX
         L9BXyU5Y/UPfBjW47kr5l5FynQYiuYZc+J77ZJ3U8tmbsIpdr6oBhJJXB9ZGQpwN88Ky
         9NdB9AogNNaPOJnwTTXKH85maqSGGIXf3A/ATDOURwhAAyWAeuphAiY91VPtT7rmLc+k
         h9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=qRC+uP/zmV9VrgxEoHpxHODGAcZ4WCVUA/46ijTIFNxe6Zaz9cKUmdmhyvTdfZQFwC
         IKbscNqXcwY1HNTCcaE22M85KYTZ1O0XOoTds3vGN02iULjCGlGksgNhrUa3dZ5EgabN
         6OQPRTKDVL1ikdPlaG7wY02/07hAxKqSHPa8gevIhl7bqzTz4hlqLZpBIevfWOpWNhSc
         pP550T1Moo7FUrTxc78RVnCEpb9KBVIk57NhaMEwVPVtuy/HU4ewOREufTUX4kFYRJxq
         m7I8/6s8T2fLbmvqYLDpJAwqrk6ckMhI+0DeiWra/aKYcRiGmg1aEwwh1x6ZjluEUD4d
         0l+A==
X-Forwarded-Encrypted: i=1; AL+hErG8R7xDxC26SodbDxCZBJ1I+Bbx/7kda7SLpJNXEU90N2Ni3RaWqn6vhYupmjeR6XsVQJPSVDf3aPw/0N2y@vger.kernel.org
X-Gm-Message-State: AB4q+uFYndQX6HkahSV8RMjZ0K4pGF2xpZLdHOc6CuN7MKVWxOA5AULO
	pamixII2FLETbI7OArOSvfZB0WhmFYn+9JtqJae80tX4TdaM+xUj9zjg
X-Gm-Gg: AZFdTZdNMyf6XsY9OAQn7l1BL0WTJE4g2EJ86B+e7Ohoa3/kHSjOOUtvMNZ3E/MPD9r
	Xf4Ym9GLylhI3QQ3GpC9CMJrSyfCJeef+qyXDt03rjqGLfUF6ZcAfvJJRG5LvA7s018tfPQy2Hp
	RlUskzxQ04DYPP//jw60fdznYSmTYBXn+mVCf2TnPsDXPMcnNWc9kDs9ZPTgiufrEvGfhieDZ6c
	mdW+dmTWO9xVDBDBojzfIURcpEvihP2yuoOHpkYosr9XL7szFmJ7CIfsDVQ6LZWPWfc7kIZrHDz
	F8LeEk0/BWQaKgWnojhv16rYqT0vdE7OhM4FDw51p/wQc1N+xCJK+z+PGwa3FwZVlX8JiQxEg3e
	U6V48he3vuGnH9q0B1G0mSxsiEbhNI9N2BUUp6UZJVtVrH397EO9clcGlYj50I+zfSSXbhjs5kw
	KAgnRKraZnffTCMZIPNOsh6+/WETtL7y3cDfz/wFEeq2sozHelW56Exbj79gWVi8oEwtjdplVt0
	QuH/OgkfLWvuNmQ40MIgOzzRcQp4ym5fPHt+EIQ9dlq/V1xlrN3qlu9GyLsB7EhI4QwZ3617Vjr
	GNgZMRmREm6d+jRFHL7vpMHQJim3EcXZkTX6VKF5/YZq50FOQzwmAc2yZCNwJb68rJpRfLEBsJy
	jxjN9u41dCE0cO1aGpgnwYdLSng==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

