Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821233;
	b=Q8g0gvCmA9yERCh+ifzXg3rq/n+x6C/tDR8yGPsfNj17sp6ABXTCEaDdOCcbdQa8eQjH
	 R10GqsCB6LxRxVKpjDJhFwVsXclBrNi0Hm+Wb+lqPZ4H7f+ZQ19xawauHt5ZhfRXhtQzm
	 Qn2gF9vMhaOlxrUPNEj4fGA7yrK8GOF6kYXTkak/3x1bw49gY/6Px1GuUBMnsjQvfAN13
	 sEc9v3Syno5aC+atvrLYzy9SUeg4hHAwRIwjIuqo65ODZ4L35MQLXue/AwxKh77Bvz64z
	 +F+yeyK61ndKVVURh0bqXoKERudJTZ8+K81Ab7ld+sN4hcraTmywmw/ajSLqiW8hfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mR+kUKhv1HjouIuUpSC8vzBTI5+7AbAYrkxLfsfud+8=;
	b=E/9jOmh2ou/vW9ykD64Axr/pyrZMnJ105CL+L9UT4kGPpqcwziymNvYbIOAQfr/tBJA+
	 Ca803jgxaM6UOPTdsjTdSmgzLgIbagLyvec/Rby1/VsvUEMlRrEWNOMa2xK7SZYZ3UfMB
	 GAM00NwptHzF4n7TNZpqUb1Lzp7bkFb8f516JZaiKD4lwmqkyR0JkugrHffueci7U1srM
	 EXCdkfi3xZ/5KxcCy8mi5DTiwvU4WSUTD42qeiWDiUyzfvsj4dcFp3muAbyRm+Wftsd2g
	 cOHhqKEodOlN5KCh3g1AqQcEcSbRwuOAWuKgGak0K0Jyh2Y055iBhEq3oFVu4nXlEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu1Lb5nv;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D60E606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 16:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D60E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu1Lb5nv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61049025e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 08:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821232; x=1799426032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mR+kUKhv1HjouIuUpSC8vzBTI5+7AbAYrkxLfsfud+8=;
        b=Xu1Lb5nvI8PFwJEVX795+aTRcUkkvLb9gdHx6OjMbCTVQqsEFZrRdY+rAPuNMMFPBE
         fn1sNkWiOknuhoDMY2p7FvU1KHjLlqXTgW6tnG8iWRckD/vRUjg2eFHiLYWJy3yNp8BD
         zeukj6XNEdfbbZOnDQPsQksPinS6W0iD2MFhEI4G9LGBo1B2pcPr0R/p94IQUYOLYrwD
         vjfmeLAT6zM5NOe9d8cpGji7thr4Lzz6aH1h/PcJhuIc3kY0QA+n+uh2DI/+MGYjDEWT
         tTOtMMcvmcxpGvjfjqw2KN6x/Xp/vuDGjRuuCNGcoID4RWPb9NK8/FYc8uuHyq4zWtJw
         dJ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821232; x=1799426032;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mR+kUKhv1HjouIuUpSC8vzBTI5+7AbAYrkxLfsfud+8=;
        b=QNa6zeRizkEkOD6WjPzeUrYYvsuMhiRFcoc0d2/fSDqXxiMNNx+Kk20ApLgkZ6P8ER
         8ZdEvYLVgzS2C5S0G9npymJduRPWV6dNG76YZpjY9k3bNNg/zBLlqEudqXgEWdY1QFpn
         choqUdqNiaSq0T3UFKX6zKJalULZpDEc6NZ2UhdFV3tb+l8fdCtMPGrfTBu2CTAKOu69
         vJLp+zwZ1HWAFNPacJu1YLMzybrsY8sYxKTycJe1ope1CHgQvOVh7gNsbfDNb1fEbpyg
         gpax0kOLKMqpVpuNajG8PY95G+PYRqfiecSTCW+TPcuHdc3daMK/Yan6qobdys5eDl5Q
         oVCQ==
