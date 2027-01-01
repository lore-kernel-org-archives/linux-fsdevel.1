Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821790;
	b=ToXfWWWrvxJWZcDm/VK4fDQn8Zy8kHcb7wfskiOAvigHoXyGY/MmHmOWea7Ux5/nQ0u7
	 1mMiGaNvCyXazbhn6GdLuTppPHik5V1uqXC0zI8a+xzJWPWhoW96sXFk5lD1DtAYv/vjB
	 WyJTShxROVZp1L1rOKiPdOLfdMIS+Mcd6AIiexb9b69OOY8l7GoTsdTQkYfZpEIma36bp
	 pGmT9Zhn8/8OPEvirRDhF1C1m0A4tzv+PTnUmZWmrgsJFr+k9ASQfK8V5ue0/utFgseAX
	 F0PQ4Y4UW2Fu5cDcqVQdbSsT3HTkuU3wQXA3IOEIIsAUwZrp1C4Za8wAZPpvurObGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1gIZveTcfIRCW5JUNV+Rtkhz0oxCytorgRD7syQ3uE8=;
	b=O37GMS5FoZOwLhwnPAVQdOuYe+Kq8dTybDuc2YlBUsRpr1GMVUJSTO72Z2PssGRAX3HM
	 Q2+0xSbXxbwna3+JOVTmAkYkZW9qocfuSi+o8BdxVtUZUI6gzdBis+AOQVzCbUQxtIMjY
	 ua6Li2oYYZ808FuWDmNhrGZCJAxavmxkchKOjB364XDdHNIpfr158Mw6QfynKsICuseg/
	 eDDu5qr0EKE4KhCEM3Jw2Q8un9f2rjmtijhNm4kGd9s7UYshWNDrrKuC+dw+9O8M7QaHk
	 1kSbezVe/rk8s2XKYUC5lTA0qX795sCrkecJXmAOgyfx2d1A2u18GBdS7ZIb2sYA1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoJBz6PT;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D7C606A683
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 16:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoJBz6PT
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2819098f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 08:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821789; x=1799426589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIZveTcfIRCW5JUNV+Rtkhz0oxCytorgRD7syQ3uE8=;
        b=ZoJBz6PTxFwAW/VUMEtXtQKbzS8IOoB65ACTZXFMS1Mbs9qRTOBjkEMqKN2u1zJncG
         jaj/nR9sPtu4gZSKSWMkPvUmqN//DUK5XnCk7X+Yzlaclh1llTBF+Eq4CU0ZRhiiC48+
         KTWYSqN0Iim8qv4FXEzbFYtoZdZSjJp2ku/Ue2VC4NsN95MxFXMUFDQ23pK3NRrXxyjb
         CsKbbHA7J2nVOmcpgrBHXE7cCe+7GWezC0dOyPSujuHWXu4NRBkawE+m8hqaa0CAkG+g
         D1sMjq//Kl9ziHhh69fDzZTU5IOqgowQ8qlG2gw5+xjE48K0XGKjuI6MH+tmWKxWHKgx
         XMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821789; x=1799426589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIZveTcfIRCW5JUNV+Rtkhz0oxCytorgRD7syQ3uE8=;
        b=GO5mDRAiuO1M40w0kc4PUUL/AE2HV1qVYPLFAZxGv8hhScGo1U1fP21K72Qt/t1lvn
         n9cx0lc7OZUlII+Z4Xe/7cnKqkKv8/LaUaL5nUu4sj9XX1cr+EFWhp+XPZcbWb7/1f8V
         FCFV4TpJ97vC7zWD69Lwil7yEhoN4ots2uWqRBtKNiiFveG6T4/Nwky0l7wUx34toGsi
         9plUAg7cxEzcpASkkvFWAlNio8V7te9taH40ZT8BwTthRa9XQwrxRMOiwOSOvLXfG6GE
         4COMW4nuXdtBib9fZTOurfkn8SgU8FZ8b2scj1HCy839kpL2nzXP8rrYiSohm1zuQtso
         b2vA==
X-Forwarded-Encrypted: i=1; AL+hErFuup/Piy/opTEZDByti0nIfI9ldjxPrQuNMhuHy3psYRbgCxeD8IndGfgTXYqH47NV0VJJgOIIvG5zMHvr@vger.kernel.org
X-Gm-Message-State: AB4q+uEFarro1d/e9S+UuEFzkMeT1UXKSQIu3ZOtHjXrvnuIxmeryZfz
	1rujQSsXZ37nt9TtOCjeISNKbPUHiw2ZZo9zTYhdyM/7iZjzvY4X8nHM
