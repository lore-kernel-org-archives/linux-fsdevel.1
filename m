Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536916;
	b=aqMS0JWhFMwI8F7zH9iur7vKzPM9ad84KzWFUIhcfsCwjeTjUq2V3+1PsdYWlHrIUtn1
	 zNvULOuwz72yAZ5DH1zjO2E+SVjQ6xW8XcI2GDZW7UHoLUWQ0R6qWcjgUVcgk6S9Z6vcd
	 seDq8cmxukaZwNuB/XLtEOVWDwR/Y5b36E6TyPebznHntGURYiWJsdyKmaNtlPjXeGhVQ
	 CDPytgTJNgicOqyLvn4CBq9qUxihUDucP1Ctb1ix9YgDzPqJNZDvt6gs3n9qvTRB233gB
	 EaWNJNu5FzjOxOZC//C9UiZIkBfoV/5Mx3JtXn1Ec+sPjYbdMcWE2z/3gF50L4w7vbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536916;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=mjgU87bf5IfAIxsvfmIU3eBDMtJ833C65SG/xfsm7sM=;
	b=Vjgz3AtMv5qQCR9AZW9bMsfFEogu+LDWWI+ccybbAXgz4HJleorxHCBv/SHgtW/f++MH
	 ToOT7/mo3cZYgB9+D2jdxGRV3KnmfBUnD5nHqKUMzAuMu7oleO3qqC2BIY657deBDhP56
	 eaqyLRQTrv+BvAEYPrlu3v5vJcooBwII/8bSb9fHTZ88/+pm9HOXI8g3oq7QuArh3l/+V
	 I1OtxjQb/Y3Ir6V4dE+oqg2cMUCi/sKPGDBDzKkYwUft3KSrDYmcOF/hbn5+vo+D61JhL
	 Lvkdnmn+R9ScaJpWVoLVo+dBaSUYxhNIShHq6RQA0bnTmF5Krzy8beMxoGPq3wkRcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tkgLWh9O;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8DA606A31F;
	Tue, 29 Dec 2026 09:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tkgLWh9O
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jz7N95GZCz4yjjP;
	Tue, 29 Dec 2026 17:35:05 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jz7N046qXz5B7RY;
	Tue, 29 Dec 2026 17:34:56 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798536896;
	bh=xRIMLMRY2U2WUEbKoLvN2h0DcD4Mn4mmnNfBWcGig/s=;
	h=Date:From:To:Cc:Subject;
	b=tkgLWh9OBDltwK/BNTQ0FYiHBJXIScNh2J3QJrnj1rOsshg/jRPn/E8/wiNKXg/n6
	 Tqmp469bnu+MxxQ9WejY9zcaPPgMzZVDiFxnTnvTyIm3/iG39S4mrY11nqvTGKUfOf
	 PHAWX5b0b49lTASkV/R/aMAyog2jUg69PEVtgxsCjJMThWnNQoz7OI3idb2VpvrAa4
	 gqm1799xgTVPvTkkfQsl4DP2P3FG6AfoJwH3KWdc/1eDD4cDPuVJLeYRjSVrP0rELg
	 yj6RUQOFmGl0DBnB5io1iVjp853bzXY2VETm2j3SBjCcP+y/SIQ49EVaEq6BSJJpKI
	 PksaNaPNAZtCw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BT9YmWo057353;
	Tue, 29 Dec 2026 17:34:48 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 29 Dec 2026 17:34:50 +0800 (CST)
X-Zmail-TransId: 2afa6b337ebaa78-cfe4a
X-Mailer: Zmail v1.0
Message-ID: <20261229173450577WyKXVqkZ-Z34z0ozVqj6m@zte.com.cn>
Date: Tue, 29 Dec 2026 17:34:50 +0800 (CST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>,
        <linux-fsdevel@vger.kernel.org>
Cc: <jack@suse.cz>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBmczogYWNjZXB0IE9fUEFUSCBmZHMgaW4gZmlsZV9nZXRhdHRyKCkgYW5kIGZpbGVfc2V0YXR0cigp?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BT9YmWo057353
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Tue, 29 Dec 2026 17:35:05 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B337EC9.002/4jz7N95GZCz4yjjP

From: Shao Mingyin <shao.mingyin@zte.com.cn>

fs: accept O_PATH fds in file_getattr() and file_setattr()

file_getattr() and file_setattr() support AT_EMPTY_PATH with an empty or
NULL pathname.  With AT_EMPTY_PATH and a non-negative dirfd, an empty or
NULL pathname takes a fast path that fetches the file with fdget()
through CLASS(fd), which returns an empty fd for O_PATH descriptors.
They therefore fail with -EBADF even though dirfd refers to the target
file.

Other *at() system calls that accept AT_EMPTY_PATH, such as statx(),
fchmodat2(), and utimensat(), accept O_PATH file descriptors when called
with an empty pathname and AT_EMPTY_PATH.  The file_getattr(2) man page
also documents that with AT_EMPTY_PATH dirfd can refer to any type of
file, not just a directory.  O_PATH descriptors let callers refer to
files by path without opening them for read or write, which is
sufficient for the fileattr operations.

Use fdget_raw() via CLASS(fd_raw) for the AT_EMPTY_PATH fast path in both
syscalls, so an O_PATH descriptor reaches the existing fileattr
operations.  The descriptor already carries a valid path reference, and
file_setattr() still performs the usual mount write-access and inode
permission checks.  Behavior for non-O_PATH descriptors and for pathname
lookups is unchanged.

Fixes: be7efb2d20d6 ("fs: introduce file_getattr and file_setattr syscalls")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
On ext4, the test clears NODUMP by pathname and opens the file with
O_PATH.  It uses AT_EMPTY_PATH for both the empty string and NULL.

It first reads the flags with the O_PATH fd and a regular fd, then tries
to set NODUMP with the O_PATH fd and an empty string.  It reads the
flags back through the regular fd and then through the O_PATH fd with
NULL.  It clears NODUMP by pathname again before trying to set it with
NULL.  It then reads the flags using an O_PATH directory fd and a
relative pathname.  An invalid fd 999 is checked for both get and set,
and file_setattr() is repeated on a read-only remount.

On the read-only remount, the unpatched kernel returns -EBADF before
reaching the mount write check.  Neither run produced a warning or oops.

                                 unpatched                    patched
  getattr, O_PATH + ""           -1, errno 9                  0, xflags 0x0
  getattr, regular fd            0, xflags 0x0                0, xflags 0x0
  setattr, O_PATH + ""           -1, errno 9                  0
  readback, regular fd           0x0                          0x80 (NODUMP)
  getattr, O_PATH + NULL         -1, errno 9                  0, xflags 0x80
  setattr, O_PATH + NULL         -1, errno 9                  0
  getattr, O_PATH dirfd + path   0, xflags 0x0                0, xflags 0x80
  invalid fd get / set           -1, errno 9 / -1, errno 9    -1, errno 9 / -1, errno 9
  setattr on read-only mount     -1, errno 9                  -1, errno 30 (EROFS)

 fs/file_attr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..c1874dc15806 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -403,7 +403,7 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 
 	CLASS(filename_maybe_null, name)(filename, at_flags);
 	if (!name && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
 
@@ -465,7 +465,7 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 
 	CLASS(filename_maybe_null, name)(filename, at_flags);
 	if (!name && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
 
-- 
2.43.0
