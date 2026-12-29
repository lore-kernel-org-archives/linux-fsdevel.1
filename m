Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798538142;
	b=IHwIW+3omKPZjLKhoCKWT817T3F03am8nO+uMpMRIe0JQfRtaJiJ++mC+qw0DNHZlh75
	 e0cjHuiVFkN/EmhXIIlR+DK0K4uY9zyyp4BoohV2gn8P0iwxI4lwdBd8s1nfQFv4TWFWL
	 Du7PoA60yO+5SAl/w+bbhsfTBV6edRDv5NN4rQi1NGkA6QZuodFklHiGDvGl7LsqNhqCl
	 4lOM1yEil7p6FjgG+kezUmK5r0DM3yNFAO1tKaw6uIdpw5XY7ErQdkZk4WaMaL13sGLA+
	 L/34jXnshHsCGayYF++PgZF2DLDM8upm/RvWXWNMx7lL8KeBQp3P08cNTVX/kR18lNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PCw5L7pgVUliwIIpTYO+sen28VveL4tN29ca8fm0D9w=;
	b=cXECiA0z59owSe5a3zpu3TMoiXlQTUMFUww1i5FYs4+ym3r0/gF8phL3DKtYiQA1AsOy
	 Epb9m5G70IQKvA019mljjLS4QN9KgYlVQAZgxFdrmpNz68x7GWwl+BUQTGzIOAKtqiJ6L
	 nDhEPosN88GjxLSOMxQHB88fZVVYYTQrQiW/l1MJjzEvBUuYiZ2MSkvUQ/y6QAs9vS1T2
	 A7/ICRipsOdK4W66ULrDfdiNqraeiGcnRCa7ifImjPCDPHAVObUJfr6xvL7eaVgND3bDJ
	 TYnkVEL7zmFtcY1cPjYgGTZfMmY5oQDrjt546MWBYwp7End7oDX2lMZvz0/IDbkEktQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DJRozXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0588F606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 09:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0588F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DJRozXN
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5c9ca2d73so4188653e87.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 01:55:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798538140; cv=none;
        d=google.com; s=arc-20260327;
        b=bzTKkQXu0n1ga01reWC4tsHztejiKKim/UnkOzsLV1WP5TjcBtyOvHQ/xV1ZcV4RbP
         6MupYr2uObjDUq/7MkXfGQu4HpXnxOzWftYnEP8/RfShazkhjUqxqRdzZU9DUmj7bTS/
         8Wt6B3QIN1QUh0BIeqeZVSzbszTKCGsdRNsgPGv29nnLSDl+kkRMHWcRlg+AnJdYnqRE
         AEKxz3GtZlz1aWtRhfj7NE0Tl8xPZbA+v2/5IdUN81KQBpdB0qvwQmIfBfNc3FAbVvS8
         XNLSYOHQvmOnlbfsqJnFboA1ozPgVQJD4WZejUxQ4K8DdyCMoZiusIOurjRC8pTHHfq4
         mQmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PCw5L7pgVUliwIIpTYO+sen28VveL4tN29ca8fm0D9w=;
        fh=uchtbD+l0mkl005SoIpoChJFFQRCabADWs9Pz/eBztw=;
        b=RG2cyjuahkLx+r0voljowmnEwVqEGwgTtSnPhRVGcmvbBi6YVu1CbJwJBqps8MjZYT
         pIw8UOFEpF3yHI5oZ+4bD8QR/ikNv4ZqD+sOgd0pvJgM7gVzqkJGYcccRVvyAGILacbZ
         /uZq+bTax0GMXw+N2xBQZUQ3RSSItPb8CnPuIC+UzbSN8KcAqdbWsIh6S1ehcjZWeU7L
         HxdPZBYUFmG+HA0pI1a2JFVFLv4fqlahNX64w0fM1xcRwybdGCuc7oWSVsmhOYlf83Ow
         iJg7zVG4W2rtYBTa1MxhT0tNnTJDhg1Fr25tZehHanVD7aZugq1EB5PBWcIiC9YRsvKM
         WYOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538140; x=1799142940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCw5L7pgVUliwIIpTYO+sen28VveL4tN29ca8fm0D9w=;
        b=0DJRozXNxuU4tV5YWj4OVKHnCM8poOK3xd+PNHvbclHcDIlt+GEfu40fe6fDSsyXFY
         2KjYAOh7sA9PWIBsGek5AmVacfjYMwPE8iBYIr86/e0lHgbILPPT+sd15MhTSGUL2+QQ
         puofAUqQljje8N2BekdR9AEuY4/GsIjZTmcrvZAWxTccExpgCkexAGdQN2XBH6Uh8h8o
         G5DmUbxaqAPjWfxjYHxzs1AVd2RSZkTd35VrYqDqbAYIWqunfYS5ajXc265TeT0yxZFj
         fYPdtp3ryb2kWA61I3WHFfS284nu9w3GBoluTeTJygxSLu0kPHN7zjLe7u+Zlm2ebPWa
         HsQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538140; x=1799142940;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PCw5L7pgVUliwIIpTYO+sen28VveL4tN29ca8fm0D9w=;
        b=fqJrOS0+7xfLq6F1pCbNth+NzeoIwq2pBB3XfsiAfh/N3/r4JmFdG9QBe5swBBU8UX
         Ja5NtnHxyLq9jB829WLdhKWFq0+JEvrJ432aSVdwtfBsXLW4I1S4tXJ4yr7q9BPa3ye/
         x0jqKnCKLEwrNQbhy0gSORjgTrLJA+Qk9FYxvFSDtIe6/tDo5wCmdi8RXB7c6q2keqZL
         KXByTXe09dYJtvcOq6MuPotpJ1fB+5WlCntn2o9GzbY5QHhKgjcOtp11uK+IlxVjGd9A
         SiPLnos1A4hkse1qut3HowcyPaEVghzCfc9rM7Tu/9dPIIagMBfO38fMsgwCUc3JfvDJ
         LDBA==
