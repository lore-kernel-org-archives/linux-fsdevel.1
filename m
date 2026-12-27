Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798378737;
	b=cgNQUTWPNzaRp0wPD0qpX/8aVBjN/Ch+6Xq95boUQYp8GlV81CbgWKlbZzxz04WnfaqI
	 Osr1FcvM7xm7vkN9XkfxyEYAbQoVQUAmu5ynFwLSFam06XC96BiL5p/7wYr/AVFdcpt2c
	 Z4yTvpRvpth9xs/nWX3dNfJMtu6UGP/14k3RRW/wpRctmlggfo7NVEmpdPIJC6Ic5S0/T
	 ZWHWl89qKakX+2L1d6LX3RrOBYI0vBQHJOsm/ey/05uWnue4JOY7JIBgiqxazVWPB0jUI
	 WWdwboVSqAcEl9oh7ilP7SgD6Xo9VixyX8U5XlrVIW/6nYKqQQGwRppxbctrdgWLX/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
	b=yYacikCI6+qAoGv707ojPLW2Vj0LsqEhiq9mLA9Zs7NYOyJ+kVSwSlOV8m1Fuq8/2EpD
	 laFSua8+M2pdHCLDSmzNiwjJC3EhEaX6H+0C+HBSXBHEhz/UxHRAjDseS6edps8Zm9/el
	 DPVkHBZuUx6wC45TKp5/K9ntVQ1HHA20p+n5HEjLqlktiFkDxjPWeBkBD0WX6pIzcmFKo
	 WgncbC4K2twOQEVShusS2+q6C/RYKMpHJ173Fr11FmHkfIubgkFhj9WpMkwI1RjA26MHN
	 VHnPlkD1bxgstbD7Yb4prVBfE15oewcOUJ2L3S1s7oamhYel3pI60VjHz0rWIzhHFqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUvbmYLn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6CE606A322
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 13:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUvbmYLn
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6820c8356e4so3453139d50.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 05:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378736; cv=none;
        d=google.com; s=arc-20260327;
        b=rwu7GqechegHHk/Yo2MD7BWVYaOFAh6GK0EqYw0OSIdxN+gn0ZPi8hKaEU2f4Bct0p
         OJMyqr5aA46a6qrHcwtAjHPDSZmFKhA3AmQTDY2nPQaLgw5V/2xzVUDP+Y2tTO0wt40x
         01sodKMPcdm18x2CjPsEdnkRYIWFp4RvbHUgO2SLImog5+meiDk7usfTKgOtCDlcTIWX
         C7rpwPI6M/nPPZsvyxZzLyQ52YPHTBhOIGVFYVcE9LlvLs/4Dgi6A/lrItmw760tFuB2
         dRVh0T/8ohM83v2aTmFmJPrl5muE6nsRpQv7lz5NJtyAoubbGOO3UfHgwFKbL7WGR27y
         QprA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        fh=nyB+dTukkdayiOfBTkhLFJ1zudaBkQR+u9QBI+xviDM=;
        b=c9fXQqBGqi3BxF91LegaPZt3YLsYD2dknjFsG+J5+wEpukAKfI2uMYY00iEpy0vu1a
         LJOWGLJ4aTKBJssblQitXBQLf0XpqjjIwyvem8kVmrSZI1+kZCwgS795o0onhG8z5gB4
         c2QmC9fK6j63D/GJTKO0pgsiBhWZl5QSoIl5239uq4QldegqxkqbF6GM0tptVzL96dM9
         ySPwVUmatGwlMMeQ1SOz2vpoRxDXLQg3N/5aRiGhtBVdrMgbQVzVfO7kUs49EbLcnPKE
         HXemrrx9sVS41c7Zh6d/fGV3981JUxNEYNs0XrVfVWvZoXje1E+WIZ98XwnDlbBftTLd
         QPjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378736; x=1798983536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        b=RUvbmYLnCOZgdY3N4HlOmf1Zo0C6s1U6j1iNc3UozaM0Xy3IEMoa5i/MkKBi6wLWIc
         8gLUE3geSPyoJ2NaZ+y9mBEA4ZDgE/OHKe+15WL/bYbLgUZJpyXL4Uqy4UFoDzVXpiE1
         t/Wu+Tj8/tQM0hMm9BPAPexXFet+S3NTJFDMbRq4oetKFAr+mznicCghcSPJlVVe9Csz
         5AUU16FNHOt+ukFxIYAoXPnIIJhlVwNuZwRqP1YLHmzyRU+BKmGcW31j+5gsou2cmu9d
         ainGRFa0Kn3qBHTOvxD/PAbyayt9h259aG4MUstn8eOpMMe1p2hjhm1qBVsHA8SwB2eI
         iBiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378736; x=1798983536;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7uyALKfNf3oi4rv2dGPFKPGhgQnJ/Zf4DnvgNMtuYso=;
        b=hEe47+n7gji/dEMBGY/OI8X6qSvb8OpdBFQJhKSDHG06qxLgY6l9zNmWfYc2cg86WT
         4vr+7mwDO+IE1IoxuCcgVNP4/a7Cd2tAQmNPuz+3sezRLS5m6GkhunDvsxVKYEjTbil7
         V0cgCD9Le5i+6KWN5ouPhFM72H7MhKh1N0C560IIG7JTTSfNWG3YHAG1bdFwU2OqHI62
         lhGLDTrRlQseXWOj9JRNBB6ObYGl0aEAKWinh/lu0jnL1eHdS5m5XXGoxh6GyGPEiQRI
         Q5A7kmSnH3FIbpK+eNSsEJvEOG+mEPa45eyWmzUW0VGXBzrW8hELjzU4eIUC8MwA0fgW
         WmzQ==
