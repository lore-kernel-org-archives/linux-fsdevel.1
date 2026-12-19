Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687658;
	b=P1qRnVSYB5Re/bLz7TgaNjwkCjdHY+sftbYpd+8KIPsp9ZYn2jwnuajAVU4Ec7otIueM
	 dtJLp6gxp2+9QcYnjgqbgANYP9kYRdWyeaVG0BJYL6Da9agmPp2YS5P/JYPWLbjsu9v7l
	 z81XdNoZe7xUPlu7I7Q+ydi5F011IVrLWstpbpQvTKr/G/gyKAGj5h11LodOj1lgaXp8R
	 oVLYyiJqOVa7rX+kr4HXObWiJwJyEyimJEsXvGKFRT+MtfWNna2C/7blsjCGei6Vh5fqB
	 sPHkcCnHFxix4PvWvU7Og68MtQgmzhBEpqTGVC4LEMQLIvTs7XyPE5T1xH/LDGCmJZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89OCfYkizKo8ThheH9H4eV4GaCfPhtLrCDU+BztPbXo=;
	b=uRz09wHrvqt6uDqvtHCfqP5maUItOgFFHRZ+2POImkuuaWRFjkP4n+CR77b8QkIphaKM
	 IT0i01VGJ0MzbqYdjl49kjl53xHSC5w+fvksBYSr0UIr9bUcMTluUgAXVCUK9cJpX06sa
	 RZWx1G2/7GigHiGRRozJ9lRY2dSIU7GRovLbff7pkwjyIFZkC28Zvyx4mKKC3u6oqH02V
	 Wzz+u59anUSwWELdltrwtAZWlEPAah5Af1varhiFfcJVr09nxiRaYPUEZeqn4pfn9aMFi
	 VJI/VShR4wVfL5N4RnnxEbC6Bn9iJLjO/6MQ0QelV3On7Ouq9ixwsOWoPoVfd1lMYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yyJnTY/g";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCA5606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCA5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyJnTY/g
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f58417f925so4355445ad.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687657; x=1798292457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89OCfYkizKo8ThheH9H4eV4GaCfPhtLrCDU+BztPbXo=;
        b=yyJnTY/gkSUldiVgabWIlGv5NJc6gECEH7/JSguV0euH+0SW+OJRrx6UyiwQn4/lMx
         hq34hf2wcwfb5GZ9ndGwu/Ois1ybguJgEJ0rmOISh6P2aPJOPkA5qcsqQmGzUC4g9vZM
         2zDLRKLodpaEyqIf9HQDeWhDwB99vFTLMoDCe7TDjvrWeQ/J77tW/H73untSo4m677a5
         a8+10wF73Ig7V95pwBnqX18bNLA92OMTF2EUgZHD2ZJYayFwS0ekGeQ2GBhEa9BOAD8t
         MYazfQxZd5r6yqzS7Wwnv3H9Z/UuE0lYdK/SY/Jr+Bv0WW7glVmW7f1yF7D02g0AOU16
         NO7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687657; x=1798292457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=89OCfYkizKo8ThheH9H4eV4GaCfPhtLrCDU+BztPbXo=;
        b=s6cFlaKsgK3tjBpVnVvbWInq/CXKZsqehkozCo887ynw7t7ixk9ZwDPcTpSFgFDge0
         R39S0YHKb4WXS4kGkbFRpm9HGzZw79LG64aYX+Z/0mPXmUvFSWa/woTAE+N9vKsFYW1T
         lqAF7LWI50Zlytn/Jj6WjlebFoBXr2h4dqqWChG+2wFqyx6QitxJHl5/bubTgpvYboK9
         v2sjxtzlWT88VNK+lDDgU1sJ7/TZ4ZzePHmL3RE7bHL0Efq6ydi/l5qoIRRkJ6HyRdjQ
         pKYWJo/E50365XuxM80alZL12ffw7sWdW27ovN1WxOoPjIjb2KkdBug6H1UimqYd7EXi
         Y/Rg==
X-Forwarded-Encrypted: i=1; AL+hErHF95KngeGmtDjOmEqDXQlkJ8p0V8RUmjT3VRgcDD7bPzQjIRlTtu++QOHI5t0Ie6nV7Mc3PF8S8U1+pB9T@vger.kernel.org
X-Gm-Message-State: AB4q+uHFKITVhiQZKZatBGLL60bAQRWOe6w1q5dymSsldq22xfFBm9X6
	byKqx3eXTw0VroWmlWHlnt5Lpuk/q/qiRhbz3IX2SVW3FEz1m5fPahKETzMaPsjr