X-Gm-Message-State: AB4q+uGSqLqymy8OvXc8tST7WYmaBU8RzNrQi40oUWUqi/RwZq3nqTwR
	vtUO/W+xAia9F9BaPKqAwSQKJcWcxKUdIXxHCHBUtlV3sOXu1vWg0/6qMqZuPpZ/f/5y3DfmBiy
	i+Np0UzIqWl5HmCKNq0NOAtaCJHNpvbHTtA==
X-Gm-Gg: AZFdTZck0iX5F00d75tbiwsdIjZZizyoD953/Xxz/XPHVWfCtRR94AspAfhTz0HXkte
	OtHzqcapWxqWfCRRl5q1SQZKtZdFqt4EcG52SNR+qZsDBNjgEewAnkRZXQ5E9XzPOsTRKCWQJzB
	VWamYKIm46sPlPk0A+89cbzoU9dIKrjHY+KzeM7lDvsJkcFmCpJJPKOGR0aTOTdOTED3IpquvJ5
	5he3X9KQ3V7+h7R5pCoJ/0lWgLDKg0A2Ai5wTVVhUXvwZPA8Tkn5tDG5jHMUXxVwJ1fvo5o43Bv
	NpZxNjJ4p3S37bFdMAig3Gck0zMZY/bcpbk34RdliVh8+dZBrQI+qfiNvINXKJiO1sNyLERES4a
	My5XwjddHmnKiZAixHiepZ90r/jZzOyRA/2gzynw+QnfPkwwDXoKkZkvVREmZEjRo43XHHpLTib
	1ziogH5mSZ84Snkm02uLdwT7onz4lCiHBFT0KFXXIb38zKN9Q4