X-Forwarded-Encrypted: i=1; AL+hErEAIYhfBqCgHdl9aLNIP8zUeMeSvz17FTucQegxyWsG4+2r6PN5qUNqKRRhtQO96OlMEMWpu6OAJV0ALKjs@vger.kernel.org
X-Gm-Message-State: AB4q+uGwv0zrZyjeIx++6SKBxrRBMGbf6DZtpgrsg8BNLmQ/PBnWnlOX
	XAHGIllXmdgbI1n7GUDE8MyGkAs3EiLEM7QDAhgqNXUnFyoF7jAwimNotCboxn7nHchnDEb1xNP
	XDvke0An2b5QMBJrZfzjyDpLZnunPsJI=
X-Gm-Gg: AZFdTZessAKMOQtollkmperqCblcQIj+AaKTl7TtYqFwbzeplftO43hSLz85+Zo3xBk
	2TTV1bZvK814V9KgBkYq7m84zub+AozB3z2Zy5/GSLTrKHvkFxjsBK/PEE+xaYSdTQyR/802k/h
	5Fy9ssB/wwD6e1JjSXRZGj8N9L9HTxc5d3PpG9RWghccAK3Nv8AhvRnd3SsgFF4Sam6dARQ/Q/9
	TM2CrMY9CyBvYou56+Qx1Utw3fUddEf4TeQNxB6/UabM6/d50kDJG/kBVs8u029tlR+TTFQ+TIQ
	sExhTc62VqixSYwJJxHJZWLXTBEDvqneUrTMUse0ch6umGG+9bahacAAltTmgXjayVpTwREH+xR
	c2kN9zmYuMgr2/LkGKCLZKUZAf36tC2+8eHuHAB63bg2Ilazn+LIx9It29K3YLZ20Rc7EuM1TwL
	ngj9DDrIN45/xVQQijHnqsRQ5KwkqFyyRj7JqNSApzdAjhxr7iuS99nyTNDygOm/j+vSEWkuJBN
	+JxqcAY2GnEYT5HyANJvtEdGofL+7CATo4=
X-Received: by 2002:a05:690e:1243:b0:682:16ce:f77e with SMTP id
 956f58d0204a3-68216cef8c8mr3785665d50.93.1798378736412; Sun, 27 Dec 2026
 05:38:56 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Valerio Ruggeri <valerio.ruggeri@gmail.com>
