Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001840;
	b=4XqmV/XWBeQ7qEKJG784t6cVbbzgNIENUHwskC0X6NRJvUNSlhcJSkUbIwYMxBTDUu+Q
	 KSraZIyiCkSBROOATHe1FR9/T9f2ykU4uI/tpqhVwEr4nJVSTsT2zvvc3aGNKSkQ80PGi
	 gv6iaTs5+bcvzI493MKET3uVhxG8M/Nhrvy0XKx9y9oQ4ULvVdsxqkCaIm3bKKmQ1Vl0N
	 tA3wKeOuZe8jmDy9stSTFTMpVPZvnKl8K4+SkAAIyimYcIbmKM/IrpMo0JrcTfN3mBHib
	 Y6hwuh/5DGs7bKrx4BVMdTe7v3nPA7KlihfA+8nKdliSL2v+wHuLrvJvJeBwaRA/ecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
	b=snidaAXvRCZ6h0Eniuvp1y+4wsYvIGP1BDWY+2WLjpZ0mMQCDoZ3TLsuzwZhCb0Ks18J
	 ZTxWKYaw0sOx2s+WcjoGYGKe+IGuSDcQRGTswLktWYJkQ0FiVxlKHf63vGp9CiaEahOwQ
	 CGslENQ5ch8P3/+xUrwsClTUtPH69O+4dYhwDMq3aCCoDNj6hM7jsBwBACauSXb+0bGay
	 T0YCqFlL2lfz2sfZZovWDMQ15Nass5AZ6lqqT8CLSrxljkX2ezP//MG0PPlEgX41ghUHn
	 XlCbN6Y0JsxWiyBC7fvnb16dI8rh/7a79o4deY0401aTIChVSbZxr8KID4f6qQnVe4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lof3ljuO;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2BD606A6B5
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 01:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2BD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lof3ljuO
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7877049a12.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 17:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001839; x=1796606639; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=lof3ljuONI5sOCeDe8BLSUVuG5Vc/a2cJuXMrYL6lAa/lonExYx34YlQ+hKA/UCdSH
         Pgfz3DO9Gyisei2Db/ivqmXBAdoRVZ9Smq5nNm0C4rNFP/WdBU+t1ZVZNWYAAdi1G3qn
         zpowbANQHTWNa0S8/X2NHEgPTQdhX/DAK5J/cSU6zNf4XDOciwpyc+r/InVLs5j5LIPu
         99ht+TFH7xRJvLk+GsynwquWXBWWlzf8UfkW6BajwtEuRME8lytXu69BQU4G5EcDAWUj
         5ddnp1qfTkPKeMD8B8EQ3dqMUBTX7r62X762dZt5F9OewlUsbgO0seVPD07VG1fJSM9E
         g/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001839; x=1796606639;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=2U6pjH8CoLABxV/poDHEH0H+zJ7utRKpt2g451LwENsH74wIXdWMZ48YAAcDImSIK7
         QsKFbpsTdOQfVChx/1uS58kJdkQsyxwU0yKS/f+QM3oLR0NSoR3E8JCRoJHxElTG/F6l
         oWXR2P6IztHijLnH2A98mr4YZKN4knJDlMgc/TxDJah8Qn+SPrIWKHcc1c41Ijh5XXF3
         45RYxBW19Q62QYBmgwKbL1Zu1fETDBBGLGaOYio/q/z3hdlpRYAn2WLcgnY34qi5qUem
         51Rro6FoKg/2r5jtmN8gzlzNk74UpZW5B9cN7nbRLS3/ikGwudP/Ev3r5d+WJNJ3UnXh
         v/nQ==
X-Forwarded-Encrypted: i=1; AL+hErEL76HiX+yg8oE8MyaNECDLfZJfsTKOhXc3D4uzbkFBM0xIs8Dv/IKQbE4WFpj+Qn+xjIrFh2F61Y6kbfWC@vger.kernel.org
X-Gm-Message-State: APuU4Z9I7KrbWh+RfEVNPJqSnK1iKZmexUWLhu9LTQoY8DyPbnpJ4Z+C
	QmfL+5yoMFaXYqOpJpmbVQ6jgyi0+fnwvPdlno2Mq3rrV6ETgwlsjvtumk6FLhvzbemSSaT2YD1
	X8P6t0kasPwS69YHYZkFJcAmLNA==
X-Received: from pgbm24-n1.prod.google.com ([2002:a05:6a02:6198:10b0:cd8:bbd8:6e89])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8095:b0:3dd:a196:69e4 with SMTP id adf61e73a8af0-4014d14d2d3mr30286540637.63.1796001838843;
 Sun, 29 Nov 2026 17:23:58 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:52 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-4-souravpanda@google.com>
Subject: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let a character
device through when its driver implements ->fallocate().  All other
character devices keep returning -ENODEV, and since no character device
in the tree implements ->fallocate() today, nothing changes for existing
drivers.

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..0f31caf9e7597 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	/*
+	 * Character devices that implement ->fallocate() (device-dax uses it
+	 * for discard, see drivers/dax/device.c) are allowed through; all other
+	 * character devices keep -ENODEV.
+	 */
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.56.1.839.g22a8290db9-goog

