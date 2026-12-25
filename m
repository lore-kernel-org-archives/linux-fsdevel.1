Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235377;
	b=XGsPIPBYa/nRF4Ep9ScZESu/Xpp91bfCGK0TpP8NEpnEJWFG0LNJO6pQVFOKKZqOZzsT
	 jiAsVtq6BrOa3+20AcgoY/kh1DJ6kkTKSz/U6+zwFhTrSTQ5Gcnu4rVNd+OXBjnFJiv6A
	 LJ0jQ8Y2h6tXNW+aGzSu/GxrDsVFlyo2JMgqw5id34Ng7/2TIf8G1vNX7QTpPofo+KFrv
	 VuJUSHjgQ/gxCd88bTVt02Rbk5mFp8S5SlaXQExGK+4xZDTg36mK9+P4iHTZmsGHrwRbZ
	 nT0EjnOWWyKGxslDbC6XTNju8p++/n9zFXiZvms36CMUzykNb5yIVFTF0SoffAdLdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
	b=ZV3c5wK9mY/ezDnx2V6Dy+VtUXHVEF/Jqc/qg7fwTd89gRhcYOoQQx95qZanP4m4bXw2
	 kLEWjOehinX+OmzNZAV9z3uROoubZ6hJxqDt2J/2VPjMKlGbSV5f01zpFz+gzzRXDFBXo
	 tfw/naeCljVp0C3KJKCx867zg8Sa56Hbw/8p63Jld7728pfNg0NAJNf5KLAz6/X1vj24L
	 ZK42VzH0yFZsU57FpuTmTDIIqUPspnwXg54VDjhA2EurInokWy05UTwYCXHspZ4rcmFB3
	 AxzrQ11plbmeNRUbKKUN0nvYrvFCSI2vSqPH8VGST0uNk+LeaG5dzouf0b+9wWqapUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=QHA9G08T;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9A5606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=QHA9G08T
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9248f394562so39457396d6.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 13:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235376; x=1798840176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
        b=QHA9G08TWsSWY7HbGWW8gmx7wlyK5kxEGv6bhU0d2dUt/Mc8j5enasluYh0jLTZe2C
         8MVS2jYsIzZ126vri2NBD6/yow9Np6wi5W39NhNLzF3tJ+SmPf5ea3xf8ja+hSqL5xul
         BHl/v5dbEHe0pF4jXsIhrWwNcQZ7aVpxnFGSWAbI0kj3hFU+wafxuFv6vNPc18ihaH6X
         +WOhpMeG6xD/vHXqdf7BlcZRDxe1MddXDB4e80DGSou6464Tdmnz+tZA5DNCT/NYjaee
         egCc/bsMqAyzVOYYWb+N0kfkeJn4wD9L/ZSzbErCEmCtJOejhElfDJqxApOVh6daWm8m
         hFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235376; x=1798840176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
        b=TdQNnSD9tuthIcziPKTG4HYcr5YBY3zxDUS69Ao1KTFgWg+bs97wkPXz0skTPAO+8l
         YRdp06AD79j/2GVkA40RZ1NHC6w7zulechkrs1rdpwrai0HAEgEMD7sIyN9F8qzdGAsO
         /id1hgcVJAGR3tTP4mamXD7+C6DmQUxUJD0KDmGtxhmirrPNL6r/O0bR/ZOvuprJIvkC
         qYMf9yBU343CaMOY7pTXgYtuaNkAlRlU7RMfH31PcvGsz5+Kr0AgeShfLYheeOId1kfY
         bvG14is2FNwr99dfDAhazY+/8z7xScAPU8IPzJwuFp/EEIfLDmA7tcBvkVQikzm7f1Ru
         aA3w==
X-Forwarded-Encrypted: i=1; AL+hErFbsiRtzh/CskmKcX4TYN6SW9he0a49/NAx5BaReLdI32y5bxG3FwsRfayX2WaWOcPlGdDMMccQk9I5fjvU@vger.kernel.org
X-Gm-Message-State: AB4q+uHJIKbG6c9gY4xMpAawtJiMq+l11SFw+uTqjU2oMHAKfAc4PF0h
	0pR3/UXOL2W5wQbWBJpWwV/FuA315N2D1SI0r4LI92nuYKkbDUMnuJ55GhhV+1y3/Uk=