X-Gm-Gg: AZFdTZcMGrSuIclr7Lo7S6VrLKDAkRol1emksMAz0a0MABkJzY89VSGBnb+DdAxgoti
	LdLvHNDbCtnD2hAw819imLGzYxkVFNtaRBHdVnD+3OJiOdwwnEJXbQkdBPQWGFjsmTAY2bX/vHA
	Mm9jfQakR75Hs7N9rfrJGD/LvIIVwkCE/gzrEMzcnVETlOj4BByf6q4t4IdwXFsk5LfAHTP9+qE
	Xy5eRAjWjdH352YRU97V0JDDtzr2I3ECms24X0G67eXNhxokioVdDvxkcY3oD9gynNOBZEUcDii
	w06w03wN6MUl+vqFvWFVVY73/5zDe7oq9qlrOJEFhjJWrocbEvLhuO8aNIJf3i2nXOag7yf+7Xt
	5MZmFcTVlwsUfjQ5udWRh/a0F8QmPoztyOwZ/Enuz4lBvceNMw7QPvPfMemT6MGFohXdmTJGE+3
	LFjKiXc+8ac0vG/mLsxc1+T3kYqfkapAVmrgyGR6u4eXlXBSuFh2lkQCm0G4J8iTDUP02fxNCbM
	iTZb/q4UGh+cCDAvKBClPCEyhSBLa05eGh7Sw2f25ppZIw03XNjbpQqkUu/CWZXsJKEDZmo/fg4
	BJgivrML/zQJocTHsuEoB0AKXXxbD6lGOePGZlSFw1hr8pLIAuEvVqNKmJC7Tgg=
X-Received: by 2002:a05:6000:1a8a:b0:4f1:44e6:54b with SMTP id ffacd0b85a97d-4f144e60665mr41616765f8f.0.1798821788630;
        Fri, 01 Jan 2027 08:43:08 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm59811226f8f.18.2027.01.01.08.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:08 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ext4: stale data and lost mmap writes when a file grows past a mapped EOF folio
Date: Fri,  1 Jan 2027 18:43:02 +0200
Message-ID: <20270101164304.472307-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi,

a direct write that starts beyond EOF does not do for the folio
straddling the old EOF what a buffered write does. Data stored through
mmap beyond EOF becomes file data and reaches the disk, and with
blocksize < PAGE_SIZE stores made through the mapping afterwards are
lost. Patch 1 fixes that. Patch 2 fixes a third case that does not need
direct I/O: the EOF block is a hole, so there is nothing to zero on
disk, but the folio still holds stale data in it.

fsx from fstests shows the direct I/O part once -Z is added to what
generic/363 runs:

  ltp/fsx -q -S 0 -e 1 -Z -r 4096 -w 4096 -t 4096 -N 20000 /mnt/f

failed in 10 of 10 runs on ext4 (five with 1k and five with 4k blocks,
after 102 to 3281 operations), and completes with this series.
generic/363 itself runs without -Z, and fsx never leaves data beyond
the new EOF, so neither case is covered today.
dio-eof-mmap.c at the end of this mail shows both effects of patch 1 in
one run.

Testing on f69035c81d74, first under User Mode Linux (x86-64, 4k pages):

 - dio-eof-mmap.c: 400 stale bytes with 4k blocks, 400 stale and 2000
   lost with 1k blocks before; 0 and 0 after.
 - fsx with -Z -e 1 as above: 20000 operations with 1k and 4k blocks,
   30000 with 1k data=journal, 1k nodelalloc, 1k buffered_iomap and 4k
   data=writeback,dioread_nolock. No failure.
 - fsx -e 1 without -Z, 60000 operations: 4k passes; 1k passes five
   times and fails once, see generic/363 below.
 - my own exerciser (buffered, direct and mmap I/O against an in-memory
   model, data stored beyond EOF up to the end of the page): 38 or 39 of
   40 runs fail on 4k, 1k, bigalloc and inline_data before; none fails
   after in 4k, 1k, bigalloc and buffered_iomap.
 - ten scripted sequences for patch 2: 3 pass before, 10 after, with
   default options, data=journal and nodelalloc.

Then fstests (51346b3cce8c, e2fsprogs 1.47.0) in a 4-CPU KVM guest with
CONFIG_TRANSPARENT_HUGEPAGE=y:

 - -g quick, 4k blocks: 696 tests, 274 not run, no failure.
 - -g quick, 1k blocks: 696 tests, 279 not run, no failure.
 - -g auto -x quick, 4k blocks: 167 tests, 76 not run, 3 failures:
   generic/044, 045 and 046, which fail in the same way without the
   series.
 - -g auto -x quick, 1k blocks: 167 tests, 67 not run, 5 failures: the
   same three, ext4/053, which also fails in the same way without the
   series, and generic/363, see below.
 - dio-eof-mmap.c in that guest, 1k, 2k and 4k blocks: 400 stale bytes
   in all three and 2000, 1452 and 0 lost before; 0 and 0 after.

