Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890408;
	b=gIdCnQnxwgqjrbo8wKVyIGDs8s1QqSDzvqqNrXyFiLoj4UwkIrfn6ehQ/UljX0tVyI+k
	 js/mgt8MNgLc3GMPnQ/uU5v4vg/SBhvSNEbPGuEeRD5KBJWi4bD964Hq07u98LbTYwOB8
	 N8jIPvuHSsmY49LArgU7INljdlSiVtUul4HVQcJyNSScaTZel0CfLDkVU8yxVxVXbu/iI
	 OmXZeOK7KgRwz904R/Q6Psf7kKCUyBgGh4WHtzbSnREEQ8Fdxr4P2qyq4liHW/95f29AG
	 6lcHjWb/ji+gtCfW8JwYA+LUDg6xb59y470P329o6DgCwyEFDRHSUKj/kgu8v5m6+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
	b=scs+lVfDf3iliqHezguwe5F2/f8tqT96NK3EdA/roRZB9rAxFbGDCszP1HnUpLJ3kZSz
	 kiUiswKiMZqqMR4M7rG4BWe+Q8hzZ07ZO6HBJolD1TUiAAm4Rx83kNOC0JFnUCPA1OZpy
	 I3IWQIrv+rglPeLngYOl3eflCHAmaOmIn4PgVvcWS6MXB893uvBIFvbabHQmwNxA8kQCH
	 TX+TVWQnM+//W6SOXTeNQAWbYisutWlUhsg9yF5bevNObcPVwAEDJb8vjmol5nZ3X+IrK
	 nHtwGoCPf7UgOAeCKLq6lgSLitEWceIqIMKCovlyo3MwdhSeJDLIeHlq8swOIt1Bjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuJhLEOW;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E25A606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E25A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuJhLEOW
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso136103eaf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890407; x=1798495207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=wuJhLEOWbjLqBqrzCJzUcxaCa24ikYLynHtOWGj+YFTizSAGgD2oQ5xNFuZrOkx9tq
         5qlvuHLeN9SCxBby4w75WMcETX9+wFF+p1JS98Y3RWekrwenezGGdkHtBv67rHpa25js
         d7CQ2TSGmdqIz5m08AM7Mh93xSvclBpjfpAycMBjDEro+MOtsn7bguSchL1ygyNe/dhu
         OYR/KecUj2xadQet631/eGccrg0pAco65i/ml6DBlLgUZOKmCqvJBGCxU3v/gr4ngU/m
         oz3lPc/n5RnqTVA+/nns6Rt/4r2WicoBmsETlzDrwZwvIbMsHDAM6Y/UpedHyZdLNXGq
         MrrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890407; x=1798495207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0fUooxhMvLkxwtcRKqUqvttR44e5AMUaWjyKP3q0JQ=;
        b=0/OJ+EpW249u6cB5O+YfxrgZoLXN0pOgYkj5YOWOE86ENP2WO/281/Ed96zgrsTV5c
         yj5q1aPU6t59l9h0KROTG/aHbJSj69621hNKnBwcT4MjhKM2QPw5yYBTr2H0LxFDhNWh
         kRoS+mAh6Wo8uD17L43Dk3c17nUQESG4fsFOmv7bjKK20iHyzuoev7ZZu2IkprfPUB0U
         c08kyxDpgpY4UhUx5ouFRs5HQgNJShBIIgZwyoTwGTSulwnz7EJRhPJ0WXzi96K2T0gK
         DduejionkxZcrUsNlPakO6Ymwra24QnzVD4gOTabqUKyX4fpJ8vfChUBmk093FuFXX/p
         smhA==
X-Forwarded-Encrypted: i=1; AL+hErGJWkQYRA7NPr2JzcC+WJH+7xzHmUlbNJWivtIrJFoOt0iuT9ErkJa/R4DwAd3CvSG5U4hz5fpnEwT2a5Oy@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXM18t5ZzeTb9aYRb2TbDjE76NwW3Tz4NbvT/+ERo8wR5u5JC
	BKVQjWySmSHpWmjrlY+XFYNFzq0NQrBhMLrCc+ME1gjuDwbNv4HXV7A5
X-Gm-Gg: AZFdTZcbBKnarvAfSazzSosrWJj5tL0eqRnroyTcXdWucmUiBLiLVsSe2kbbG0gDW1p
	Y4ryimIqK7Cy240O4asJmEJbftaFH6v8884tv/6AgC7XfLJd6LKVkwLKFuvVedn7wM1b9HHmdyd
	FZESaI8saND8iSsoALcnjpEFosktPL8OQzBKY7ZyGc0KPK7DhkRiZIwTFODSy3WDjTsRCpiia7n
	TjJOu1skYgoQGhcr95wUZCOcf9pyjuol2kkPmqbHe868Elm+/8IMHaS9QBy0cf8/FaSOHzGVqnB
	/0PJ8Odg8SMMlIpQAnGhLisguBY0iw9n2CWDSEN/tOe+J0jOVmPwpqAWyMoX1G/qh1MHugRSbU4
	Sol/PCi6lNsGWdINYh6QPQuu4tKpZgRw4azTWRAmNZbtLNURvH0PhbOEPvX51k6EuL+AC5BeULU
	fN46YkUgOOBCmaTODffYZjsF0s6JI11qwyysegXBZJO+u3w3tJEB6pb9Sxj+YVmqfuB1+qEkVL4
	06oCMd6KuhdoiJADN894Vb8o71tv0iLPQc54it7B7e5kk62f1Mb0tGPbqBuECEIQH4MwoNmRAQ4
	eJco2yOHMqR3QUrFYZTFTlpxQSLn+7i8+VUw4xGW8G8hHKUPGw==
X-Received: by 2002:a05:6820:c7cc:b0:725:897d:d89b with SMTP id 006d021491bc7-73ac720cf5emr36374eaf.67.1797890406918;
        Mon, 21 Dec 2026 14:00:06 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm8584609fac.3.2026.12.21.14.00.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:00:05 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2] ntfs: check the new name of a hard link against windows_names
Date: Mon, 21 Dec 2026 14:00:01 -0800
Message-Id: <20261221220001.46608-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option windows_names, creating or renaming a file with a
name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
call ntfs_check_bad_windows_name(), so a hard link can still get such a
name.  ntfs_unlink() does call it, so the name cannot be removed again
on that mount:

  # mount -t ntfs -o windows_names /dev/vda /mnt
  # touch /mnt/PRN
  touch: cannot touch '/mnt/PRN': Invalid argument
  # touch /mnt/good
  # ln /mnt/good /mnt/PRN
  # ls /mnt
  PRN
  good
  # rm /mnt/PRN
  rm: cannot remove '/mnt/PRN': Invalid argument

Check the new name in ntfs_link() as well.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: leave through the existing "out" label instead of freeing the name
in the new branch, as Namjae Jeon asked. No other change; the tags of
Hyunchul Lee and Baolin Liu are kept.
v1: https://lore.kernel.org/r/20261221012820.74133-1-evanfengff@gmail.com
On ntfs-next (edf49e2d1190). The tests of v1 were run again on v1 and on
v2 (QEMU, arm64): the same output line for line, and no report from a
v2 kernel with KASAN and lockdep.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..a9fe01fae082 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,10 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err)
+		goto out;
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

