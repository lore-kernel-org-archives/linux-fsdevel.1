Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821241;
	b=XfLmdjjQgnsY58W0j/zZyX6hmrfuv7lY7MTwWIzSN5FHe7hdb8XgwBRD+m9Ww9mdpooz
	 XVbFmPkk+Pp2Mz3C3YdFsKSX5tIwN0Ec4rczGjeh0fpZBlqWSVTWQcZGFwxbnOFnXHJOl
	 6Npycy3m498xxdMhMoEpB6MMuoGm4ySbOKj8F03Vv/0elg5SYNNNe7IrUW4vPFdv0lGP8
	 yShs2L+U6pNgbSN6Msx4LZXZP3Wi8wVK0jTVm2+WOPcyR+Tq2d98Jw7VpNblaQOrlCW4p
	 I33eYR/27eKcQrvaykeMsPlQTjeu6wrhRlVKy0yTPU+Egwtq5aRRrhUnzRmKNvHJDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
	b=aiTnlaPEASVTVhS++2KObsrg5Gez71EYKptPiKlINEq+zAMvsvNCHpq6inAwKa42iqAQ
	 P+mV+tc/R0bhJCRHRKyQU6gCUekFbCKrdGkQghHAIxAqNh15pYUEQjQirgn9Xua2z18YX
	 hjeiGO1aKeutOAPkaYQsHX44om8HVnhtRuL81GmvX4SDLJB88JdXT0lrxWLAbEiBhCgL3
	 gzuqI0mqC3o0sTkmR3uoZLpq3NEqNiRoQZ7qEUa+yJFziizbpOUiBUDkojcwp37iLk77P
	 nzJlZb8I5olW8PZEyb6faKgSytWl6AopzTC7ZTBeBKVDS0085jWbMT68TGoMZ90le7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T6qD5/fg";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B098606A685
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B098606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6qD5/fg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5165555f8f.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821239; x=1799426039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=T6qD5/fgbNgxl66wKqFmlJU7ozxy0RVvtLFNXaffVO1sFZXBauwX6OfcQAWon/qM/M
         /f390dASq+NBSRcmQQqo6bKUKpvDsN1jY0yKoodHT8OkJ3VrLj8TBtsg602pw0QgmCtA
         6OC9EE+SqRLG2RKU5pvfn9QCF8NHD9S2mVJ/xOgisylxyZk2tq/g8EIOUqJHz1wCuVEk
         +gw89yU+v2rD11lyuI0es1XC53D41KvZFuvFEpixYYF/DCKuWdUexcnotJkuDoPCNaVq
         NymmbtJB3vcSA4ZKT7fLFeiiVvA2C9nrUqD8kklEvo2jdfJcVV0sHqkrcKn4WLqpCoK+
         OxXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821239; x=1799426039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=HqhKx+qUr+zJFa+IRISJClN/Jvon+KIBLqLoSenz3eUF5dyhr8gGfj6TPdpxwispsm
         8KEq7rLAATT1pI37OAbwdc3Z1FdqVcPqiWQLwoNxLOFkNTkiMqgF92QEB6L0M8l80QcU
         U9J3mIxmQiQ153VP+jtSy7aKxSbgbeMkLTOWqe6XEMgHhN7rWSyBbdf80w09NWK/+lEI
         ncDf4g4b4BTZ0kiPI+zFzzCY6aFv9AgAT+Ug8aWpLGRsQ6etYB90ZQjaIc0ILrCr+ol0
         OEOYevKYRnccTexjbxhLqFI5rrCv7mFrRA6Mp3+irlJ17lGnLF6QEZ/l3OR2suRkhi9m
         6+bQ==
X-Forwarded-Encrypted: i=1; AL+hErEx9ltYqlzgEfhYVdwqJUNJWJwYsDDa5iJaNX6n60+Qwn9jKwR+kPTXWUMsNrxx2TuNNLaL7TWKPgd9nC6E@vger.kernel.org
X-Gm-Message-State: AB4q+uHHbf9lW/KaxMyUz3yR6MtAw3qPfJtPUi7z91bWtcvdDL9CU6fd
	l0XsuoCGr0gU7EE91Gh6ePnfpbP08Jfo8dXpUG+EshtwJE7IKDHDmW8e
