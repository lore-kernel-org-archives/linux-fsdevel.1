Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494087;
	b=UwrBH5O2szcZ4nIe4gwTXVncfp7tK2Pa7gHZjg+L233MpDRmwNSDGUk6N8pb3LMGMbp6
	 9LGBDU53t7pJFxNMaYoobgTjO8MYwdTVy7Q1ChpjK8YS4DHIwEYSH17/ys5uszdow6Eu0
	 hxGzdMWLx10ULUX65t1cRJwxLygEPb6+gmqTWGTcknF9IbfCNGzIi3Pj3ycrSUs/ozJvd
	 c+UZh1xP6wMo7vaVE/uJa65Cmjq44LeYrhmHZRGEdD7nSFClNlT4Ny3VLtE+/dz8m1RFp
	 Z+EFYrldB6WPditQwuQRHEJKmebBLoyl1/87sR+TKmzPNVk2NXNWh0jTq0pi0hyw48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
	b=G6JVy3yqYwks3c+uDSTCqrNYyicJga7GYre60ylihxbRJ4649bIa20+iJBidhCf9LgLQ
	 HiVETjE7p2nj2RR9sE/kWT+epEoNqrgyeIautM486WmxU9kA1tOzpDKvfyaQfUfaWNn+p
	 VFwK0cXWIt76FkpWrDgc3VP+8SaepxxoUbXa6dkLbRF4nR9mx33EcMsG43+N+JuU8rjoG
	 ejRIoKAPqoHDOG1++1dIa4OnoDwxvhOLiAKaxrqNRmD69/ulCDlYJi1Jz/sG2MBIymPaw
	 5aLjMk2/2ED0xE2fMIVuwKZjeD7mEDtD3Uasg9BbrahFV4QVuhmfSLrj5l9pXTLgH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6gb5k5p;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09284606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09284606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6gb5k5p
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so222196e87.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494085; x=1798098885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
        b=O6gb5k5poFZCAcivG/o3qnRMbUN6pV87LSjux5+thgCPqYj64azStVbfMFbOt4DKAQ
         J0zJ5GgZF9G+YMr6Hcl4ywpJZqWoY8YlrYSFXDa8EXJPNhZG2n/mQeqcsdY1aIhy/Tuc
         /8oepZIWM7z+RFB5GY8Ow2UWO9QXsm3HYt2Vk5d2Md7xDmLV3ITsIc7AzNOMiTQE6SJb
         Y2uArWrKiREoOS4xpmZB7JMJexgsflzFFplWQw/zyYZq5df23nVKAS0Xep0DpS/iDU4d
         4T8gGOGDKCW3f4e4D+KZz13wdU5BDoN4qlsKUcVXWsNjBdGdYOxL/EaSCo3A+jz5zLmU
         ECAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494085; x=1798098885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UueysjaXpFOBVz+zPXCooszMXGTmUkuGm29TTK7NqhE=;
        b=vtRH/38/ywYI4D0yO29aWqhihNT9TKb0WkEACgWn3qepIy2T2GcjIYxAv+HuyoWR7L
         iuNlqwNI0VVBpPAfumqvlcwI53rjufGnQHKnZYuf1W+wuevmIfh9czSSF0F3GQobAO+I
         gdTuufezmP8L+gB8EgBC99HW1yCAtrB2Tnj5pid3zkSq9e+sMEQcEO2hSwfLfeshrKPy
         Ye5Oqh+qBuCPSXxdxUWbPQuGLoxCDPE6l4lIGBQHu6qQ/R+QjiZHJsgqxyD7BHoNr6c9
         D9/0FdORBbMPIhxnDYhw6VOrTVLoIcyDIn9eyTo+E5/ye3ko9tHuNmLiNe/FAKWMXapE
         NN8Q==
X-Forwarded-Encrypted: i=1; AL+hErFj/nTz304Vws1LIIkuKOV0U60gYiN32qhNGbCs47lFUALTsMGJaluDq5ltHTp/n5G/Hta9Q07PQKrRChqv@vger.kernel.org
X-Gm-Message-State: AB4q+uFnGSIy0XYgL+9Ifzx06RrdRd6YAuZTJKQI3+HXTMo3XL67IVqo
	3+nM0mrq8echqw3UrfkH7wEaFEIT92FwqpDEc3UJoLo7jBl2w6RtzcHa
