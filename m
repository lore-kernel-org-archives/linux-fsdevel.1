Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943482;
	b=fG/ITdfJ9CkneGW/R6pCudIlXCOxYRl2bBMSy4BeLFvdhQWpV8W6S45LB3AuDhT2KP1t
	 XUthhld7xeWQ41X3W7U864HBH1JGILmDZITB6XyYK+Ae/RrYUgJ44fcU0blHWRB/blTLv
	 Lc38qaFS9I9U5Eecl8wauq7/HfILkXK+Kx0l1FpdNkESYNJObgSw4KpJHRgwXtL/VQ0kH
	 Om9DuJR3JKUBBbRqqYB4HpAUt8oDR3b0Hdvs5CbkSco2WXDlKajylv0BxrhKp6Neb3YRi
	 VZFi83pYzZQU6T6JDNYeH2mPgh4EgiZuqvAEb6s6pv/PkfVLPzwuAUOAtl9TtOhQn+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
	b=nzJKSWue3xIiYfSZ8lfy4fwSndsFd2g57EzS09xOIvVdk5TG3T4//23s6Mw05xb9WC+3
	 h/ws7UmVwlmR1bjaVB9pMMd87+ZMo9VGN1BKJYM24yYEYqeaESD6hPZtRUm7luVgzqveS
	 AkFVoZ0oWNUEUMxWSPU+q1efM2U/IZ1Klqix23ezBJ0xiIhoDsB8xDZPUraZPX1NluKWb
	 PQ/VbW7ZRzlXzfRvWuZtGnI199z0PTDMwRFD4qCrr+VLzvJbsmgshx7GuvQV8sH6X4yaO
	 dbHeB3oGJ4JJ/eKhW86xk9gzMxD6gY9f7faFk63uUhIjBwCOjAff6KByc/ABEbeFC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J7Tnz4+Z;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13C0606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 22:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J7Tnz4+Z
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5f67966adso2989057b3.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796943481; x=1797548281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
        b=J7Tnz4+Z1KfvWho1tHp4ymMFJZLABf3h4ka7TbmNDubO+XHhIPai0rUSaqxKzoPeyJ
         qldfQlpZojb+bxWr+8n6tb0YWwVnFZfndH3ktak9Q9315M6By/rZRK7ZE5Q/N39lqx5t
         k0Ls/8EQ12VmYf3v1L7mEWNOPNtQ30haf1uSkUSqbtRUY/BARiEtT2kn4X+P165RzBFG
         L9q/HwHH4LT6gS5HQc5ZACgA0sacVGQQsubU1qeA2SEYQwZUYPLt/JGUw3jLA60cXlQ8
         DlSJ8LXUnSUxy02s4AQkOn61PWzUqp6O/Md0JVg4T5hZH2Zb0U9jiOrriUxntyjCar9Z
         NVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943481; x=1797548281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
        b=Dm7QPhyMO1vvaEa5/LIctrbswXYtuAK+uuzjviWqHorzfXaoEUnoaXkLF8NYH+neO4
         Ad70d9jaOXc/aiZW3g4km6i3n5yu4nWTrif4ghlyEw4MN5D7KHz7WVmm57AFYZKHm2kN
         izr562hEMer0eg59h/5jrv7gqRsj6r+aFxlHgJ2srQ+6jSgmTQN0C+txSAsoy4V+SONr
         3NuIpD8Xj2gkAHfRUGr3ey1pGh1yECLwzP++SGNOjWf5p9nD6yVRGEonOy+o7srrBGPo
         taoVoJDMaioYGhwPlgugV5xb7rCWa7lPRM8NjchMc9DCi3T7LaeQ5CEy51Zy/5zMZP5y
         DgZA==
X-Gm-Message-State: APuU4Z9VAPai687qv4/mv7l2dkNRXizWYoRttUL8E+e7DALhBML5hN+P
	fs1O1Hf2EKCK+3cl7kapqsejAfF2CLLtCoskHG0jkC2n8lqy14z3dY/sUg/b4EXLQ2c=
