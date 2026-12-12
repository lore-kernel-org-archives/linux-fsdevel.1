Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036224;
	b=SGOh1x3b7K0TX7rDqqji8i1oqNGeLBQEDRi6uacUp2S1IH/xIEVRleIqgMDXtrisoxpk
	 XK1gvfdtLrPZlYPX82qKpQQ8QBmKTMjgFlFjF4qfpw2rHc3ye93y/Jtv4f1WKO3ZkVN3+
	 OsfzFeshy2Q8FDdYLY/YHshjldY0biZ3CHRIquuCKgypZ1Kldi2infpvHPYFhMAAiKZ5E
	 3G0wWYSAKBEv/JCnwEA4zpxpqD0V5a4XKDnYBbP09DHAWjO8YD14nZarKNDWzub3Fqoxn
	 THzX/JiGAWG6oJiZzsHU45hLthuXc7zJ1kVNJcMx2Gtt9Zty20oJFIpFMdwrCNrS58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
	b=3HXerF+kZT0wc7QAjWnpO/xt0btiHybI7GYXmd14Y23j86ABD6PorFwT8YeLcZyflvqo
	 xT3wHXwee8PHVa/ag997SQZvQg2IqshFj9ekFBkgancovbFDTKC/zi525uSlPbYQ8HRqI
	 x46omZguYfA4BKbddPw5HkIo/E91pDxhYJkb3rxmn/kSCdkqC6CBeZGzCcaWm4NTqt+vX
	 YcoDMfUmoNIO7xvKkWcT+2/FGd20f9E22dJobslhiGP8waU5vP7FHiducvHLdZ4n48z7m
	 ssIHmdlsRxWvpsuDMD8TAY/t7rsI8k2BYEL5EejO+AkuL6yysMRysVvpeaQ4p7Sn5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUj6mNYN;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A778606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A778606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUj6mNYN
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b595601695so14540907b3.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797036223; x=1797641023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
        b=mUj6mNYNA/UPgERsAVs7ZLLoshWaYL4IxaUvYhsfGHmnqNRTLfjYrGuyKTnV7an/xw
         LP1Bc39kRiF8H4QDJN1gs4k1ss2mxM3LV+Ps4SIeOf7mTei51nkM7BJol53zM3Qjbtc7
         u8BMIxm0hoo+HuuNaVYeSJi7J7preG3F9ZWju66nUODSJDvBuNdDNwp3lu8Fi/ZueKfV
         gYwQYv9H84P/YmAYTqwTsdMq+SD6yJaGYDg9fcDQ+acNOJafDwChgFJ6b0BgsOXCL3qB
         GRhDxxQdmuLqmQJW586FzNovt4eGiNisRTLZNhsfk44We7ngaCYgpNdT4dKZ3t1fdftE
         Ehog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036223; x=1797641023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
        b=zYrwOPcfMMBEaspWv3Ilc6Cq2Il33OntcJNe+ETX/ENKG8ch2ptooUn3DI+hmTJ5d0
         p8YXUAlN4am4yby0vNsG9LRu/zE0lg7TAdB/6bbGcV+2fActfmJGeM0yvhb/cOCVMHE0
         oMyhqB6Lfx4iT5A92bzu0qEh/trDu+ZMnuEp/42VtVTBrjuIb/DOfnio4LaDnU56WRRd
         hg2342L/1ZZBdH+aNWBm46WCCg0cy5mX5cI2rpObtk9v+KuktGRhl4zY6a0s0CDLg0hv
         LomvnuK60RCh6Af0Q1916s2B13KNAopmtijwH3oOQo9TFeYl+OhB2YR5AhSbURqvZn9G
         s/Bg==
X-Gm-Message-State: AB4q+uGAG+iHUd5JYNr9gR82HSR1TyCbWuoW9TeAv4jVhJyihoxQBMYM
	3olwYQMzSzAvqqk9qi2/NL+dF/yAj906vEEbcePNvOm8g0OQEsxfgrdPtzSjuyzavGY=
X-Gm-Gg: AZFdTZdfyuLC8IryiG/pO5nU4shJH9kdEVArFPL1lPYGSJeJlZUrk8QeUNp+BSG7Mwa
	HuwvTrifgO6tWTt+mM187Kd2sAZDQtMP04Xd2B5ecAMI95kV/ScgP+E1LEyM0CWWex1u0msyAQ4
	DJemv2Xk1KTGS57Smsn13s+p3W/RX7vju7mTr8nOG4M+mHbkYGEztq4guq+wPC/XewX2c6pgyAf
	i2k6UOApHy95VgJu+xKK9vIyZGlBNw800hsx86/FbEHISzd/wvMn9heJ5IXuhFGyyCUeFmsXQzp
	7rtxsUAbazv9hHUQkOmYbDrTFsd8KyijlU+PLnyD2yjjUJelu10U8TakhY9sKIUFf2gIqy9c+57
	Q3r1EUrtI3JRr/6Aa47V1rdFuOHDubJaPrHIPUudKR4l4fasvNUWcPJwKAjdQaO9BjO8jp02arE
	w0isw0H6qeyuIl5E7ShdCXSQ5NL55H92msVaw6ZxCQ6CBge/sIxFWl3daV7ue71hZLFfSzLl1vG
	3OhYntppgOauzIGtV5bgTQWToJICCDdkXaOQ+lrZdnX2TYCFdUjX0449xtgwJDb7/N6bGeQ6HdG
	B9Tiw2yFHhCXTPSVYqmdHSw3Q/FBl0p8u36H1CbndQbyEw4unXn/kQu+Q+dKGfpmy1SkKe6l5CH
	Sb86TIVsqjpwL+gmgGUDq34VWzNC3ZvYCA6gsi1mlbPCrLxotnEQpE4wI82KXliD0lk+sFA==
X-Received: by 2002:a05:690e:11c4:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6804fe95d70mr2102620d50.22.1797036223167;
        Fri, 11 Dec 2026 16:43:43 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680508248a2sm2044038d50.3.2026.12.11.16.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:43:42 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfsplus: enable cgroup writeback support
Date: Fri, 11 Dec 2026 16:43:39 -0800
Message-ID: <20261212004339.2228209-1-slava@dubeyko.com>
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

hfsplus writes file data back with mpage_writepages(), which already
associates every writeback bio with the cgroup that owns the inode
(wbc_init_bio()) and charges the written pages to it
(wbc_account_cgroup_owner()). Its fallback through
__block_write_full_folio() does the same. But the superblock doesn't
set SB_I_CGROUPWB, so cgroup writeback is disabled for HFS+. All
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
 fs/hfsplus/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
index 71ca14cef3c4..6b23c8285dfc 100644
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -709,6 +709,7 @@ static int hfsplus_fill_super(struct super_block *sb, struct fs_context *fc)
 	if (!sbi->rsrc_clump_blocks)
 		sbi->rsrc_clump_blocks = 1;
 
+	sb->s_iflags |= SB_I_CGROUPWB;
 	sb->s_time_gran = NSEC_PER_SEC;
 	sb->s_time_min = HFS_MIN_TIMESTAMP_SECS;
 	/*

base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
-- 
2.53.0

