Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252843;
	b=yYPFTlqhT0TcFcIQNL4EFMiMFp40hcD2uV0oj4hbUEcDjIYAK5ybigjat/AJMNvm08UX
	 4FulHXqR4sQ1mrq0ngqM2aZPkt+DSSKtpuSETxWeQ6h9Vw9P54yviplWFhoHahGGF+re/
	 9XM2TLFALdfdvdAtQ7H5oCG801tYlMg6M7FJZ8+uBKSTitrfd5wBm4xcL8Vq4sQSEgn3k
	 fHx1N929Xv/1+LBcg+oZZbe1c36wNS+/gS0IA6ctu4gYIdqn0jcDtYqz1qnVVMpoRZsmn
	 HNnCWuTdDMm9JS1xpzaIw+1z7Ebkqqb6q07fsJ9XBuLPWSxjwbEwITdAOikcKcQ7Yaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
	b=Xy1YVt1xdXVrz00GcYP7+YLU4cIzxzRHXIljM20/wZ+WT/W1Y73n1fny8X8m1eYmjurY
	 Ii3ffzgnGRSCkwRb231pt0F4rkF8E4sOhKn1+i8DF9LDKAFrZOkthWH3h8gQAfyWeN02D
	 un8Ay4xd4g9cxFqm7HGPCHtwIxZML6p9+QAbmjo6InHAxtEI1Zlgy7ugUTzzEzE+XEZ7S
	 nknPsmAmL7HHRFZMfz2qAOTBP5bwMjrEsBlByDnzf9xGnMRvGsjFaLT9z6Sm4ros3D0zi
	 yuUQ+etIhNr5j7zOiXkwgHP2Xss9X7mdltE3xg82k6Xg1zdVqHjmLeXynAq/cBogWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C5F606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so33794635e9.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 04:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252842; x=1797857642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=S8xU4cW9Kc8Q55CKGGkj5g2eWxYJGGtB4BPHSp5Nl+yuFURX96ra6mfGI21lBC2U1G
         BwkIShQan/MUSamgG2Vz2Df/GOMPSWFKZHn8tqnxS0o/mV6YlGrU+7ZbMRlsVID4yMJo
         Y7inWqGY1r0vvkCUA7JefyLdp7fmw1dkeQcRaAxR9j5eJ8PPF9BY1gjIK48RIrxycvvp
         5lE8bGvo6JAOdPMr+pcYz0mr3NhAdjOrV5w94SjxgA/tif4e4cAoT4MqX/u7WUVrBK0r
         eM4HkTBjRLRJ+ZF6MXrGvPgrkoQBW0KteT7hgVSYIF5mlcikUF1dCdJUoNquVdKQwKG3
         4iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252842; x=1797857642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=msw7ZPCtIK6i8ZvN2qkmaLMishONO2dItpd3niHI8vdRZ2KnZSyEN1kA2YhvJwoUqj
         /mceC6yxuSDJp/SEtMyj+yoLOyo4E7joWwNPLUMhsBZNeZx76b0MxXOPxvHP8W3LswwR
         HWpdTScYQA4Xsqxwep1AWjZBGBKU+RXHSa9haDpTDfpibQvCduOPNgGI2iRN7TPtL2yL
         QEJJxKcMDX+QvQMMXGvvsm10XV8b30fz1pbDeTdiyuC2XlhFnw5ff0HexHqLVavQRr6v
         1KGKmWTEoOt1Ot9M6q5WHsCdpx9ATreGoKJGwnSjFSz86u7JQMSI5TWvEu1M9IHhxJOO
         gcTA==
X-Forwarded-Encrypted: i=1; AL+hErF4XbSD6/EgHPzfqr493NYiePfKzubvRA9B5XLRSrZJtCqx2l7nBS4tiK8DxI3fym6l1K+qz0EOeALDaK6x@vger.kernel.org
X-Gm-Message-State: APuU4Z+UlpLIEfn5IPYx7TBJoQ0AWkCseT/2gLHfdI7/jjNVfYbMh7Ak
	O27rG0XscBLpgxcfIflbzn9Nwk6VVXebq6M1Bw08ACc8wBrcGV/EesSsuYRJQUvNzjw=
X-Gm-Gg: AZFdTZfiKwQaeEvO6jPmeA47z2Hj25Q6dOIhOEs6Ilh3gt0Zg6vTbzn4rryBMQlRnM+
	WCipNxW1OwylFtBFdVM4ILrB9XuRW6Vgen8+nWnmLQfON9Rb2KWbOf9M2EzW5zxIaWYNhw1e1vx
	oW7wKbwI7FgdqJtb9Y47tWRe+VYBislp0LqfWBiWkf3tG+2KjJpYptFqXSrdmTg2XSay2vt0A6J
	6OYXcOG0d68F2OQm4Z4J1nO3m2o/3j4FSWCuCuJpXsL4mLhR4uxNflrd5Iqv7V9GqXE51MG1U0N
	uFtrkhpACQcPtSomdAnvJR4XEKqDre40nA5KL3pb8UM36Ip+TtMl5+o31sZQ81kT4KBicrT5SJI
	2o//KX2p20JtvZuq544NLAdJwgApLaAFaTPoAm7SCifQ9uqaBTsG1GG1Ss8axbgqQtvQ9AjHHnw
	L+N7YPCNmLnqyMD6kD3NMrKmmOkZRXtLE9wMGwEh7GIzaMSbsaRlFeASvC+OEyYFs/M0Ie5qwaE
	rWXZUfYdN68loSDRH/4poOyUhM9D2SInbK2arcdH4H1te61v9TD+Z6/Kn/e9FkCAkkFRsREryYI
	V8hs5XMFDekxtPcOEvd+j8txGj6NuEX7Hb3scs0Oc3tG7/x5GlAHmKBhgjPY6e37gJuy6TdGVbi
	lQuU7ZKH7glWv
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr76611235e9.17.1797252841409;
        Mon, 14 Dec 2026 04:54:01 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm237631965e9.15.2026.12.14.04.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:00 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ovl: do not report atomic write limits in statx
Date: Mon, 14 Dec 2026 13:54:00 +0100
Message-ID: <20261214125400.2751010-1-amir73il@gmail.com>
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

ovl_getattr() returns the statx of the real file, including the atomic
write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
file fails with EOPNOTSUPP.

fsx enables atomic writes when statx reports atomic write limits, so
generic/091, generic/263 and generic/760 fail on overlayfs over xfs
with "dowrite: write: Operation not supported".

Keep STATX_WRITE_ATOMIC in the result mask, but clear
STATX_ATTR_WRITE_ATOMIC and the limits, which tells the caller that
atomic writes are not supported.

Fixes: 0f9ca80fa4f9 ("fs: Add initial atomic write support info to statx")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---

Christian,

We could probably support RWF_ATOMIC on overlayfs later, by passing it
on to the backing file, but I have no time to look into that now and
anyway, for stable backports it is safer to stop advertising atomic
write support from overlayfs.

Could you take this via vfs.fixes?

Thanks,
Amir.

 fs/overlayfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae4..b2cf151b10886 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -193,6 +193,18 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	/* Report the effective immutable/append-only STATX flags */
 	generic_fill_statx_attr(inode, stat);
 
+	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
 	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
-- 
2.56.1

