Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816507;
	b=CkwElHW0S9YYBVYdCWvxDN4oq0XYR+92LC623gsOrq7hEMSSq3NGEIGoABA8yf8xfn6v
	 UkNtEF8zDKWAG/0pmkKWBRJlo74A3DfjT01u5AyiNYbHUlWYFed7M7urs3k8DVX9cZxsD
	 GGVyD4YOyTug0PUrNJhE5fyCzqi7J3P3jh/xQjdxNy3ohgb2IKzzJ26G2MvfmrSc/OEW1
	 REUPTSY8Wq2jTlks+tQAjb3CFf0mLIflGPa0yXuPZbJ9kSxgnf3jHXK7XSvU/7g8bUCY4
	 lNQyOCeWSeN2p73IloUOih/9AaAtwBhct8/VsxsR2eEEnp21OGR3ZRp6HqJMAd9suDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
	b=B4FLr3vSvpm9DMQmPak7OnyEmOwMlwuxoYlFxAQSDQgah2JfIA6jJm1Pz4jXqvIGQ5H1
	 kwc8pAVEwWSqMPN3zlX7XIHzYVXJ1vCfD7iBJQH/Nz5xFzljdccBOY7zQDav2O4skSiwA
	 NjnD5TlDJ8GpCJUdKZt/RgC9hGmenQZCJ3QkXD+41/CGDLYlkBAbGO7EhlX60BRmS2fNm
	 ltk9JFJ+FYEGlaWLGnerEXUit/LDahn6uJxhiDuhSp73St7vukXN30EgeIS4xszgSeFK/
	 mPhmsgkNIFcB0l77ofwVDsP/hbtAtODEjx9/ZN52Ywt2ER3a+33uZMGHkqmmpOC6NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNCLCewJ;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF4F606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 01:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNCLCewJ
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9528b562a48so126394885a.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 17:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816506; x=1798421306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=tNCLCewJpeuNEdmGNoCXwRKa9Bx4KdF1SkAe39Hug7iU4gpCcRqG9b7T337V3njJKV
         igSsKvscu0TwK5YnRtEon+N7tVBjtdvnB8XRKxdg0yJe3m3s4hxX5y4XGQ6DWfbOtj+8
         Ac8FB/N2yTA9BsUz3GCKId22fP7AFQ3mrSjPgAg7vvKx3mwmml+jwaBGwlmLgy89PVcx
         etafaxOB+gWHG7sOdCYf69qxyqbErPqo/w7DOlU1JmCXN9qQYMA3t9kqMUrX46BsbdoG
         EqIadvDKtTqbj6POBva7bon8b82FkVSLE4d0aWtzpANgYa4fXQbdNh9c5j/5/XD9A+xq
         CGbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816506; x=1798421306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76DQArhU2cnpCo7WlP8GGcl9aKn/3aVRR4g+qzzmPsc=;
        b=UO9OTfPmU9ORqxFeOCY15BYNOsMiWx7p0DjOStnhtmKnXNSdwpF5jyoXYN4yXdaLaE
         XxOqJAjd4BsMh+4ZbWCyWo3T/vrTIt4AozUU9DjNzNlXcvkNLqVLaGyoZvBHF34R2VsC
         oxvo2gG/rmUT1gvs7C7eFVomLsPUoOI2Y7HridaGHD5d4ltVyiDnykU7+/dAiVHbnryt
         HMsHEWIwrUa028JyyD9o4YaL/xKmBKeEyeQ2P74NnM3PY0Wv294q8RRiolrbBgPXi21I
         0+mFhtvkwsUB09XQTWL1+3s4bOacKLU9Y+Z37a1QuUHCk2/9RJmrTAYElhrrF/ddEIeQ
         xBpQ==
X-Forwarded-Encrypted: i=1; AL+hErGFNekBbEUclRe0tOAWswS91kh2bHPs+NfvoiiBAyWl9kEMOMBAb/SuS7KdE3QUSjBXIdxcVjvuIhdldP5j@vger.kernel.org
X-Gm-Message-State: AB4q+uGnKzIByRezrM/9oMnSbtlKCd/Y8ULRyDMH+aWA/u2THftq2yUf
	SHMsfXHiHuc+iMGLaQwz/DvciGvvA0kl5W5k7rQKQSaI68wvRiC7dyMm6fcfCl/T
X-Gm-Gg: AZFdTZePqMf6T1tc5b6bLXwKahxwnNrA9nCzhEn/a+n2PPqTLDrDTBkEWNnC5YLwpJE
	tYHqsJl9oHia5faLyXm1YhbsFQLRnmUv31egzUWWE+cXQnBEA2xhyuQCFSYTOk7QK/AA2h5bPNl
	ZjRyh//q3xKl8Rn1iHNU1UvEioNLRGIN2a6ApHdMHmaU6zNXXXkUy2CWoQ5wpLsBC1FsHnNlr7H
	o/Nab/uvXMsewO4h5nkWcFZcMn2QNqAuz/H/RWfAvCUKaifYkGdWM9rh+4jQyoPRFH7bTB9S4St
	EzAI5tFfj0Wqfl3Cop8Q7FUy3aHsDYGpaw9vJrXMn9YTXcFqGDnVQCAveH/DI9ErS1cTdyOsPMd
	8bBVtJSQelDc2qkDRiU+JPwrOsXpqv2Y1jY8vjMOR158LyklclxBlOpEB9GK/Cln0GEzlcd8GxI
	hA+z6AZqH4rjam9pVh2rQ9lwL5oo9rGhLQK/sUmCvlMbevTZzb22YXEOkHUaELSlLXnksBs1f+w
	aqoundswje/DOrnXabfUQQFWQ0n4uIhNlP++gAA4sN2RXPeWz1jozJ7iqRhCtdHnZTSJxdrPL28
	nVxCR2+kNUCxPrWIklDYZJEaq4aJb01LBM7UEwtA2/3y148Uew0F+7A+yFYo2XgYIVFFXaZ5ZzL
	+2JOtRgf5Qnlsu+rxbHh8uPJPTt1IeGDqJVJ3mzOCmByWGZXxcxeV/JUiIyE4WsoZ6vg8iS0fkh
	2AVSZltY608yF/Evruow==
X-Received: by 2002:a05:620a:1310:b0:94c:9738:ee21 with SMTP id af79cd13be357-951ded560a0mr987901285a.72.1797816506257;
        Sun, 20 Dec 2026 17:28:26 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm335390485a.33.2026.12.20.17.28.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 17:28:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: check the new name of a hard link against windows_names
Date: Sun, 20 Dec 2026 17:28:20 -0800
Message-Id: <20261221012820.74133-1-evanfengff@gmail.com>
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
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) on a volume made by
mkntfs, mounted with windows_names: ln (link(2)) of a file, and
linkat(2) of an O_TMPFILE file through /proc/self/fd, to eight names
that the option refuses (PRN, con.txt, COM1, a:b, x|y, q?, "end." and a
name with a trailing space), in the root directory and in a
subdirectory, and to six names it allows.
Without the option the same links work as before. Also on a kernel
with KASAN and lockdep: no report.
Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
refuse to remove an existing file or directory that has such a name
(made on a mount without the option, or by another driver).
Found and written with the help of an AI coding assistant.

 fs/ntfs/namei.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..db283f6917cf 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 		return -ENOMEM;
 	}
 
+	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
+	if (err) {
+		kmem_cache_free(ntfs_name_cache, uname);
+		return err;
+	}
+
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	ihold(vi);

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