X-Gm-Gg: AZFdTZejxk0viHRm9Og2DmI7aAa/FGWdfUOTifycxne30p0UkGmefBn2oGw+CADSSeq
	A5Xqp2wJEwHeZbk/z/oQyInIOo7koUahUuMQ7FDNC5gO5tpbR3YZ/+Ev56rQGVJJS7U4ElN9LHD
	eH1tIQ3S0dvjak6eSHffuR1atkOlZDFgV0uuVXq0aDFoloeEEBFfixJ6+WfGKgHe+ElDdhtd0dm
	CfbXxe6HrwYEsAgJfbCyiVrbXUmcruXxj1L3q9oIpQeoEPIh9CC4aMj83vKUU4JfS2slDjrwypT
	8uYxVGm2eFvV+JHrBuUtgSz49vj28qx87ZMGyj1s7OLX9CnDSvLxyDeompFkk7H+pjlLoxACorA
	PLuT1IY5XATrsl+P9keELdexfDLiP3RzkW2M/8PmT7GCP3h/Z7m1uqmnrJWjBK4ZB2gwzlaLNpz
	N7YNhsypJr/T1CQgVi1JsLYaA9QHIU5oSB7P9Q/X1InS0je2HTV0yAZZqRwO8IaBBRxclMXvU07
	l3rPcfqOmG8M9/rZsV8PAigFs3QTlx6fB+guzLQeUhL2zxxdaajm2E2KkxOv2q1DIgNK9CdLb9m
	8YtITAUaZ4e9B9AIr2fu9iSgnrwpvbJmQzb2U8dxLOATtd67vWzE9Z4SPMpg71POKxxlEBC59WL
	nBCo38B0jbDEkqkHfsNsPPD2JYBX1HqihHSgpO7dbFHvEmKIe0HmJnoSsPGIMGMFpjP6y6c5l7J
	sFP9kHkblItkHN2kQU
X-Received: by 2002:a05:690c:e3ca:b0:8b2:bb94:8cb2 with SMTP id 00721157ae682-8b75eac7ffbmr4120627b3.35.1796943480645;
        Thu, 10 Dec 2026 14:58:00 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm2465097b3.29.2026.12.10.14.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:57:59 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfsplus: hold vh_mutex while deleting an unlinked file on last close
Date: Thu, 10 Dec 2026 14:57:54 -0800
Message-ID: <20261210225755.433842-1-slava@dubeyko.com>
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

When a regular file is unlinked while it is still open, hfsplus_unlink()
moves it to the hidden directory and sets S_DEAD. On the last close,
hfsplus_file_release() deletes its catalog record from the hidden
directory and calls hfsplus_delete_inode(), which decrements
sbi->file_count.

hfsplus_file_release() does this with only the inode lock held, while
every other update of file_count and of the hidden directory is made
under sbi->vh_mutex. The unlocked decrement races with the increments
and decrements done by create, link and unlink on other files, and
updates get lost. The hidden directory's entry count, which
hfsplus_delete_cat() decrements, can be lost the same way.

A test runs eight threads, each in its own directory, that create and
remove a file 20000 times. Half of the threads unlink the file while
it is open, the other half after closing it. No files are left at the
end, but after a clean unmount fsck.hfsplus reports:

  ** Checking volume information.
     Invalid volume file count
     (It should be 0 instead of 15)

It happened in all three runs, with 15, 16 and 7 instead of 0.

Take vh_mutex around the catalog delete and hfsplus_delete_inode(), as
hfsplus_unlink() does. The lock order, inode lock before vh_mutex, is
the same as in unlink, where the VFS holds the victim's inode lock.
With this change, five runs of the same test leave a clean volume, and
lockdep reports nothing.

Fixes: 7ac9fb9c2a50 ("hfsplus: add per-superblock lock for volume header updates")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/inode.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index 2274f782db70..a0d0167fb28d 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -282,7 +282,7 @@ static int hfsplus_file_open(struct inode *inode, struct file *file)
 
 static int hfsplus_file_release(struct inode *inode, struct file *file)
 {
-	struct super_block *sb = inode->i_sb;
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(inode->i_sb);
 
 	if (HFSPLUS_IS_RSRC(inode))
 		inode = HFSPLUS_I(inode)->rsrc_inode;
@@ -290,9 +290,15 @@ static int hfsplus_file_release(struct inode *inode, struct file *file)
 		inode_lock(inode);
 		hfsplus_file_truncate(inode);
 		if (inode->i_flags & S_DEAD) {
-			hfsplus_delete_cat(inode->i_ino,
-					   HFSPLUS_SB(sb)->hidden_dir, NULL);
+			/*
+			 * Deleting the catalog record changes the hidden
+			 * directory, and hfsplus_delete_inode() changes
+			 * file_count: both are protected by vh_mutex.
+			 */
+			mutex_lock(&sbi->vh_mutex);
+			hfsplus_delete_cat(inode->i_ino, sbi->hidden_dir, NULL);
 			hfsplus_delete_inode(inode);
+			mutex_unlock(&sbi->vh_mutex);
 		}
 		inode_unlock(inode);
 	}

base-commit: a3d51b7e9f42337f0a6e6df61e4961e0ebd5868d
-- 
2.53.0

