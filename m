Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488352;
	b=R/0BPDc05YOPH2q8xJ1dvdwefZYUj2adMRHhZZpITmVKYS78gPnRjzccpkOZzG5/0km3
	 LJBbzJeUvDkpAHiSTFF+gNfmB4ONBtYwlU17zoxBY0FvTsLBeMQQnyMP00ZChn+G/yExJ
	 YbRFh7jEqKgtYE8Qkv0tTllx5hs8rLh7MMoNLae/SGTtjI6U3Nif0cMQdTgw73cXK6KL2
	 XlyAenfr/GB6k3yXKDRuEOp0Y52oYjjiIVUUvBTuBvyueEXcN8Od5FGlObWg0QG2bs6Se
	 CK01IWi+/VDKhtlSMwPvi4KPDwSD4INqB9ATLOqbkbpUV9JA7bcl/st2TrflgyvJkJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
	b=MOwgDddQIJBKJnbt0hQFS5i0lBmzxMLOosl/719PQTUdbfcew4eqa1tCFTM8VG0oF8+K
	 I2oDovlSHo/wfSncG4jPp4f8dHSbODRswmMZ3zk5utyqDEvnMjkfD+N+BmkZwLZlN8dK5
	 FI8IzA/iJXbUz7RcR6OqgDl+DNTa/P+LX3F03mryfx+AUK0q03GR9w8E6AA7S6jogW7nw
	 x3jh8EXUUQ7L3xMGVXicd9pU711auh3PbWSrF21b4EbWhP+t5mkEnrS2YnV1xkfpDaMad
	 DjNiNz/xvxAPBWakcpX0FekMTrpoDE1tTeSRrAf/t+vfai1JcLCVzfM+V82+wYXDQiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQn7HaiV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C890606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C890606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQn7HaiV
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56020306a65so167461cf.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488351; cv=none;
        d=google.com; s=arc-20260327;
        b=cvURXWokNodoF5t8pGbtrSAIYslYz+L3kUKW/OgIT7mrTeEjOa3GSd8Y9Qj1c2ecqe
         dEg4oX9DGe4kqYsupRQvnF98rlNc+EPSuIufQ7a+47rVw3vJvpQNgdMR6nD4uXec9Uf+
         2E8nM4qMvRbtfYTqwY/S5pwO7mfS6G7J/A25t96x+pr+qSaVRof+hoUAD88+YwN3pr6x
         gGRehy9/pP22w74i6b0FbjCHj517P27Bn1EOaJKUDbXHN76Os+FIP9lyAftAk+coOU5Y
         +jRZA9ctYOlXgx6Zhzmu+0Nr49IE3ri5YFjVDR44EOuroDgQneYKQaH416u5WdlG/w01
         Y5cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        fh=OYmoxHKsT3h7e61voiHNHUX50neftaq5BAZiXPnbSRs=;
        b=aFg7oZFuLn+6C12JPXb0FGcLSebDzwYno2h5lCrLI8j9YDjwLaWOLVXY+dd8YIkSx5
         9ociB9b3T5MzPiYjSXf3QS5zaOGeuXXENPhAPxRJQxYbFpkr1vDGFOu+Yb57njI6yocw
         zRwZEtzN8K/Be/TDFcYlUlvOgQ6nNpjw1P7A/hzVic4nEaZXby9ZdIGmJnkI7Zmq5Wjl
         UvqCOwxzxWhzEiQRArM3NGtbS5b0nK37pH05invtzrqrUyXl46mnaefxCYOR1H42kZtI
         5jjCNCvfTkcrE40bjKPzZSTRcjlkaSalaADPFt0NCqLOu1YBp+pBA4JXFr/rXM1aZVdr
         Osrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488351; x=1798093151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=gQn7HaiVDkmcZ6XcrnDWQpbe8jvTqafiobzfFoT/koIGf22CEwUaJmynUMP1VgBSy6
         EYyMd9TeDR6OGu20NYvD++shZOQM8Cwik0iUy0JMWGZoVcJaSy5PZLGbp5i4GpxmDrEM
         KNeIoK60IWGwkmdSxAat45Iv04JA34amhCbg1xuUJue4XnmXQlisxeiPwMmsxii3kAis
         rxf9wzpznxHWl7P+sbeiFHxIPm6xI0op6dLq5gVMbPonJxo9ah84N45ES/Fa9WxH2J48
         bsVVTnanjo8ATMGsCIbMbyeS0tk1GD8Uz6Ta5FFkl977TUWvvev0D8WwA7PJrdoLtRSB
         4C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488351; x=1798093151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=yIKyTi9MRy6kOZCT5kkMmU1MAUaQPB22smOJr7jeF8Vzp+zCNEii+8XR11i++di4If
         gg7q3rFksUDNK2bEb2945LSmP8cx9Ld/qRbXOqKleDTOkUI+oyOxumJ5ARFc4vcBHuL0
         Ga2HWZJcFrFk1JxPngeD1Tl+VHv7oEfWQPugUXfNl7oq4cxyTYGDx83jCgCzuZ8h6fE+
         oFQa86emwIcSpOwbJzMN7CUkLrOfpi3qfOgrPRz3WbMCVFszB5uXR8+x0o/8kIuAqiQ3
         PWlXxJbQexFpPJGfOzC0RkCTfoIkKOP3Ms7vNAJD+W1m4WD+NIirtJRut/P8X+ulYu/p
         JRTw==
