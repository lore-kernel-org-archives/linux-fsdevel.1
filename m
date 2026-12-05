Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449402;
	b=skBMEvNxWbPjwdsLOFDpdUPCIU/lKO2QHW1hQ2Utgu50Fjq2gtYFHXrGzMF2T4Rcq8s5
	 9rQPrZy+2zTIlzBPkIKZUnJusMReAGKfZhi0Up0Nx0sBB+wCwlMRsrnfNDWmeUGmwyoJR
	 cS2c9tVFDGKQZP4HYb65IHn+dO3fN1AG488Z/fbJPhFcVoaQCEohkuVP0LMm1Wq4nXqTk
	 PKdqtsyg2ybPGYb15F9Zk2JJI8L+fe79gWLXqMjv1F8sCOG1nEAV4QZ4EslKkE9fdvaHP
	 8ROxa3QYPvFSYwZ1anp03egNMoYhjoLZHewUIBzKlJktx5GSlQnMicgJWrbPWiNGQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449402;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RRNwCf0EOiJKIH9r8erDcdzqSkqDGwSd/1m3xJRV7Sc=;
	b=fkZZoxRUF62bEzsm9QvLo4bRdsL/HGzu8eNlEmZEqsoJlOUZCkV0It6/RzvWgqhj1Eo2
	 Bzm/TMoSvpwvB6/hxyGQM4LR10xD8THjsOxG8sSttTYjHvNMbTsAxBzIhV52kF30ohuW0
	 Trr+GrZ3p0xRK/3TroY1clRPzZb9pxXmOpf3MRavd68JP9HQ+bD3kZwvvChYbZUTG6MJQ
	 h/eZLAte9OuWFoJ8eNd8Hp120eW2qOj0BgIRHDfT/el4gxnX5iSibPk3P3VuX4NePqLkQ
	 7sAcV26gNiagVIiCOD28S4mDuJA/nYwhNTtRbHonAJuVKLSwNb619ZrPNGPZws76QuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MkI21tNg;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17CB606A337
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 05:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17CB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MkI21tNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RR
	NwCf0EOiJKIH9r8erDcdzqSkqDGwSd/1m3xJRV7Sc=; b=MkI21tNgaAy07Rt2JF
	lpG+DARY70cF8nLW9dZuqzDaFOz7QZteLMPDBbMtBgNj+0Iosmwcb0gd6HNcqPUQ
	opjaUYhXRYnx5pG/+j6timFNkmTR8kGG/xTGMe5i2n+M6/QY4+qEbbpytMKXN2/R
	dBbeovmE5iyLhokgcExetiLMk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l0VlpBNrmhLdNQ--.5185S2;
	Sat, 05 Dec 2026 13:43:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org
Cc: jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] fs: preserve transfer counts when offset copyout fails
Date: Sat,  5 Dec 2026 05:42:55 +0000
Message-Id: <20261205054255.2964616-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3l0VlpBNrmhLdNQ--.5185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF48Gr1DZrykKw18Xr45GFg_yoWrXrWDpr
	Z8Kay3tryxXr129FWvvF4vvFyFq39xGFWj9ry8Wr15Ar4Yqr98ta90kr1Y9F48JrWfAa1D
	WrnFqFy3ur45W3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0tC7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QXh72sTpGVS4gAA3z


sendfile(), splice(), and copy_file_range() can move data before copying
updated offsets back to userspace. If the offset is readable but not
writable, the transfer completes and the later copyout fails. Returning
-EFAULT hides bytes already transferred and can lead callers to retry the
same range.

Preserve a positive byte count after successful progress. Continue the
output-offset update when the input-offset copyout fails, and retain
-EFAULT from splice when no bytes were transferred.

Tested on x86_64 with QEMU TCG. Each syscall returns 5 after transferring
five bytes through a read-only offset mapping; the PROT_NONE sendfile
control still fails before transferring data.