Date: Sun, 27 Dec 2026 14:38:20 +0100
X-Gm-Features: Aa3M54o95bObyWf86mCxM6154SYWG4UgD4Wrgwwl9AVmnB0_SNEKnbatmgFF4JE
Message-ID: <CAEhxtxZ21C6Jdaf0xioFUkvZtjXiVAH_54K8c2hxCPFF4u-HCA@mail.gmail.com>
Subject: Please backport 7e51399bf330 ("iomap: cap DIO reads at the last block
 of the file"): it also fixes a false -EIO on XFS
To: stable@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	wozizhi@huawei.com, hch@lst.de, brauner@kernel.org, cem@kernel.org, 
	djwong@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

(I am sending this again as plain text. The lists refused my first copy
because it had an HTML part. Nothing else changed.)

Please backport this mainline commit to 7.4.y, 7.3.y, 6.18.y, 6.12.y,
6.6.y and 6.1.y:

  7e51399bf330 ("iomap: cap DIO reads at the last block of the file")

It has a Fixes: tag for a6d3d49587d1 (v5.15), but no Cc: stable, and it
is in none of these branches.

The commit message speaks of extra zero-filling and of -EFAULT. On XFS
the same bug also makes a valid direct read fail with -EIO on a healthy
disk, and the error stays after an fdatasync(). No I/O overlaps in time:

  pwrite(buffered, 100 KiB at 0)
  pwrite(buffered, 28 KiB at 100 KiB)
  fallocate(FALLOC_FL_KEEP_SIZE, 4 KiB at 160 KiB)
  pread(O_DIRECT, 1 MiB at 0)      = -1 EIO     (expected: 131072)
  fdatasync()                      = 0
  pread(O_DIRECT, 1 MiB at 0)      = -1 EIO
  pread(buffered, 1 MiB at 0)      = 131072

  Direct I/O collision with buffered writes! File: ... Comm: ...

The second write leaves a speculative preallocation past EOF, as a
delalloc extent. The fallocate() splits it, and a part of it stays
delalloc after writeback. The read crosses EOF, meets that part, and
iomap_dio_iter() returns -EIO. With the commit, the read stops at the
last block of the file.

I ran the program below on vanilla kernels, in a VM (x86_64, XFS with
4 KiB blocks):

              as released    with 7e51399bf330
  7.4         -EIO           ok
  7.3.11      -EIO           ok
  6.18.71     -EIO           ok
  6.12.123    -EIO           ok
  6.6.166     -EIO (*)       ok
  6.1.196     -EIO (*)       ok

  (*) without the fallocate(), and with the free space in pieces of
      64 KiB: the "frag" argument of the program.

The commit merges cleanly into every branch but 6.1.y, where the context
is different. There I applied it with patch(1), with fuzz 2.

This was found and tested with the help of an AI assistant (Claude Code).

Thanks,
Valerio Ruggeri

---- dio-eof-delalloc.c ----

/*
 * A direct read that crosses EOF gets -EIO on XFS when a delalloc extent is
 * left past EOF.  No two calls overlap in time.
 *
 * cc -O2 -o dio-eof-delalloc dio-eof-delalloc.c
 * ./dio-eof-delalloc /path/on/xfs/testfile          (6.12.y and later)
 * ./dio-eof-delalloc /path/on/xfs/testfile frag     (6.6.y and 6.1.y; the
 *         free space must be in pieces of 64 KiB)
 *
 * "frag" leaves the fallocate() out.  Before v6.10 a fallocate() converts the
 * delalloc extent from its start, so it does not leave a part of it behind.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define KB 1024L

static void must(long ret, long want, const char *what)
{
        if (ret != want) {
                fprintf(stderr, "%s: %ld (%s)\n", what, ret, strerror(errno));
                exit(2);
        }
}

static long show(const char *what, int fd, void *buf, size_t len)
{
        long ret = pread(fd, buf, len, 0);

        if (ret < 0)
                printf("%-34s -1 (%s)\n", what, strerror(errno));
        else
                printf("%-34s %ld\n", what, ret);
        return ret;
}

int main(int argc, char **argv)
{
        void *buf;
        long ret;
        int b, d;

        if (argc < 2 || posix_memalign(&buf, 4096, 1024 * KB))
                return 2;
        memset(buf, 'x', 1024 * KB);
        unlink(argv[1]);
        b = open(argv[1], O_RDWR | O_CREAT | O_EXCL, 0600);
        d = open(argv[1], O_RDONLY | O_DIRECT);
        if (b < 0 || d < 0) {
                perror("open");
                return 2;
        }

        /* Two appends: the second one makes the speculative preallocation. */
        must(pwrite(b, buf, 100 * KB, 0), 100 * KB, "pwrite 1");
        must(pwrite(b, buf, 28 * KB, 100 * KB), 28 * KB, "pwrite 2");
        /* Split it: writeback now leaves a part of it delalloc. */
        if (argc == 2)
                must(fallocate(b, FALLOC_FL_KEEP_SIZE, 160 * KB, 4 * KB), 0,
                     "fallocate");

        ret = show("direct read, 1 MiB at 0:", d, buf, 1024 * KB);
        must(fdatasync(b), 0, "fdatasync");
        show("the same after fdatasync:", d, buf, 1024 * KB);
        show("direct read, 128 KiB at 0:", d, buf, 128 * KB);
        show("buffered read, 1 MiB at 0:", b, buf, 1024 * KB);
        return ret != 128 * KB;
}