X-Gm-Gg: AZFdTZcn/HCtX3xhvMC7DQIu7oaOmE6YY5+vMOMjH9vOW14mXbIyQ1a51821EkydkGm
	btPJJ5ocznoXKvPHksjHpp/Ln3d7biyWEQyaCOmrmhcj1zzjacGvIDBpQJYwWcyGO6EcP5bRIE0
	f2uwo4BUsYF7IS1WEZQigXvk0eVjnm1Hu5f4qzVIbSWWb54jV1pCIiUr3ipHrJVCPhekPa+RQxC
	+Hwr8SBK23oRikM4+XGt64fS7pdDl0hirlf3rcfV0Y/rZ5YXfqQ8Rwdg88w37IMwVpOtcNj66rr
	Pk7DIRsI7y5VtHUHTdAq44zu9G5ds8tdYb1lmQfQCrZzTgWMfz9C0QmcAH2/LzoqH8w0FTaEO99
	0zkgi07PJtV2/pblOWgZCqn3FCkECJOdssdOk7LjSoADqwg6bJPQhQwtJEFLtGi15lia0am2s6H
	k77oz/gsJeiSocLQ+7e7IoTUvIAHVWpPrOL0ws1DzJYcKkx8zstJ4/dTtXYX20CJauoVRSLLxoW
	tJO7U8ZBvwqnWBdzfYslHlR9L9WcsNbYQAimXxLHaJU18yftz6JofIMIU8rx2d2qPdF8dUfIqzG
	BKVR+aTv2Y863aVIzYVm7SjJerkrhKRAkV2jy7udNFq+e32wUCgnS+NKuxUi61kyoMGp//AtiGu
	8d/0LRAAFKRjj4eJUhnFo
X-Received: by 2002:a17:903:fae:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f58d220768mr13729365ad.67.1797687657425;
        Sat, 19 Dec 2026 05:40:57 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:57 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/5] orangefs: validate downcall amt_complete in wait_for_direct_io()
Date: Sat, 19 Dec 2026 21:40:47 +0800
Message-ID: <20261219134051.3863686-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134051.3863686-1-zong.carry@gmail.com>
References: <20261219134051.3863686-1-zong.carry@gmail.com>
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

wait_for_direct_io() trusts new_op->downcall.resp.io.amt_complete
(__s64) returned from pvfs2-client-core without checking that it is
non-negative and within total_size.  On writes, pvfs2-client-core
forwards the server's PVFS_SERV_SMALL_IO result_size into
total_completed and then into out_downcall.resp.io.amt_complete, so a
malicious or corrupt server (or client-core downcall) can return an
out-of-range byte count:

1. If amt_complete > total_size on an O_DIRECT write,
   orangefs_direct_IO() returns written > write_len to
   generic_file_direct_write().  write_len -= written underflows
   unsigned size_t and triggers WARNING: lib/iov_iter.c:625 in
   iov_iter_revert(), while advancing iocb->ki_pos and i_size and
   returning written > count to userspace.

2. A negative amt_complete whose low 32 bits are positive comes back
   from wait_for_direct_io() as a negative ssize_t, and
   orangefs_writepage_locked() narrows it to a positive int.  That
   value goes to mapping_set_error() as an error (WARNING in
   errseq_set()) and is then returned as success through
   orangefs_launder_folio() and orangefs_write_begin(), leaving the
   folio dirty without its write range.  The next launder hits the
   WARN_ON() in orangefs_writepage_locked(), or writeback hits the
   BUG() in orangefs_writepages_callback().

3. On ORANGEFS_IO_READ, a negative or oversized amt_complete is
   converted to size_t and passed to orangefs_bufmap_copy_to_iovec(),
   copying past the requested length into the caller's iov_iter before
   failing with -EFAULT.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with a
mock client-core returning amt_complete = 4097 for a 4096-byte O_DIRECT
write:

  WARNING: lib/iov_iter.c:625 at iov_iter_revert+0x4e3/0x5a0, CPU#0: repro/95
  RIP: 0010:iov_iter_revert+0x4e3/0x5a0
  Call Trace:
   generic_file_direct_write+0x1fe/0x410
   __generic_file_write_iter+0xd7/0x1a0
   generic_file_write_iter+0xe1/0x390
   orangefs_file_write_iter+0x11f/0x190
   vfs_write+0x6be/0x11d0

Reject amt_complete < 0 or (u64)amt_complete > total_size with -EIO
before copying read data out to the caller.  Cc: stable is included
both for the remote write path and because the next patch relies on
orangefs_launder_folio() never returning a positive value.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1), for all
three cases.

An AI assistant was used to help draft this patch and changelog.

Fixes: 5db11c21a929 ("Orangefs: kernel client part 2")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/file.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/orangefs/file.c b/fs/orangefs/file.c
index 42591252e239..6de05235112c 100644
--- a/fs/orangefs/file.c
+++ b/fs/orangefs/file.c
@@ -242,6 +242,16 @@ ssize_t wait_for_direct_io(enum ORANGEFS_io_type type, struct inode *inode,
 	/*
 	 * Stage 3: Post copy buffers from client-core's address space
 	 */
+	if (new_op->downcall.resp.io.amt_complete < 0 ||
+	    (u64)new_op->downcall.resp.io.amt_complete > total_size) {
+		gossip_err("%s: invalid amt_complete %lld (total_size %zu)\n",
+			   __func__,
+			   (long long)new_op->downcall.resp.io.amt_complete,
+			   total_size);
+		ret = -EIO;
+		goto out;
+	}
+
 	if (type == ORANGEFS_IO_READ && new_op->downcall.resp.io.amt_complete) {
 		/*
 		 * NOTE: the iovector can either contain addresses which
-- 
2.49.0