X-Forwarded-Encrypted: i=1; AL+hErEW0kUwVKepJmht8iH9Ya/4mnKb+nTqEcRLmBpYqBIxio8u6JjZCLzQ+sX1EvSJYBukzVabCrzVaSIoDWZv@vger.kernel.org
X-Gm-Message-State: AB4q+uFyzJLRi5WG1KA/ldtZ+paHRvwuRNNIow6upuWPlWrN4Ocv+Hdn
	devPCpUGdQsUX9q+5Pr54fwoJUl8FFc5jv/fc3Tqc2S4vfy02CtlKgIlhg1vXUM2OqA=
X-Gm-Gg: AZFdTZcYVrUXxypB7iaJlNp7WG2baBw60HkcaFUak0trGFcWwaGD9cY7QJnzXdo2tOW
	BNXDuT4Ea1tpckldM8XLqwp+1d6mlBX0TUTjQKkeWOxd2UJhtZlIcW9skh50YNRDxpZXbWSEPtG
	z85nTAaYw46tTJ9h9TM7/zC4hG0Tj+yZLS8i276Yv/RwWYFppdt8qoeQiDdWSXDmlgfUfjhZHoa
	jV2oC9yhAfEkDX/jppJjUH6G7gO+F/lnDvf+Y9OYyHKUfscSM+SHn98EVGOhJbvIl9Ln6YYe4Z4
	4gSc+nYI/yohrfbT/pp5ibmGTPHS8/f2UHtu7Id/FC9Ff3XbY6dsuqGgylTuiT7EOcKb8eDBugO
	P4rxlgyIULNbGb2d9XqJFuRer7hUH7mFwi0wWzvj9FYOEKLl/jcEVQ+lbx8SgAbTnVYf7mpcw5f
	SSUIWjtBoMP9XbQawsdwcVGYAEnJwzE2oidPwQzs+JsaUAH5SxfKVHiSnZGUo05//0OpIDaPjrN
	NzQgea3h+0m7p9ay+AvlKJQFLSxE89tpGygEriov3ei13rY/k0ZPJu1WFp1u2pLiteH6U8/Yqfm
	vg8s0upPPsSzKgEFFcTqTudvUghEgvSFiK1VF42/tLzkcxgDHcR2fWtI
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr502767125e9.25.1798821231478;
        Fri, 01 Jan 2027 08:33:51 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm82670923f8f.9.2027.01.01.08.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:33:51 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 0/2] xfs: stale data and lost mmap writes after a direct write beyond EOF
Date: Fri,  1 Jan 2027 18:32:49 +0200
Message-ID: <20270101163252.471705-1-karimjobeily@gmail.com>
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

since v7.1, a direct write that starts beyond EOF leaves the folio that
straddles the old EOF as it is when the block size is smaller than the
page size. Two things follow if that folio is mapped shared and
writable:

 - data stored through the mapping beyond EOF becomes file data, and is
   written to disk when a later write allocates the block;
 - data stored through the mapping after the write, in the blocks
   beyond the old EOF, is lost. msync() returns 0.

Patch 1 has the sequence and fixes the regression. Patch 2 closes an
older and narrower hole with the second effect only: a store through
the mapping while the direct write is in flight. It can be dropped or
reworked without patch 1 being affected.

I can only test 1k and 2k blocks on x86-64. By the code the same holds
for 4k blocks with 16k or 64k pages; I would be grateful if someone
with such a machine could run the program at the end of this mail.

generic/363 runs fsx with -e 1 (junk beyond EOF through mmap) but
without -Z, so fstests does not cover this as far as I can see.

