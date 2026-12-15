Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322375;
	b=EBIaZf/Ht0w6RqDt7UNjKW8ryr48jJg2SX/RTN4xy1A7D63/pN8nmmA+fGFUjrY8VkDq
	 +Tbv1UW9UnRUNRUcASeiqn3SDDT+b+UtGkMdEONMsS2WAohle9d8LBLExJeUv9kj7x+eV
	 8NMAv7h/eNNhhgYfxE3DRcrSNPhy6gqf5dc1El3HtkxtsYwCztkemI1j+QtOZv8ce1BAx
	 BpEC4pfABDtGfW0D4rEDkD4gQno1Pd8cpBo7ItH4GqhVdrLDcz24koCsCXroRi3rdWnhl
	 WvPeA0gTZAqJwEfoYtEQgeixNYSyrQj9BgVMhdmbKhdqBa61phe0ducRaOpc9x1iQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=1xu8WgaF+HNJYQxtqUazoPuohLBWfFJjJbFuhdWTqUMW/k8aY7wE3a80NCIZySOHq7Y8
	 edv45OzzNfGKBEsYrOmXsnm6MFgc2FsKr2aqPkYeM05Bkf4XVnGR7m2UqKrn3F/1xxIfZ
	 Yk9rDGUhDzkYsgL1wiTrxUwG3XZ5M2UFoU8Wx3tUa3Mm1yB2oev+UHd5TkdVHSrzZXoDy
	 SoZXI9Ub9WDZ6Rc4js6dfHMNZ2q2E+n3SvgO0GhBP3VcmAeHuRCrMXVqtVMFEykuFY23U
	 ST8yaiggiFiyLLVLGLyIu0TMzikuP3z4NacHl4gf3WO681ws+19E163OrYgnzi5dkgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B110A60A262F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B110A60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-384caecc2a3so12044eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322374; x=1797927174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=G3Ie06miD8Bc9OdwsJ3OsoBbOTXw4wB5rbIDr223Xz6O6OVhDDttbXcidqMEq/6F3Y
         CGVDoEdgUaPqVkjwc7Y325wJPjofssWD1PS0Ri0ypKEgPcjcAnsXZjy6ZmonycylFxoy
         covjaVJe+WSZmJNQxAvaQFoKWYMzkMYv8NLzPhSrcqJrpeTb+ib5xd0Udo44OYPzQmIJ
         j4L3nohrctB38exEw3sVUp/dJNXWExI4RX9JlvTtFZ81ZDH8q41WQDn6Xq2f23sI7Mt9
         XBXeKExgqGN1kGuCUCJQgPlUVfy0JXppibUf+hiVgI2UkAu9V/UtsXP383+PCo70Ar35
         Sk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322374; x=1797927174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=Pb2uyXbpMSLCrSaYHmq/oC1a23y8gYQJJ8waYKMU4k3bm+smbYcXYE2dTSoGv10fbf
         jbZl3YBsN0jWgTzAuR2qXP18l/n5ciFDGqK5wXs0KehNPxUlbu9RKNxAxABrfueDH7vX
         pgh2yYC7uWF6+OqpKv5if64itypjPpPksZuAiBhHENccLxFE61P9LplLUGdKMo6v0h16
         l/b/5Y62ZaLMiHhRgkZPBgI+ANVO1sbxDsrGeDKxpehlHIhowfsDMTDt34ZF4SbDZEUL
         8qmEMepzxftb8S3/+YNB71GRWV8nZ08CFUMmxgrl5XeDC28Utim55RpAKUhYAOXrnUIU
         DUKA==
X-Forwarded-Encrypted: i=1; AL+hErEMcrgTSN7nBzqiDoMUc8uzdURa28I9hhjdLQZ4HP3SWHRkJpOCqlA0YunR6zAfvv/bheyJ0w69+XAiJo9k@vger.kernel.org
X-Gm-Message-State: AB4q+uERJl8EMtGausUnTtw38Zzw96It4unWHLK/MuHNOTAEhbDX1sj8
	iC9iT23bgxTz+E/RSkRrZYSEllJhbNYOT+xoqIdfs+aYe9z9PTdyiBUM
X-Gm-Gg: AZFdTZct2vEuCjFQKdNI5FqXpaIPlgOlrUMZyGs8exsZZ9yiWMB2wEqfrkdDFubZ5CE
	qQVgcitdEDtwx6mCMR+mm7gZ2Ibg/2Pa6YW9Xqn7BGiRHKH99eMH9Dn5jX/y+PjZYgdZLdgOVcH
	XrcL1yu3ifr7OWXl8SW+S0ezerF5w9ADgBDr3dhy5SZ+kJv+sCF3BOVnNvQ72H09E+6ONC6+/8v
	JRCZIB4H3kmhLKrfq4BIG2LH6CKXnhmfiGCXea3BFK0VsobO6saVLK3jtVbHZaym9RG+Du8kx3z
	zhp1oZ5O3XJEz/lLOKknqORQMbBNOtGCnTcLqzeYXvtcms8h2xZlVeTn/PdE8lMNk93lfiqiQNr
	Lmpi+gXCwFrfqW80cr8MWmbGyrDtw3qj0KRvHwHL+AN1pVYX8R8icQWlbJVHnS4woVF8qqHLYZ0
	klpoL2IFBl56JaZSCdCU2AMCrjtjK8vpcuuwGGxP1kqgluEoJFtVbQd/QjE+cYtAnMKt1f3+bzS
	d7zi9cH7L3IcdQNF1irNm2xw9ddzGU5LvuLowBnG243jDnvZ1vgwAVQc7zfyaBymc1nqZ13GFlB
	4P2rNnPDJFR6SpkVYCO3DJNHVC6ezQLIBiXUWAYtsXA8UozSuKuRoR2b3x0ZeLB+U63F/5mER8f
	BvITRbrdOWhKLcbULK4h0lbJ4r1fPwlPiSsyVklccbCZ8IIIqYKpLeAXe8Vg=
X-Received: by 2002:a05:7301:410c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38a44914403mr1273478eec.7.1797322373564;
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 7/9] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:29 +0000
Message-ID: <20261215081231.96219-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