X-Received: by 2002:a05:6512:308a:b0:5c5:cc52:c4c2 with SMTP id
 2adb3069b0e04-5c5cc52c692mr3867632e87.15.1798538139755; Tue, 29 Dec 2026
 01:55:39 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chengfeng Lin <lin2530632123@gmail.com>
Date: Tue, 29 Dec 2026 17:55:26 +0800
X-Gm-Features: Aa3M54ob445hKvt_rbQDGsFq797np5UT847zoeGNrHRg67hxArJuCt09ApDopjs
Message-ID: <CANGjgdnVSKUB1RNnVn2n10rO2sYUCGbuye9OasLYupW16E5=kQ@mail.gmail.com>
Subject: [DISCUSSION] fs/namespace: Can listmount() return early for leaf mounts?
To: linux-fsdevel@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000ef90950663c2cab6"

--000000000000ef90950663c2cab6
Content-Type: text/plain; charset="UTF-8"

Hi,

On v7.3.7, listmount() can scan the entire mount namespace just to
report that a mount has no children. I tried a three-line check that
reduced the mean time for this query from 298 to 177 ns in a namespace
with 30 mounts. With 2076 mounts, it went from 11.34 to 0.20 us.

For these queries, I asked for at most one mount ID and set
mnt_id_req.param to zero (no previous ID). The stock kernel skips the
requested mount itself. It checks each other mount to see if it is a
descendant. For a leaf mount, there is no match, so the search runs to
the end. I found the same loop in mainline at ec4bfec84a86 [1].

A mount with no direct children cannot have any descendants. I added
this check in do_listmount() just after security_sb_statfs() succeeds,
while the namespace read lock still protects the mount tree.

        if (mnt_parent_id != LSMT_ROOT &&
            list_empty(&real_mount(orig.mnt)->mnt_mounts))
                return 0;

I kept the existing behavior for LSMT_ROOT because a query for the
entire namespace can include the root mount itself.

In a separate test, I added 8192 sibling bind mounts and used Intel
Processor Trace to follow one forward query on each kernel. The stock
kernel skipped the specified mount and examined 8222 others, including
pre-existing mounts. The patched kernel returned before entering the
loop. Both calls returned zero.

For the timings below, I disabled tracing and booted each kernel four
times on the same Intel Core i7-12700KF. The benchmark ran on CPU 2
and cycled through sibling leaf mounts. All calls returned zero. Each
mean includes equal numbers of forward and reverse queries and excludes
mount setup.

  Mounts   Calls/kernel      Stock (ns/call)     Patched (ns/call)
      30        327680                 297.8                 176.9
      36        327680                 330.6                 182.8
      60        327680                 439.2                 187.5
     284        327680                1430.4                 189.3
    2076        163840               11339.5                 199.0

For a mount with children, fetching the first ID in forward order took
about 8-12 ns longer with the patch at the three smaller sizes. The
difference was under 2 ns at the two larger sizes. I also used LSMT_ROOT
to fetch all 2076 IDs in one call. This still uses the original loop.
The mean was 21.12 us on stock and 21.75 us with the patch.

Buildah queries mounts under /sys during chroot setup [2]. I traced
32 runs of buildah run --isolation chroot. Each run made one listmount()
call with room for 512 IDs. In both test layouts /sys had no
child mounts, so each call returned zero. I could not verify how many
mounts the kernel examined during a Buildah run. The traversal count
above applies only to the microbenchmark.

I timed 256 separate runs without tracing and saw no consistent speedup
for the full command, with or without 2048 extra mounts elsewhere in
the namespace.

The savings grew with the number of mounts, but at 30 mounts the check
saved only about 121 ns per empty query. Given the small slowdown for
some nonempty queries, I'm unsure whether the savings warrant a patch.

The attached leaf.c repeats a forward query on a single leaf mount.
If /dev/pts has no child mounts, try these commands on each kernel.

    cc -O2 -o leaf leaf.c
    taskset -c 2 ./leaf /dev/pts

Thanks,
Chengfeng Lin