Testing on f69035c81d74, first under User Mode Linux (x86-64, 4k pages,
no large folios), mkfs.xfs 6.6 with -b size=1024, 2048 and 4096:

 - dio-eof-mmap.c, 1k blocks. "stale" of 400 bytes stored beyond EOF
   before the write, "lost" of 2000 bytes stored after it:

                  base          patch 1       both
     direct       400 / 2000    0 / 0         0 / 0
     aio          400 / 2000    0 / 0         0 / 0
     aio-store    400 / 2000    0 / 2000      0 / 0
     unaligned    400 / 2000    0 / 0         0 / 0
     atomic       400 / 0       0 / 0         0 / 0
     buffered     0 / 0         0 / 0         0 / 0

   2k blocks: 400 / 1452 for direct and aio on base, 0 / 0 with both.
   4k blocks: 0 / 0 everywhere. "aio-store" stores one byte through the
   mapping between io_submit() and io_getevents().

 - c770f997a422 against its parent a8eb41376df9, 1k and 2k blocks: the
   parent gives 0 / 0 except for aio-store (0 stale, stores lost), the
   commit gives what base gives.

 - A stress program (four AIO direct writes beyond EOF submitted at
   once while a thread stores into the mapped EOF page, random sizes):
   with 1k blocks every round fails on base, and every round still
   loses stores with patch 1 alone. With both, 300 rounds each on 1k,
   2k and 4k blocks without a failure. I can send the program.

 - fsx -q -S 0 -e 1 -Z -N 20000 with -r/-w/-t 4096: 9 of 10 runs fail
   on base (1k and 2k blocks). With both patches, 30000 operations
   each: 1k blocks with -r/-w/-t 4096, 1024 and 512 (twice each), 2k
   with 4096 and 1024, 4k with 4096, 1k without reflink with 1024, and
   buffered (-e 1 without -Z) on 1k and 2k. No failure.

 - The tester that found this (buffered, direct and mmap I/O against an
   in-memory model, data stored beyond EOF up to the end of the page),
   1k blocks, 2500 operations per run: 5 of 10 runs fail on base, 7 of
   7 pass with both.

 - With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, DEBUG_VM and XFS_WARN:
   dio-eof-mmap.c and 200 rounds of the stress program on 1k and 2k,
   15000 fsx operations each for direct I/O on 1k and 2k and buffered
   I/O on 1k. Nothing in the kernel log.