X-Gm-Gg: AZFdTZcQTILKsmjmyLIirSTppiHn7IpIyv5a+kuPvw6N9RIOp5fORvK6YH4TIfl+NP6
	H3s0jzRR4zJdYv4XxvPKqQziyCdDX/bfuqc9EaK44DdJ+lvWpmZFrczI6HlUf8I9N2Y68UEgNKf
	UenWhBGKAieYKdVQ7OH5G0ymiRC0BSLZsFBgQiqAEuftd+Cx5gGwVjb7D9D1MnFubJ/4Un6Xu2r
	Mv4HwQ+du/5l6tKkp0FMNhY8NHNgFuUAq+wDkFbCU1BJFD9V+wcQYOx1RypEyPVJVvogvLbB1gf
	ZfMsMYM8p/yM6hev7cJKsYC6y3JZq2wYoX/S1/1X1rqO6MiOhmqNN/x6Nsf8PruUHnsuF3gWzt4
	ShYPa/4bBuoDtuisUly1E41mSfJu5foYknaa9AqTgvR1wbxu/X3fELwzu4lHFHyk11zF8C8dR54
	iJTs5kiNCWt/7Qmgvg/9GU9qUOxvPhAaHM94VS7bjqK9ivi/UHTOXnv/Lo/jZV3TR12nNwH1FmQ
	RmP6uFWyynj7COiZ2If9ksb1VXSQwXK8l2hMPgmn/DiAfxNMc41/96Hju+kHdHw6q9BcaHQPNyF
	nSsZR3GqmkPMN4iqUZaGeSL9bfjkKYGZeO1NyMkFO4a2z5wu3je5jpMbl6J+hDUznu1jkR77JvS
	aNv+gIDxqMvZ7durN7gmsUEXvO6rc2BZF6G4ZIuI=
X-Received: by 2002:a05:6214:418a:b0:924:97d7:693e with SMTP id 6a1803df08f44-9249fdb3e82mr222717636d6.50.1798235376133;
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:35 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH v3 0/2] fsdax: handle short dax_direct_access() ranges
Date: Fri, 25 Dec 2026 21:49:04 +0000
Message-ID: <20261225214906.860966-1-amit@modal.com>
X-Mailer: git-send-email 2.56.1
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

dax_direct_access() can map fewer pages than asked for. Earlier changes
caused fsdax's copy-on-write, unshare, and dedupe paths to skip a check
of the returned length, which can result in reads and writes outside
the mapped range.

For example, dm-stripe ends each range at a chunk boundary, so
dax_direct_access() returns a shorter length than requested. On a
filesystem with both DAX and reflinks (e.g. XFS) mounted on the striped
device, fsdax doesn't respect the size of the mapped range, and can
read/write outside of it.

The first patch minimally fixes this and explicitly returns an error.
A copy-on-write PMD fault whose copy fails now falls back to PTEs.
The second patch makes the above scenario work properly across such
short device boundaries.

Tested against v7.4-rc5 in a VM with two pmem devices, beneath a
dm-stripe target with 64 KiB chunks, XFS with reflink=1 and dax=always:

- unpatched: funshare of a reflinked file corrupts it, and a dedupe of
  two identical files reports them as different. Additionally, PMD
  write faults across a dm-linear device boundary copy the wrong data.
- patch 1: funshare fails with EINVAL without corrupting the file, and
  PMD write faults fall back to PTEs with correct data.
- patches 1-2: funshare succeeds and dedupe returns a valid result.

Reproducer (needs a 1 GiB pmem device, e.g. memmap=1G!4G):

  dmsetup create stripe \
    --table "0 2097152 striped 2 128 /dev/pmem0 0 /dev/pmem0 1048576"
  mkfs.xfs -f -m reflink=1 /dev/mapper/stripe
  mount -o dax=always /dev/mapper/stripe /mnt
  head -c 1M /dev/urandom > /mnt/a
  cp --reflink=always /mnt/a /mnt/b
  xfs_io -c "funshare 0 1m" /mnt/b
  cmp /mnt/a /mnt/b

Creates a dm-stripe across two chunks of a pmem device. Unpatched, cmp
reports differences. With patch 1, funshare fails with EINVAL, and
with both patches cmp shows the files are identical.

The bug was reproduced and fixed with the help of an AI coding
assistant (Claude Opus 5.5).

Changes since v2:
- Patch 1: incorporate Alistair's suggestion to copy before inserting
  the entry in dax_fault_iter() and fall back to PTEs if a PMD copy
  fails. Also unmap the range before the copy.

v2: https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/

Amit Prasad (2):
  fsdax: check the mapped length for all dax_iomap_direct_access()
    callers
  fsdax: iterate over short dax_direct_access() ranges

 fs/dax.c | 127 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 91 insertions(+), 36 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

