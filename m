Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036214;
	b=cqBBNrjlI0M6QRdPm+QGIMZffm8xk7hezB62nPUVLjkvBDoJXIVsD7DEDsA8kCxX0+9G
	 WSkYi82A3yOxUkB91yHPRht66eOpEsSEbfEXSvxd+KsZaXmfSgl0Dun+SAwZiJTL2o6iU
	 IkUMysmr3LY/6cp1aTIQFVpCNiwuv/xzgkkWNk34mkhdjGFE93AwRs/dOvx4TdDEYhF5T
	 VwSQw7KH3U2ELld+dwNFDjjeRTz1i1ILNFsTa4TVv2QcptYt8jlnoVeMEu3C7yMxzE8X7
	 6dxyBNbrmGcipERx4f468iWBVWINZ5QGjXBYF4msfJYqjmPWE7k4JseIHAxlKqr1mAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
	b=enZhyBsxhseWi9IYUKUDztGtytuLIje7qe75G2Pv59H2kgdNJbBaveB331vUpjgZAuUi
	 55dLdGUqXZfaycoRJWMCvNwGI1sKoNeK6CsTF5rLTIJSx3b02m2xdm8wX948tfLxTxzPu
	 am6IH2qCslY8/MYt+VSuA9cKESLM17hsURIlxwAOmIuiDsB6FHcWjuTMtOw+XoTKtH/z0
	 d6jTmMMRBV1MQOgVujDnPlZiDAWI525DBpy2scPKEeidgUsPf2hxh/BvnUZWD1YaKGFx8
	 TTvJGdj3qI2/cHy3Tzu7gXFn0MdyZZaIy8yr7T1KZbAzq7uG7A0y3RPaEJfWLHvHd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qG3uHs8D;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3443C606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3443C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qG3uHs8D
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67583c777abso1453192d50.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797036212; x=1797641012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
        b=qG3uHs8DH2D6Ft5ke2V6wNxqqLEFqPP68tqP7z+2ARKrR2AcXYN5jGTwRymP9RXeT/
         A9bg6TUa+DPeiPuWqcikORQHKk72KorD+O4B/Fb5f5dq3lyftia2YBg8KElhnB3tQ64x
         2d4UaSj7jGRu3RyGA9HgHaHDsBOy0KTALiJM4ETglwn9J25LXMeFpVdlpXYi+FizC34F
         iyOSOrrSkm8Y3GshdSQT2zp88Smnttdhhc/xR1kM07J+znBEz6uR2QRDJiaeYJmuy1mK
         EFNKpDR3U7Pr49De5dZxT/e0hERIHfELBYZ4HSjwj6mEcHnyNjNad5AMFyft9ToSTzL2
         RI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036212; x=1797641012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
        b=T3Wj2F3M291gL3gpO599VN2s5EBRZpghvTByDvZUUcKbSb4IgEpGk/KIKjwPrtE0YC
         C8+BCs75vcMZjrmsJG5U0Y5m0BR4g1hsHoS38Y48lc9PRzVGZPUIQLVmrRkgCgwi4+Tr
         fAcZMsE1naLI7UgXxp1r31T0vaLx8A1LuWOFiuVmuQPqyCiLK4Du2xG/lR2bcb6hzAGp
         WCOaDsZkAIPkGd9guXQbsEy7BX1c8KfveA+N9bBYjL/LcNv9nEMnZCfaOewgOgVozyOt
         pGzWekm3uos5qwjqtHwf7g8qP+HKANAHujRrpUGULR/NSSOYNLE/RCxcxHbRBoK8mU8e
         8gFQ==
X-Gm-Message-State: AB4q+uFZGDzUbWSlppk6PxHQDROCs+aPKALQgdL8bjYTK2Jo1xic3AS5
	w8AFE0Yb4M+0sqft6XBxSS2eArvEn363piK2u6OphVea8o8mISL1XdPnOqTCaIsvGeY=