X-Forwarded-Encrypted: i=1; AL+hErHFlJf2sjyEqNJhGstyOMywLryhiQRYPGehI04/uG+4hKsuEsiuYmLwTLALr6PmrP/STsn5lro3JS005awD@vger.kernel.org
X-Gm-Message-State: AB4q+uEGP63dTd1Nq7YjF1hVNKV5Wkf3dEwJj5zYAj0a2eYTE6XFhr7X
	X67F0DjwY4/4m2neDuaSsVgKuspBhMKjyIsnojYQE5XEvN9pv1pF5ENr3U+R3dut+6cCDDfxRsC
	H30LTg11uc3AqOsdY8PO3cxgLzbhaUixfHtHb2lVv
X-Gm-Gg: AZFdTZdqntJU1hB2kIm2EeK/vlum41TTuOE3uC5aoisP9dIHNaIvBAIrqsei3F6BqPr
	Esrsvm+ggHISmR0vZXp0s4J8IEqyivQJnYlHHxrK+z+PFUsH/OhYXqlw+SwwxjQ17Wg/cJwSDt7
	mNza8TfbkVuntjfE1kkTrzG2K5rKgQM+jAY86lKhLOT5vBAOm2/GnUQix9IbjJI8PnXshin6V2y
	fQ1K/vd4mEHIa70afN+WWH8OC6kEytxD+9TkOoJPSvA8CKbwULf4dsVBdnARuXPkWOBFfjsUB0H
	g5gTJE5SNSeVQQTnbvarnpXcDmHz9WqTmktGL479PlwXCaIS7/UwzK4yIaEPU7Q1V3aJQn7UXpf
	cmkox1dSVic5uUuJ1PioDfktJXP1vT7CzGxeDd1JhtKZya8r7SHfpS+LhYDwUxRC9aAVlJUM+PV
	kuiLd0chItZAmnzdnX//qJzvPx4EwfkFuC4R5y1qS37MVOFFo=
X-Received: by 2002:a05:622a:408e:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-5604aef3253mr6924801cf.28.1797488350769; Wed, 16 Dec 2026
 22:19:10 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
In-Reply-To: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:18:59 -0800
X-Gm-Features: Aa3M54qFqSjVAO2twF4q2IOeoN1dC94a0cH6xdqMxgNTVCPePf8D-h4nEaaOjNU
Message-ID: <CANruzcSRf7KGq7fJEJs70EOL3mSwztW4oj6TfDEdZE0K+wVCEw@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:54=E2=80=AFAM Pankaj Gupta
<pankaj.gupta.linux@gmail.com> wrote:
>
> > Device-dax on top of virtio-pmem is a cheap way to give an application
> > in a guest a large heap.  With 1G alignment the guest spends about 4K
> > of struct page per GiB instead of 16M, the mappings are PUD entries, an=
d
>
> This is interesting use case.

Thanks for reviewing Pankaj.

>
> Is there host side code (QEMU or another VMM) to try this with?
>

Yep I had it locally, now posted it as a QEMU RFC:

https://lore.kernel.org/qemu-devel/20261217042552.1929711-1-souravpanda@goo=
gle.com/