Link: https://gist.github.com/shaos26/1d10d03025a65aa84dad7e6e0a65172e
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/read_write.c | 20 ++++++++++----------
 fs/splice.c     |  8 ++++++--
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index e74f350d13b88..33bf36d481530 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1387,7 +1387,7 @@ SYSCALL_DEFINE4(sendfile, int, out_fd, int, in_fd, off_t __user *, offset, size_
 			return -EFAULT;
 		pos = off;
 		ret = do_sendfile(out_fd, in_fd, &pos, count, MAX_NON_LFS);
-		if (unlikely(put_user(pos, offset)))
+		if (unlikely(put_user(pos, offset)) && ret <= 0)
 			return -EFAULT;
 		return ret;
 	}
@@ -1404,7 +1404,7 @@ SYSCALL_DEFINE4(sendfile64, int, out_fd, int, in_fd, loff_t __user *, offset, si
 		if (unlikely(copy_from_user(&pos, offset, sizeof(loff_t))))
 			return -EFAULT;
 		ret = do_sendfile(out_fd, in_fd, &pos, count, 0);
-		if (unlikely(put_user(pos, offset)))
+		if (unlikely(put_user(pos, offset)) && ret <= 0)
 			return -EFAULT;
 		return ret;
 	}
@@ -1425,7 +1425,7 @@ COMPAT_SYSCALL_DEFINE4(sendfile, int, out_fd, int, in_fd,
 			return -EFAULT;
 		pos = off;
 		ret = do_sendfile(out_fd, in_fd, &pos, count, MAX_NON_LFS);
-		if (unlikely(put_user(pos, offset)))
+		if (unlikely(put_user(pos, offset)) && ret <= 0)
 			return -EFAULT;
 		return ret;
 	}
@@ -1443,7 +1443,7 @@ COMPAT_SYSCALL_DEFINE4(sendfile64, int, out_fd, int, in_fd,
 		if (unlikely(copy_from_user(&pos, offset, sizeof(loff_t))))
 			return -EFAULT;
 		ret = do_sendfile(out_fd, in_fd, &pos, count, 0);
-		if (unlikely(put_user(pos, offset)))
+		if (unlikely(put_user(pos, offset)) && ret <= 0)
 			return -EFAULT;
 		return ret;
 	}
@@ -1667,16 +1667,16 @@ SYSCALL_DEFINE6(copy_file_range, int, fd_in, loff_t __user *, off_in,
 		pos_in += ret;
 		pos_out += ret;
 
-		if (off_in) {
-			if (copy_to_user(off_in, &pos_in, sizeof(loff_t)))
-				ret = -EFAULT;
-		} else {
+		/* Try the output offset even if the input offset cannot be updated. */
+		if (off_in && copy_to_user(off_in, &pos_in, sizeof(loff_t)))
+			goto copy_out_offset;
+		if (!off_in)
 			fd_file(f_in)->f_pos = pos_in;
-		}
 
+copy_out_offset:
 		if (off_out) {
 			if (copy_to_user(off_out, &pos_out, sizeof(loff_t)))
-				ret = -EFAULT;
+				return ret;
 		} else {
 			fd_file(f_out)->f_pos = pos_out;
 		}
diff --git a/fs/splice.c b/fs/splice.c
index 5397ded643a7f..f840f3da805b2 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1357,6 +1357,7 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	struct pipe_inode_info *opipe;
 	loff_t offset, *__off_in = NULL, *__off_out = NULL;
 	ssize_t ret;
+	int err = 0;
 
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
@@ -1388,9 +1389,12 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 		return ret;
 
 	if (__off_out && copy_to_user(off_out, __off_out, sizeof(loff_t)))
-		return -EFAULT;
+		err = -EFAULT;
 	if (__off_in && copy_to_user(off_in, __off_in, sizeof(loff_t)))
-		return -EFAULT;
+		err = -EFAULT;
+	/* Preserve the byte count if the data transfer already made progress. */
+	if (!ret && err)
+		return err;
 
 	return ret;
 }
-- 
2.34.1