Most of the tests that did not run need reflink, encryption or verity.

Not done: real hardware, page sizes other than 4k.

generic/363 is fsx -e 1 without -Z. With 1k blocks in the 4-CPU guest
it fails most of the time with and without this series: 46 of 66 runs
on f69035c81d74, 51 of 66 with the patches. Under UML, with one CPU, it
is rare: the one failure in six runs listed above. In 79 of the 90
failures of the last 60 runs on each kernel the stale data starts at a
block boundary.

One way to get that, which is not touched by this series:
ext4_da_do_write_end() updates i_size and calls
pagecache_isize_extended() afterwards, and that only zeroes a dirty
folio. Writeback of the old EOF folio in between sees the new i_size,
does not zero the tail, drops the dirty hole buffer and leaves the
folio clean. With an msleep() added between the two and an fsync() from
a second thread, the unpatched base shows it every time (1024 stale
bytes, 1023 on disk after a one-byte write into that block), and never
without the sleep under UML. Zeroing regardless of the dirty flag makes
it go away in that test. "[PATCH -v2 27/32] ext4: zero dirty EOF folio
tail before raising i_size in ext4_setattr()" describes this window for
truncate; this is the same thing in the write path. I have not checked
whether it explains all of the generic/363 failures. I can send the
reproducer and the details separately if that is of interest.

One of the 66 runs without the series failed differently: msync()
returned EINVAL and the log had "EXT4-fs (vdb): failed to convert
unwritten extents to written extents -- potential data loss!  (inode
1025, error -22)". I have not looked into that.

XFS shows the same two effects when its block size is smaller than the
page size, since v7.1. I am sending patches for that to linux-xfs
separately.

For transparency: an AI coding assistant (Claude) was used to write the
test programs, to analyse the failures and to prepare these patches.
The test results above come from runs on the commit named.

Thanks,
Karim

--- dio-eof-mmap.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Direct write beyond EOF while the page straddling EOF is mapped shared
 * and writable.
 *
 *   dio-eof-mmap FILE [buffered]
 *
 * FILE is created with 1000 bytes and its first page is mapped. Data is
 * stored through the mapping beyond EOF (bytes 3600..3999), then the file
 * is extended by a 4096 byte write at offset 8192, O_DIRECT by default.
 *
 * Expected: bytes 3600..3999 read back as zeroes, and data stored through
 * the mapping at 1500..3499 after the extension is on disk after msync().
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	int direct = argc < 3 || strcmp(argv[2], "buffered");
	unsigned char *p, *buf, rd[4096];
	int fd, wfd, i, stale = 0, lost = 0;

	if (argc < 2 || posix_memalign((void **)&buf, 4096, 4096))
		return 2;
	unlink(argv[1]);
	fd = open(argv[1], O_RDWR | O_CREAT, 0644);
	if (fd < 0) {
		perror(argv[1]);
		return 2;
	}
	memset(rd, 0x41, 1000);
	if (pwrite(fd, rd, 1000, 0) != 1000 || fsync(fd))
		return 2;

	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	if (p == MAP_FAILED)
		return 2;
	p[0] = 0x42;			/* the page is now mapped writable */
	memset(p + 3600, 0xee, 400);	/* beyond EOF */

	wfd = open(argv[1], O_WRONLY | (direct ? O_DIRECT : 0));
	memset(buf, 0x43, 4096);
	if (wfd < 0 || pwrite(wfd, buf, 4096, 8192) != 4096) {
		perror("write at 8192");
		return 2;
	}
	close(wfd);

	if (pread(fd, rd, 4096, 0) != 4096)
		return 2;
	for (i = 3600; i < 4000; i++)
		stale += rd[i] != 0;

	memset(p + 1500, 0x44, 2000);	/* inside the file now */
	if (msync(p, 4096, MS_SYNC))
		perror("msync");
	munmap(p, 4096);
	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
	if (pread(fd, rd, 4096, 0) != 4096)
		return 2;
	for (i = 1500; i < 3500; i++)
		lost += rd[i] != 0x44;

	printf("%s write: %d of 400 bytes beyond the old EOF are stale, %d of 2000 bytes stored through mmap are lost\n",
	       direct ? "direct" : "buffered", stale, lost);
	return stale || lost;
}
--- end ---

Karim Al Houssam al Jobeily (2):
  ext4: fix stale data and lost mmap writes after direct write beyond
    EOF
  ext4: zero stale pagecache data over a hole when zeroing the EOF block

 fs/ext4/file.c  | 25 +++++++++++++++++++++++++
 fs/ext4/inode.c | 19 +++++++++++++------
 2 files changed, 38 insertions(+), 6 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

