Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758612;
	b=GXHV5+9sJ6gV5H3duWPVL3MvKEX4gFZtdQIji91XrNeirPv4+n9+eI8wYy72S5fNbV68
	 P0RSChukKZxqpglF48KcqWTvzOUUFdNPbYOlT3nzfc3ogq3mnOXGPTMdiN42KvCQyeSfj
	 93bAOo+djU73Ha6k4bwfcAz3490G6DrLNUri8BXIIaMBax0x6OuN8QrqyVXFh5r3YNNrB
	 fmsdw1KO4i9LBP7Xj0AfFSD0Wi+PM8133+xES5DcKi1gLpQsc2o3LxwqBSFxwZ8bDW1MS
	 i1zxypGDY4Wiky45c886KQy5v3j8zGUMeTrzjF4xWEiVriL1a0FTlPY2KBSW81d2uww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
	b=fLyVGEgwsaHKFaAIZwnZnC5XwGMGEUhpH8jKZ1e2kO9xFjIFAoXJBbp+O63Eqn2WHF/M
	 P0MeNvRUlm0lghMQ1Z4EZ3CtXDNagzig3TF1TTJhSTZCm1JM6RQX23IdIF7VzoAXxxhDB
	 65S57JuVzU89BEgz4Nh2Y1CpN3sw/E7O2+00jN4SOdcwrjC121O5veVa5cJWW4EFdKINR
	 RH9ZZz/0EM+4fwuehffUaFjXZM5QqW6sFyh1C+zwP1Kjh+mOg1/c5yH5Bu52TRWfICe03
	 lBslnr1OG1J9ZWTinWENnbYsTRWplXhMb3bcwGmistwfU+Tjss/HiaF6DmkYSwuaHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MV2DLW/m";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F205606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 23:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F205606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV2DLW/m
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so60663005e9.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 15:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798758610; x=1799363410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
        b=MV2DLW/m3yBjcMDR8qrOLaaXTA6CfGAdTQ0CpFpt+KASwgb/COLPSk7zUnpb5A68Oh
         wGi6eoqdyKSPUIh7dHmUAs2auMACEbHHoaPGBRnonTxc4ZswpVBfkF7iIwjWAj1BtEBz
         k5sOHBz5qu2yO1WUfY3kvxjs5fRRKtN2yOhSZLuojuEwBMP5Di6RFDz3WpeGubN9nF5Z
         lxtPYdJ4bKOViMUcr6insHOLqYNhjj2+kxEJ+UjAG/+lLEd9CcVypTpwCLXgOyyHjibf
         GPd0Dy/mlX4NZ4+EJBInnZ2V4dh9nCCtNRr5V4C7DmkIZNcFQaefVZbg1LdKx5Bod7SR
         917w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798758610; x=1799363410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
        b=kb2wuJKXEaLz9fkgUH2CBZjdLrsfNGR7vUIePIA7uBUptAyKuq8J/yP0vYF1Zgr7K3
         +gdlwhW5EzKoIHXCUc0rRLeU00SMWM28c8603YA+v8LYspzSGUy6RQ8UVbNv9n6Jm2Tn
         OlSEBFgt8+Y3jrQmf++zfUX6kD4NtcBtHJxVzEfOVL8lsy4vRPS27H3d2WImBmi9drJ9
         aGtS+k5FasJQjq4lrGKskiRlNBaXrjOOaBVhVM/X7wP8YeHSNtrSjuWxz6uqVzhEBWDA
         gHkE4mZCyCmJKKkcyoLh94CJAbwv2uP4yqYDdgLMmpe+vdRUhPXZ3Ydf8Ogqjhbh1Gzx
         pmiw==
X-Forwarded-Encrypted: i=1; AL+hErHrCiDTOAjerZreE1ZdJpVMGgbOEUPhM1NCqJmWThkKWrdls4ZYWHW5DDCi1YDwRS/6c6O051sp3eNwtErN@vger.kernel.org
X-Gm-Message-State: AB4q+uGtx10JLGzZ4so14uCoC8h3jURnmGYh0VFyHhVIpnOc18MeKdcY
	vnhdr3ZDYVdXpZMrXXnUQrAULyZ1LP2YH5MF5DoQ21xOlFQNDRz3uS5I
