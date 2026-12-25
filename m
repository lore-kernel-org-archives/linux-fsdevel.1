Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167421;
	b=mN0xm88hZa1InBQa9+mkbUUqXxogZiuFY+yYYQW6u0h18h6/ok7Q8y+99vqaq/wNM587
	 29X6aIiE/PWZNnjxWmzx7XIpF/KHVZ2h6BKCwqhJnLot7QLHgeuh1Pa9k/9McGLQRwt9G
	 Ex2ktK8tR+P8qfEmJAYdCRxodMrn7Ln6RkeuBItKHqeIWDXwH44+XxUiWyr2DC1fsUnG3
	 o9sC/65uQNdATWpQ0TQj5RlnLCvWjP5XdmyraMAxhxzDVODnB4RpqFEKypGJwHGGfbDim
	 kU7ExU+i9y1MCnlN4tVf7a6C6Ytk/rRmPOeSVaaRcfIHRybFeKQZdUBLU8Zh7wAxiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3pmxnoqmzurpYkgXhWPMdGKEr3l9drkZowu1ZKS22BA=;
	b=j5A/UORIrjz9lmTevx63i4EGwuOrxN9sqJ3YnPEP51TzzbjPeq73HUnYwuZFqE80BfO+
	 lGABQ3qDExNs0J7ns0GxTJUKYbi3UgRel4eKRJYwHH8AL/OfhaylPSri6RO92qX3yQnUN
	 e9/7Slb6mdrS1KkcK2RtI4q1NCOiOKh1bz4TYDuHbAH0Lfrg1mgSSKujYFqeAi+4tEtSx
	 CJipQ1ynyg9Plp2vNskYeVMV6B5P1T4xLZJH9PqE3PamEOfVtt8kw4pPwAhrcVYz3dS1S
	 lcJtO+123siVRGlBHysVjdnFX9YtapWmPBL0VU3m2F0VrvYXzu8+82nPYRbQFvdMquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AOSvGVie;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC7A606A324;
	Fri, 25 Dec 2026 02:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC7A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AOSvGVie
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3p
	mxnoqmzurpYkgXhWPMdGKEr3l9drkZowu1ZKS22BA=; b=AOSvGVieaMrGqITLJ2
	jNd2kIWkVdOPGVELeGF2i2PqQ9SdIwtb+ge9oTA8KQgiouGMuRWrEJSBMs03bCXG
	IKjlU9thT7esdkGYG5wVQOHUlsqahPigRf5efNMM8DIYsleQGEwBlEijZMzQXgPC
	CQW10ql+L3FiCoonrr6mGxIXs=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3_8xs2y1rcnSTRA--.42988S2;
	Fri, 25 Dec 2026 10:56:45 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fs: only set MAY_APPEND for writable opens
Date: Fri, 25 Dec 2026 10:56:44 +0800
Message-ID: <20261225025644.1429379-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3_8xs2y1rcnSTRA--.42988S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXryxtr4fZr48uF1UuryxuFg_yoW5Ar15pa
	95GFyYkFsYgFyUCwn29a4I9ay09an7Gr4xWw1qgryjyr1Y9r1DKr92gr12g3y2qr93tw1a
	qr42q34DJw48WFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmbyAUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8g44P2st22765wAA3V

build_open_flags() adds MAY_APPEND whenever O_APPEND is specified,
even when the requested access mode does not include MAY_WRITE.  This
allows an O_RDONLY | O_APPEND open to reach inode_permission() without
a write permission check, but passes MAY_READ | MAY_APPEND to later
LSM hooks.  In particular, IMA rules matching the exact MAY_READ mask
no longer match, so measurement or appraisal can be skipped.  It also
violates the inode_permission() contract that MAY_APPEND must be
accompanied by MAY_WRITE.

For O_TRUNC | O_APPEND, treating the access as append is also
incorrect: truncation requires general write access, and LSMs can
consequently check only append permission before the later truncate
operation fails.

Set MAY_APPEND only for write-capable opens that do not truncate.
This keeps append-only LSM checks for the operations that actually
append, while read-only opens retain their original access mask and
truncating opens are checked as writes.

Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- The verifier uses two distinct files so IMA's inode measurement cache
  cannot suppress the second observation.  A child process drops to
  uid/gid 65534 before reading either file.
- Unmodified kernel: With a MAY_READ IMA measurement rule, the ordinary
  O_RDONLY open added a measurement (3->4), while the independent
  O_RDONLY|O_APPEND file added none (4->4).
- Patched kernel: Using the same configuration and initramfs, the
  ordinary O_RDONLY open added a measurement (3->4), and the independent
  O_RDONLY|O_APPEND file also added one (4->5).
- Both KVM runs used the same verified configuration and frozen
  initramfs, passed the IMA policy-interface preflight check, and
  completed without a KASAN report or kernel BUG/oops.
- git apply --check: PASS.
- checkpatch --strict: no code-style or diff errors.  It only warns that
  the stable@vger.kernel.org request suggests a Fixes: tag.  None is
  added because the relevant permission logic predates the available
  Git history.

Reproducer and logs:
https://gist.github.com/ForestHYS/563510f35fb13e898b570d3e8a65f1d2

 fs/open.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index 56371de4d2b4..32ef4bc3b042 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -1330,6 +1330,6 @@ inline int build_open_flags(const struct open_how *how, struct open_flags *op)
 	/* Allow the LSM permission hook to distinguish append
 	   access from general write access. */
-	if (flags & O_APPEND)
+	if ((acc_mode & MAY_WRITE) && !(flags & O_TRUNC) && (flags & O_APPEND))
 		acc_mode |= MAY_APPEND;
 
 	op->acc_mode = acc_mode;
-- 
2.43.0

