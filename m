Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278062;
	b=SfPQdRQRGi/nO/e1Wvxf/ZluVWOKjV8O4Mnbe3Hk1IUToWMlgkDN6Tgcz4g+0EF2k9Fd
	 n+uqcs7Qbt4rZeb8Tc8lziAbcKrTkwschlVyzm7Qfe94KntscFnF3Y5V7TSupA0z6iIxu
	 XNeEILO+nHDc4DiDENIiRaT+AuEYr4QQdCU16YUqsk8lhr/1k2/QBaI03LPP0hC3a8lCZ
	 cEC9LmefDpvji8I6wUzHLlg8VepQMzxywd6W9QrBvoc3SNhgDjhsaz1CM8mmrourZ/ryg
	 gi83qrWdtIUvXVUg1nDI9jzWJMlnlKo9butVMBle/3HdX9+jbQuHYQ4HY2auznWJj7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=fXA2kfLFM05Eg6KapsHxe/E5AsN4xs5Vuh2nRv9o7UwMBiHFjkbWfTJgM63XMDOfLoa0
	 eVkz2XTBPB9act+TAKd85w7XN7+7m1X3T7O/eFkpiQIYDgzYi6JZvmnHra69e3EK4zWU6
	 96ZlmbULVXdBn24vG7Z4D4LSflcX0no9McLv5jhpnPyOCtNlsXmE5R/kiVk6WNZyCtEDg
	 PeoP1j16Bx/FiTSlOaRe4aZL6r0cRrP+wDTHHsGR8m83tHJwa22cbY0jBzb3iSZR/k6SB
	 0f10HLif01sjfHJ2cnNiGuWxl4WeZ3PVTiTNN9AET0YW/HFW7VXA3YkAJBUyPuFwocw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829BD606A321
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4d113bb814eso387566fac.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=QU7W+Liv9MeWsOFfRnoudV8SusL3UGQ6I5rdvcpUVYbrtn8rDsl//2ZgXCFupNRz6G
         18f+jc1W5Z1dpY+pWtaKJqR5DMIZqcoy64HvPndSbCqU1wVVRQ9RKIYOVVEFZDnKZNsK
         LsX9u4MQnHKgGYFjqIizJEfd1M2n4JIQwqdzf16ga//hogzk++RcC+4/b/V6zxazInZj
         Y4bX9KX1iaMotca8bPcJ9UXjYWHh43pffafL7Iz8bBaOTOBVsOI695jKLPcUtL7026ls
         mIBrQ0TiUc7KEH6f2XyRyqd+jfOripVsQAQIZJkwvpDInlTDJ9f7oBSbjbdrCGPgB4CX
         0Uhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=xmFtQfKUXGypUrHUEjoJ5WLz2/TcQMDu/SzX1A+EPGE=;
        b=DmNAIldTUi5/ALrYvlPuYD/3oyMCubRJSvYO71uiRw2vFDxycFWUHwrj5zmML/wix9
         oiGsflKP6xoQyFTmmgLJuBXRp+r/cLXUsRHl7TkZAobLwFzgx3Ij+SNW7MWkr5ak0kiw
         9uSLNhKKcFJBWiu3RQ35zRwjjY4Rv0JRQesGSQQ3utvKd3s1fQP/q7GR3TZxywNjN6Ic
         aHy7hpxR0oCX3WlXJi+eMG3j2msNQC7+CZjRY1BJsiGTsJfPs+OrdzAINDM2ibyoP4sm
         j1kGFFBRcKEJNkQTjyLp27JqWyhEYBhySloLlUtC23cQb4TkNqf9M7ELmvNHZPQLy07B
         dy5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=CGzkVjqkaNcnRgx0GU+9D3pNHm0NxY+C0zY2qf3YoUC4KDPox5lVkmd+6B0MnqGSFp
         fP0fn+fkgkqWUMiH/kYu2ZlqGdzpuYg1ncnfe0kORB7qE9fxSl5ajfi810nB6LOVJHwA
         yIZlDquLnrtDM8Y777rJHwJhrEJNV5SWrTKl42cRIgAq074Jh8KdfBB+eYZAyniwyK+W
         NjzXgJffRgVZ0Lp35LkigcGL5kBDXakcaYZkPrbpIZ48L3XeILtSxTuKkSllCoJYILPY
         5Mx4xfK79273gKF0JRG5OJuQABL1ZHn6QYiKqCkHcX1ttjx+4YcDgpaGtQHWPucaBEfF
         5SAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=PebuMbeJshukieEueD+X7TOEHhnRcnGzkI4oylueEqBrPLy2wdv7zOsLUua6IVqwoW
         x46ksEWEhsTwvf/pL9zWG1Kanqt84zd4nLDv5SJK8rAJ/Y0aW0IUVYm4RaEGpCllTFLP
         xIx60gm85cf4dRSm0MsJtPgvhhUIdo1Ys1T7aDxQPVvlipYYiMTOYwtyWgM00PkSVV86
         zZMeK/wiIS/3awB4d7rybyA/1QMBrLEG2Iwj7HjkEWrqymGjRKgB+Xb2rmA2Cs4TKf99
         GH2fUwlXGDUFQ+ewZUrbCv6i0Kf5e2iCxW2jBvrlGeLpAmLJxWm3R8Y2kz0dbELwggc5
         vBxw==
X-Forwarded-Encrypted: i=1; AL+hErEr7G5T8oITVtC6Buu13X8riqUEwYVbkGaNebt83vO0bDfihaiuWo2g1//Ay6WnzzbzCN9BAyfrRGMThHTR@vger.kernel.org
X-Gm-Message-State: AB4q+uFGktNetJJaVzmohtZzJml7BJ40OMPcYRf7cEtAppmezzDz3hmd
	6zQPzpcfzxtxBnR/dRoKRb65eSEHL6lbqW8fpYbl7KRV7SM7YLUcC+Hnqvcz/X2ZTgamG/dqmVB
	oCX/71GVM48ljKcnW+bGWgjSAvZLeQWY=
X-Gm-Gg: AZFdTZdHssFto5GysP93Jn5hEGpZYdFPmLMaTtxmF+RsQL0qhvf2s/mMLD8A/wnakHc
	FwyYK2pLSE+ExEickKVifhzFXs31vRON6WzTTJvW7/WN6YjYTsDmniyys5sPIOhInDATgdtVrn3
	xepTibRoMygiI8fm7H3I4qsmX4lewzmPAnDs4LGndeQGB5R0cpYL0hB3xVZ3XQY5iPo26pxLueB
	/EWTdh9Au9/XhzYzF9EaTaDXAFxQa4bwdWmy8TMoyl5wgxNnWSuKWsQTJnA6xprADAJvo+2tvny
	yhRjyw1NtDOflnKT6zfOukxhNy1bKghbiM5lZbg63Zp0vuHdC23pSVmsCnv+iCWTod/Hlc7hlsY
	jx9rOJqLC2ln3EC6hz28/32Xcr29x0/AI6aIQ+oxS
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