X-Gm-Gg: AZFdTZccl+P3jaudzKTj0wefFyZsSR875mAD5TmKYIPLwObV7t+Bv1hky9LUySNFTie
	Xuyg4BgHm+EbPlZHCIuPmscajlEAJ8gpPYr04knNrpGUBEKPu7mMYwd1frB6wusRNPUKbiQpC7l
	YG4JvTB2k2QjuSYUPhFCrhm/qlGIAJUl4zbqgTJK0ECyn7hcrdukrVIYP+joz4bTZjeIq3ctey/
	VYuutNgXRoiBgKRzWYG3u3l4zkI0YMQXl4oE6SXKsbWbVGeAg28XKii+c/SZcxa6A+3YCkneloA
	vfhcL0LQTYNNmL7v2oQNShxJKx3fROVOesA+Gt0jQ0z4iAhzH3z9wgoUHeqm5QB2ZiIXatjRXIV
	jYiXf6HkdqU5+K4VoQUimiL9iyt9fcHBZP4rKbTobHt66b8idPtTYNj8lIVCS3Jm0lbMF9oeni7
	S5B8BBnKQYwa3sfN7wjt3Czau1NGHOq7D+2xG1LCDSmMccAVs3ITHMKST8V1Z/jGSdhUjnC7dmW
	ShvgGro4S75RPfGrDlwdJg0p6K8nmY+9rF42SZFdh9WS9mhhpY1ltwAyNFmz6Dx0uLj2tvMQIV5
	G/C3RljLPbmR58z0e6R2hhmzVPDGO9gZfItA9mVnLRpf1+I+p1lsWqBCON6GqsxP3hM0GXCngUP
	p6ToMdtHP6aOxXVES7jcC64gctOkhClNJpkXiJyChMDykEfJ0UeL4mga16HEI5GtdL/uVPUMD5E
	vz
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr455078645e9.31.1798758609914;
        Thu, 31 Dec 2026 15:10:09 -0800 (PST)
Received: from localhost.localdomain (static.160.129.13.49.clients.your-server.de. [49.13.129.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm624611295e9.1.2026.12.31.15.10.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 15:10:09 -0800 (PST)
From: Arsalan Yavari <arya48.yavari79@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arsalan Yavari <arya48.yavari79@gmail.com>
Subject: [PATCH] fs: avoid double I/O accounting in vfs_copy_file_range()
Date: Fri,  1 Jan 2027 02:38:33 +0330
Message-ID: <20261231230833.13752-1-arya48.yavari79@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ovl_copyfile() calls vfs_copy_file_range() on the underlying backing
files, so both the inner and outer calls update rchar, wchar, syscr,
and syscw in /proc/<pid>/io. Copying a file with copy_file_range() on
overlayfs ends up accounting twice the bytes and syscall counts.

Skip task I/O accounting in vfs_copy_file_range() when the file has
FMODE_BACKING set.

Fixes: 8ede205541ff ("ovl: add reflink/copyfile/dedup support")
Signed-off-by: Arsalan Yavari <arya48.yavari79@gmail.com>
---
 fs/read_write.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index d981e6bc6..25ef3a7af 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1676,13 +1676,19 @@ ssize_t vfs_copy_file_range(struct file *file_in, loff_t pos_in,
 done:
 	if (ret > 0) {
 		fsnotify_access(file_in);
-		add_rchar(current, ret);
 		fsnotify_modify(file_out);
-		add_wchar(current, ret);
 	}
 
-	inc_syscr(current);
-	inc_syscw(current);
+	if (!(file_in->f_mode & FMODE_BACKING)) {
+		if (ret > 0)
+			add_rchar(current, ret);
+		inc_syscr(current);
+	}
+	if (!(file_out->f_mode & FMODE_BACKING)) {
+		if (ret > 0)
+			add_wchar(current, ret);
+		inc_syscw(current);
+	}
 
 	return ret;
 }