Then in a 4-CPU KVM guest with CONFIG_XFS_DEBUG=y and
CONFIG_TRANSPARENT_HUGEPAGE=y:

 - dio-eof-mmap.c and the stress program on 1k, 2k and 4k blocks: base
   fails as above on 1k and 2k; with the series 0 / 0 in all modes and
   300 stress rounds without a failure on each block size.

 - fstests (51346b3cce8c, xfsprogs 6.6) with the series:

     -g quick, -b size=1024:          1034 tests, 210 not run, 2 fail
     -g quick, default mkfs (4k):     1034 tests, 207 not run, 3 fail
     -g auto -x quick, -b size=1024:   272 tests,  90 not run, 2 fail

   The failures are generic/453 and 454 in both quick runs (xfs_scrub
   6.6 aborts), generic/794 with 4k blocks ("non-zero data in gap
   [4080,4096) after shutdown+remount") and generic/753 and 754 in the
   long run (xfs_repair -n: "attribute entry #0 in attr block 369,
   inode 68 is INCOMPLETE"). I reran 753 and 754 (twice) and 794
   (three times) on f69035c81d74 without the series: they fail in the
   same way there. The whole quick group with -b size=1024 on
   f69035c81d74 without the series gives the same result as with it:
   1034 tests, 210 not run, generic/453 and 454 fail. So the quick
   group does not see the bug either.

   generic/224 did not finish in the long run: after 40 minutes the
   kernel log still showed "page discard" messages, at a file offset of
   169 GB on the 1 GB file system. I stopped the guest and continued
   without it. Alone it passes in under a minute, four times with and
   four times without the series. Its writes are buffered appends that
   start at EOF, which these patches do not touch, but I could not make
   it happen again on either kernel to show that.

Not tested: real hardware, page sizes other than 4k, zoned and realtime
devices, hardware atomic writes (the atomic line above is the COW
fallback), the long tests with 4k blocks.

What patch 2 changes for users is described below its commit message.

ext4 shows the same two effects in its own direct write path, and not
as a regression; I am sending patches for that to linux-ext4
separately.

For transparency: an AI coding assistant (Claude) was used to write the
test programs, to analyse the failures and to prepare these patches.
The results above come from runs on the commits named.

#regzbot introduced: c770f997a422

Thanks,
Karim

Karim Al Houssam al Jobeily (2):
  xfs: write back the EOF folio before zeroing for a write beyond EOF
  xfs: call pagecache_isize_extended() after a direct write beyond EOF

 fs/xfs/xfs_file.c | 75 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 70 insertions(+), 5 deletions(-)

--- dio-eof-mmap.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Direct write beyond EOF while the page straddling EOF is mapped shared
 * and writable.
 *
 *   dio-eof-mmap FILE [buffered|aio|aio-store|atomic|unaligned]
 *
 * FILE is created with 1000 bytes and its first page is mapped. Data is
 * stored through the mapping beyond EOF (bytes 3600..3999), then the file
 * is extended by a 4096 byte write at offset 8192: O_DIRECT by default,
 * buffered with "buffered", O_DIRECT through io_submit() with "aio" (with
 * "aio-store", one byte is stored through the mapping, inside the old file
 * size, between io_submit() and io_getevents()),
 * O_DIRECT with RWF_ATOMIC with "atomic". "unaligned" is O_DIRECT with 512
 * bytes at offset 8704, which is not block aligned.
 *
 * Expected: bytes 3600..3999 read back as zeroes, and data stored through
 * the mapping at 1500..3499 after the extension is on disk after msync().
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <linux/aio_abi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <sys/uio.h>
#include <unistd.h>

#ifndef RWF_ATOMIC
#define RWF_ATOMIC	0x00000040
#endif

static ssize_t aio_pwrite(int fd, void *buf, size_t len, off_t off,
			  unsigned char *store)
{
	struct iocb cb, *cbs[1] = { &cb };
	struct io_event ev;
	aio_context_t ctx = 0;

	memset(&cb, 0, sizeof(cb));
	cb.aio_fildes = fd;
	cb.aio_lio_opcode = IOCB_CMD_PWRITE;
	cb.aio_buf = (unsigned long)buf;
	cb.aio_nbytes = len;
	cb.aio_offset = off;
	if (syscall(SYS_io_setup, 1, &ctx) ||
	    syscall(SYS_io_submit, ctx, 1, cbs) != 1)
		return -1;
	if (store)
		*store = 0x42;		/* while the write is in flight */
	if (syscall(SYS_io_getevents, ctx, 1, 1, &ev, NULL) != 1)
		return -1;
	syscall(SYS_io_destroy, ctx);
	return ev.res;
}

int main(int argc, char **argv)
{
	const char *mode = argc < 3 ? "direct" : argv[2];
	int direct = strcmp(mode, "buffered"), aio = !strncmp(mode, "aio", 3);
	int store = !strcmp(mode, "aio-store");
	int atomic = !strcmp(mode, "atomic");
	size_t wlen = strcmp(mode, "unaligned") ? 4096 : 512;
	off_t woff = strcmp(mode, "unaligned") ? 8192 : 8704;
	unsigned char *p, *buf, rd[4096];
	int fd, wfd, i, stale = 0, lost = 0;
	struct iovec iov;
	ssize_t ret;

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
	if (wfd < 0)
		ret = -1;
	else if (aio)
		ret = aio_pwrite(wfd, buf, wlen, woff, store ? p : NULL);
	else if (atomic) {
		iov.iov_base = buf;
		iov.iov_len = wlen;
		ret = pwritev2(wfd, &iov, 1, woff, RWF_ATOMIC);
	} else
		ret = pwrite(wfd, buf, wlen, woff);
	if (ret != wlen) {
		perror("write beyond EOF");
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
	if (rd[0] != 0x42 || rd[999] != 0x41)
		lost++;
	if (pread(fd, rd, wlen, woff) != wlen)
		return 2;
	for (i = 0; i < wlen; i++)
		lost += rd[i] != 0x43;

	printf("%s write: %d of 400 bytes beyond the old EOF are stale, %d of 2000 bytes stored through mmap are lost\n",
	       mode, stale, lost);
	return stale || lost;
}

-- 
2.43.0