X-Gm-Gg: AZFdTZdHraJiCbGs7Mz6AaMxjBvfbgHVnP6wWcT/BA52SvV5S0Per7JWfliUASiLSEw
	goV0mBfG3QSZUIUsNKf2h3s9tBT32LMuq32jAj5LH+xo7zsDStmG/WfJ6xaQRjzyo2ilYoCOJ38
	mznY5ido4sOPo+xw6PG2hhs6AkvTsdbXbqCR33MWIbrkaflNDrTL7TRtW5HsQNxcVfqobWQuKXH
	IfvXr+CrPN+x8c9O13kTLdWKn9kkie/8wJBqi1tr2+7UC3IiBMhndvSmr2U6yZKFZxmWikcZ0Jp
	b9Zm8QTuGgCPLL7E5PreOvF9jw1cpWObRCdEIWc2+tx5hg4Oie5Cux4RjW/AMBQFtBlZgL325S6
	d/OlOOStlgOZKBUD4fA1AvoFqVHJk1VluE9GpOGGewcOQ5kRDq6q00TsWNIeofCKvPco98pHHgN
	9C4Qd5KFNw/hFQXB1Js+45QPZeWGzX3jW5mZAJVVcWFM1+lDfnsi/Dv3p9Z2uCV+JTiL+UXpryO
	2st2blqaqReYgg7Fh40s3I1OY36mFQxdVrBTzB6w2q0eGPscHJx1MCD8j+TmH71UO59jUu+0g3x
	2NoRLG1C9K4Yz5TDx39JdjHsg0eN4prJU8OPc0tfLAE7ixr4k4nNX6bd1YlCaZVdZD3Df4tZWUb
	E+7bxNA==
X-Received: by 2002:a05:6512:3d8f:b0:5bf:f2ec:452a with SMTP id 2adb3069b0e04-5c55aefc3bbmr274561e87.33.1797494085089;
        Wed, 16 Dec 2026 23:54:45 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm1608664e87.78.2026.12.16.23.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:54:44 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>,
	syzbot+1d096d31de6a0491b55e@syzkaller.appspotmail.com
Subject: [PATCH RESEND 2/2] jfs: don't mark the fs read-write when a rw remount fails
Date: Thu, 17 Dec 2026 09:54:41 +0200
Message-ID: <20261217075441.3360398-3-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217075441.3360398-1-marks.sislovs@gmail.com>
References: <20261217075441.3360398-1-marks.sislovs@gmail.com>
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

When a read-only JFS volume is remounted read-write, jfs_reconfigure()
calls jfs_mount_rw() and then clears SB_RDONLY and resumes quotas
without looking at the result.  If jfs_mount_rw() fails, for example
because chkSuper() rejects the superblock or lmLogOpen() finds a dirty
log, the remount returns an error but the superblock is left marked
read-write with no journal open (sbi->log == NULL).

Write paths then run on a filesystem that has no log.  txBegin()
returns transaction id 0 when there is no log, and jfs_create() goes on
to commit and end that transaction:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x0000000000000678-0x000000000000067f]
  RIP: 0010:txEnd+0xdd/0x490 fs/jfs/jfs_txnmgr.c:508
  Call Trace:
   jfs_create
   lookup_open
   path_openat
   do_file_open
   __x64_sys_open

Before commit c79d967de374 ("quota: move remount handling into the
filesystem"), jfs returned the jfs_mount_rw() result directly and the
VFS left the superblock read-only on failure.  That commit started
clearing SB_RDONLY so that quotas could be resumed, but did so
unconditionally.

Return the error before touching SB_RDONLY or quotas, as ext4 does, so
that a failed remount leaves the filesystem read-only with its quotas
still suspended.

Reported-by: syzbot+1d096d31de6a0491b55e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1d096d31de6a0491b55e
Fixes: c79d967de374 ("quota: move remount handling into the filesystem")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mark Shishlov <marks.sislovs@gmail.com>
---
 fs/jfs/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index 8180d83d33fe..108723dd1664 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -407,12 +407,14 @@ static int jfs_reconfigure(struct fs_context *fc)
 
 		JFS_SBI(sb)->flag = flag;
 		ret = jfs_mount_rw(sb, 1);
+		if (ret)
+			return ret;
 
 		/* mark the fs r/w for quota activity */
 		sb->s_flags &= ~SB_RDONLY;
 
 		dquot_resume(sb, -1);
-		return ret;
+		return 0;
 	}
 	if (!sb_rdonly(sb) && readonly) {
 		rc = dquot_suspend(sb, -1);
-- 
2.56.1