X-Gm-Gg: AZFdTZeDJInDPVOjH1atypuqp1zjLYoj5RrUc8DkN3NqngFje21NSv4aXNZIw9ABUn4
	9D9sRAnYJF15AIGmLUY6i/HuRMVGKmupZv4sj+Pr+v98r0r7t7pxPruUBPFSfIv7MwBU0uwgSaX
	LEwqWuzCgIk0BxLqQD2/00LOHim0nHUJssn+rG7rO9/lkm2vGgiCrOp5myAec3gZMuRhSa9uw0F
	y/Puv3dJAkL9tIa29J7LkOEb3MGUq0QONZtaSnMOfxwZsY/4PhIKRo0umdd1BGmX2HH/HQXsxW0
	rOk1HPwzCCagZ/3uJJ6uOMIqAWcyi/KvtdvlqVQfVd4W8pguW73cW08bVU9jbVpjbnzUxZsP4xn
	nvHDlkhTDoebBxj6ka3O4imS7buvaIcDS7x10pBZSAP5KzrSnViK1tut36wxnT/Tl7fbJpCqkQb
	P8ZQV/HDxHTGDHHBnqp+uLt6rhAUCxaL8H0Y6jOd0LTgIA9ER3tLFjEbxWGteBVMN2td5LOKk9B
	9xkgkjb2ITsD376G8zvKL7ghVGpKow5CGwUQ8y4C4FoFxCrFJt7qKfmcB+HWHBfTbHTTpcqftHm
	WUx3mdOgZwSqz3W2HxQQH4BHbTKaL8bL4Es=
X-Received: by 2002:a05:6000:2085:b0:4f1:5c06:7671 with SMTP id ffacd0b85a97d-4f15c067a15mr31582409f8f.26.1798821239185;
        Fri, 01 Jan 2027 08:33:59 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm82670923f8f.9.2027.01.01.08.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:33:58 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] xfs: write back the EOF folio before zeroing for a write beyond EOF
Date: Fri,  1 Jan 2027 18:32:50 +0200
Message-ID: <20270101163252.471705-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101163252.471705-1-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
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

With blocksize < PAGE_SIZE, the folio that straddles EOF can hold data
in blocks beyond EOF that are holes: a store through a shared mapping
can go anywhere up to the end of the page, while ->page_mkwrite only
reserves blocks up to EOF.

For a write that starts beyond EOF, xfs_file_write_zero_eof() zeroes
from EOF to the start of the write. Until commit c770f997a422 ("xfs:
only flush when COW fork blocks overlap data fork holes") that zero
range wrote such a folio back, as it flushed dirty page cache over a
hole. Writeback zeroes the folio beyond EOF and write-protects it.
Since that commit, a hole without COW blocks over it is skipped without
a look at the page cache, and the folio stays as it is.

A buffered write still gets pagecache_isize_extended() from iomap once
i_size is updated. A direct write does not, and it writes back and
invalidates the page cache over its own range only. So after a direct
write that starts beyond EOF, in a later page:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	memset(p + 3600, 0xee, 400);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);		/* 1) */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);		/* 2) */

1) Bytes 3600..3999 read back as 0xee instead of zeroes. They are
   written to disk if a later write allocates that block.

2) The stores to 1500..3499 do not fault, as the folio is still mapped
   writable, so no blocks are reserved for them. Writeback skips them,
   msync() returns 0, and they read back as zeroes once the folio is
   evicted.

fsx from fstests shows it as well. With 1k and 2k blocks, 9 of 10 runs
of

	fsx -q -S 0 -e 1 -Z -r 4096 -w 4096 -t 4096 -N 20000 <file>

fail, after 494 to 11636 operations.

Write the folio with EOF back before the zero range again if the block
size is smaller than the page size. For a buffered write this also
means that what was stored beyond EOF is zeroed before i_size moves,
as it was before that commit, and not only afterwards and only if the
folio is still dirty by then.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Fixes: c770f997a422 ("xfs: only flush when COW fork blocks overlap data fork holes")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
I built c770f997a422 and its parent a8eb41376df9: the parent passes the
sequence above and 20000 operations of the fsx line, the commit fails
both (400 stale and 2000 lost bytes; fsx after 3638 operations). That
is one fsx run each, with a random seed.

The writeback is done here and not in the zero range itself, where the
flush was before, because a write beyond EOF is the only case I found
that needs it: ftruncate(), fallocate(), FALLOC_FL_ZERO_RANGE, clone
and copy_file_range() that extend the file in the same way give the
right result without it. Brian, if you would rather have the folio
batch pick up a dirty folio over a hole beyond EOF, note that zeroing
it there does not write-protect it, so 2) is then left to patch 2.

The zoned iomap_begin still flushes a dirty hole (2f46c239fce6), so I
expect zoned inodes not to be affected; I could not test them.

 fs/xfs/xfs_file.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..6a493d368 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -429,7 +429,21 @@ xfs_file_write_zero_eof(
 	trace_xfs_zero_eof(ip, isize, iocb->ki_pos - isize);
 
 	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
-	error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac, NULL);
+
+	/*
+	 * If the block size is smaller than the page size, the folio that
+	 * straddles EOF can hold data that was stored through a mapping in
+	 * blocks beyond EOF.  Those blocks are holes, which xfs_zero_range()
+	 * skips.  Write the folio back first: that zeroes it beyond EOF and
+	 * write-protects it.
+	 */
+	error = 0;
+	if (i_blocksize(VFS_I(ip)) < PAGE_SIZE)
+		error = filemap_write_and_wait_range(VFS_I(ip)->i_mapping,
+				isize, isize);
+	if (!error)
+		error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac,
+				NULL);
 	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
 
 	return error;
-- 
2.43.0