Other than that, I have been testing with CHV.

> The RFC said the virtio side needs a spec change that would be sent
> separately. Has that been posted somewhere?
>
> Thanks,
> Pankaj
>

Here you go:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

Thanks a lot for your review.

> > the guest physical layout never changes.  What it cannot do is give
> > memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> > application has touched a page the host backs it until the device goes
> > away.
> >
> > This series lets userspace punch holes in a device-dax instance, with
> > fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> > madvise(MADV_REMOVE), and passes them to the host through a new
> > virtio-pmem discard request.  The host frees the backing, for example b=
y
> > punching a hole in the backing file, and the range reads back as zeroes=
.
> >
> >   Guest
> >   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
> >        |
> >        v
> >   vfs           vfs_fallocate()                              [patch 5]
> >        |
> >        v
> >   device-dax    dax_fallocate()                              [patch 6]
> >        |          1. block page faults on the device
> >        |          2. zap the align-sized mappings covering the range
> >        |          3. -EBUSY if any page is still referenced
> >        v
> >   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
> >        |
> >        v
> >   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
> >   =3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >        v
> >   Host VMM      punch a hole in the backing file
> >
> > The granularity of a discard is whatever the host can free, 2M for a
> > hugetlbfs-backed region say, and has nothing to do with the size of the
> > guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> > discard zaps the entries that cover it and lets them fault back in at
> > full size.  Guest mappings are never split:
> >
> >   guest mapping   |<------------------ 1 GiB ----------------->|
> >   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
> >                                         ^^
> >                     released to the host; zero-filled on next touch
> >
> > Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> > to 4 add a ->discard() hook to the nd_region and the virtio-pmem reques=
t
> > behind it, patch 5 lets a character device implement ->fallocate(),
> > patch 6 is the device-dax side and patch 7 a selftest.
> >
> > Changes since the RFC:
> >
> >  - Patch 5: let every character device through instead of only those
> >    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
> >    instead of -ENODEV.  (Jan Kara)
> >
> >  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
> >    overwrites device data, so it now skips unless DAXDEV names the
> >    device.  (Sashiko)
> >
> >  - Patches 2 to 4 were one patch.  It is now split into the nd_region
> >    hook, a refactor of the request path and the new feature.  The
> >    ranges are checked in one place, nvdimm_discard(), which also
> >    refuses a read-only region.
> >
> >  - Patch 6: reject misaligned requests before taking the per-device
> >    lock for write, clear the device_dax binding flag before waiting
> >    for readers on unbind, and fail a request that the ranges of the
> >    device do not cover contiguously.
> >
> >  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
> >    device that is too small.
> >
> >  - Rebased on current mainline.
> >
> > RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpa=
nda@google.com/
> >
> > Sourav Panda (7):
> >   dax/device: validate mmap offset alignment against dev_dax->align
> >   libnvdimm: add a discard operation to nd_region
> >   virtio_pmem: factor request submission out of virtio_pmem_flush()
> >   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
> >   vfs: allow fallocate() on character devices
> >   dax/device: add fallocate() discard support
> >   selftests/dax: add devdax_discard tests
> >
> >  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
> >  drivers/dax/bus.c                            |  42 +++
> >  drivers/dax/bus.h                            |   5 +
> >  drivers/dax/dax-private.h                    |  17 ++
> >  drivers/dax/device.c                         | 195 +++++++++++++-
> >  drivers/dax/pmem.c                           |  15 ++
> >  drivers/nvdimm/nd.h                          |   3 +
> >  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
> >  drivers/nvdimm/region_devs.c                 |  45 ++++
> >  drivers/nvdimm/virtio_pmem.c                 |  31 +++
> >  drivers/nvdimm/virtio_pmem.h                 |   7 +-
> >  fs/open.c                                    |   3 +-
> >  include/linux/libnvdimm.h                    |  19 ++
> >  include/uapi/linux/virtio_pmem.h             |  49 +++-
> >  tools/testing/selftests/dax/.gitignore       |   2 +
> >  tools/testing/selftests/dax/Makefile         |   3 +-
> >  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
> >  17 files changed, 818 insertions(+), 40 deletions(-)
> >  create mode 100644 tools/testing/selftests/dax/.gitignore
> >  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
> >
> >
> > base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