X-Gm-Gg: AZFdTZeT9e9/MO3Ty7IjrPWW6AJjEC7iN9lqBhqmGC8gqWF0tNHzk7Br13Aepaztkkm
	GVi5NgL+p4R/sVojNlhKxymkDcBKlbZPsuEdoGUMMphQg5Bv/WQ+IUUy4LAWdqczufXE+mbbP4B
	nY5LOOR/nkiDuWWTyIsHcj1cztqCK1qleT5hKiXBYdQc4uA36HqhI56eqea6cywLnmDXP8M76lp
	dvGPePqepZXz3Vfq3u8Zv8OaVFkhsCLdK2M0u5LR2a/J+hVnqoXeSSAVb2AvPNEPFl+n5XNV/iz
	jPwf4DT+C2dFZxYcFXT2C7z5BOZHFFOOEtJ043FHzmWpW144erFRtJ/CmLdIY6BaX7uWel+20iy
	AFpF5bodEPHKF145RDb/RBeUklJ4rmoc4s1FyA5Vs0wIOE6iyJbuY5mZvRh+slovnGtxTr0Uhr6
	cgjxP2efsOfQM+1kB15nsCL8KHI1u64Yix75qslc1RDtDReZvuqqfQOzIEwwlLtkaOldu1Ta29G
	OpLYVRIFC7PjTUnlqfmwW+1n6+87zHTKP1Q4fR0ehtQToNlPdMFl9X0yw7ClmE/H8QJYbWu+rqB
	fjrFUub/R6Zgd8Wn2NNYLamCw9TDP8jU8+rBYjCfb+iRA5Hb3rUhCHLqMXTSgKJgTQiN7Wld3zD
	0hHjNs9MaoFVdx5VT9fgmCd+sWEhZTJSvlNJvq0jXLxnIFoRFh23t+xotlk85hjo6ypwuJA==
X-Received: by 2002:a05:690e:b4c:b0:67d:b5b3:b9a3 with SMTP id 956f58d0204a3-6805e9b478dmr418752d50.42.1797036212105;
        Fri, 11 Dec 2026 16:43:32 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b9ae0bsm1986683d50.23.2026.12.11.16.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:43:31 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfs: enable cgroup writeback support
Date: Fri, 11 Dec 2026 16:43:26 -0800
Message-ID: <20261212004326.2228105-1-slava@dubeyko.com>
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

HFS writes file data back with mpage_writepages(), which already
associates every writeback bio with the cgroup that owns the inode
(wbc_init_bio()) and charges the written pages to it
(wbc_account_cgroup_owner()). Its fallback through
__block_write_full_folio() does the same. But the superblock doesn't
set SB_I_CGROUPWB, so cgroup writeback is disabled for HFS. All
writeback started by the flusher or by fsync() from another cgroup is
charged to the root cgroup, not to the cgroup that dirtied the pages.

xfstests generic/563 shows it. When a file is written in one cgroup and
fsync() is called from another, the first cgroup is charged nothing:

  write -> read/write
  read is in range
  write has value of 0
  write is NOT in range 15938355.2 .. 17616076.8

Set SB_I_CGROUPWB, as ext2 does for the same writeback path.

Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfs/super.c b/fs/hfs/super.c
index f4983e39daf5..11ff43fc5cf5 100644
--- a/fs/hfs/super.c
+++ b/fs/hfs/super.c
@@ -345,6 +345,7 @@ static int hfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_op = &hfs_super_operations;
 	sb->s_xattr = hfs_xattr_handlers;
 	sb->s_flags |= SB_NOATIME | SB_NODIRATIME;
+	sb->s_iflags |= SB_I_CGROUPWB;
 	sb->s_time_gran = NSEC_PER_SEC;
 	/* on-disk timestamps are in local time */
 	sb->s_time_min = HFS_MIN_TIMESTAMP_SECS + sys_tz.tz_minuteswest * 60;

base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
-- 
2.53.0