[1] https://github.com/torvalds/linux/blob/ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7/fs/namespace.c#L6424-L6486
[2] https://github.com/podman-container-tools/buildah/blob/abaf02af5a7c6a083716a1b04d4d725cf069c5c0/chroot/run_linux.go#L482

--000000000000ef90950663c2cab6
Content-Type: text/x-csrc; charset="US-ASCII"; name="leaf.c"
Content-Disposition: attachment; filename="leaf.c"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAKI2RlZmluZSBfR05VX1NPVVJDRQoj
aW5jbHVkZSA8ZXJyLmg+CiNpbmNsdWRlIDxmY250bC5oPgojaW5jbHVkZSA8bGludXgvbW91bnQu
aD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzeXMvc3RhdC5oPgojaW5jbHVkZSA8c3lz
L3N5c2NhbGwuaD4KI2luY2x1ZGUgPHRpbWUuaD4KI2luY2x1ZGUgPHVuaXN0ZC5oPgoKc3RhdGlj
IHZvaWQgcXVlcnkoc3RydWN0IG1udF9pZF9yZXEgKnJlcSkKewoJX191NjQgaWQ7Cglsb25nIHJl
dCA9IHN5c2NhbGwoU1lTX2xpc3Rtb3VudCwgcmVxLCAmaWQsIDEsIDApOwoKCWlmIChyZXQgPCAw
KQoJCWVycigxLCAibGlzdG1vdW50Iik7CglpZiAocmV0KQoJCWVycngoMSwgIm1vdW50IGhhcyBj
aGlsZHJlbiwgY2hvb3NlIGFub3RoZXIgcGF0aCIpOwp9CgppbnQgbWFpbihpbnQgYXJnYywgY2hh
ciAqKmFyZ3YpCnsKCXN0cnVjdCBtbnRfaWRfcmVxIHJlcSA9IHsgLnNpemUgPSBzaXplb2YocmVx
KSB9OwoJc3RydWN0IHRpbWVzcGVjIGEsIGI7CglzdHJ1Y3Qgc3RhdHggc3Q7Cgljb25zdCBpbnQg
biA9IDEwMDAwMDsKCglpZiAoYXJnYyAhPSAyKQoJCWVycngoMSwgInVzYWdlOiAlcyBQQVRIIiwg
YXJndlswXSk7CglpZiAoc3RhdHgoQVRfRkRDV0QsIGFyZ3ZbMV0sIDAsIFNUQVRYX01OVF9JRF9V
TklRVUUsICZzdCkpCgkJZXJyKDEsICJzdGF0eCIpOwoJaWYgKCEoc3Quc3R4X21hc2sgJiBTVEFU
WF9NTlRfSURfVU5JUVVFKSkKCQllcnJ4KDEsICJ1bmlxdWUgbW91bnQgSUQgdW5hdmFpbGFibGUi
KTsKCXJlcS5tbnRfaWQgPSBzdC5zdHhfbW50X2lkOwoJcXVlcnkoJnJlcSk7CglpZiAoY2xvY2tf
Z2V0dGltZShDTE9DS19NT05PVE9OSUNfUkFXLCAmYSkpCgkJZXJyKDEsICJjbG9ja19nZXR0aW1l
Iik7Cglmb3IgKGludCBpID0gMDsgaSA8IG47IGkrKykKCQlxdWVyeSgmcmVxKTsKCWlmIChjbG9j
a19nZXR0aW1lKENMT0NLX01PTk9UT05JQ19SQVcsICZiKSkKCQllcnIoMSwgImNsb2NrX2dldHRp
bWUiKTsKCXByaW50ZigiJS4xZiBucy9jYWxsXG4iLAoJICAgICAgICgoYi50dl9zZWMgLSBhLnR2
X3NlYykgKiAxZTkgKyBiLnR2X25zZWMgLSBhLnR2X25zZWMpIC8gbik7CglyZXR1cm4gMDsKfQo=
--000000000000ef90950663c2cab6--
