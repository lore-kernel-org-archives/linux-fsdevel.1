Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797883989;
	b=QVR7IzQsQjRYZYCRxtM5RTSRq6XOOI8wFoeEnOF4lRntx0d5INYg+plmvbR+HbIzfHZr
	 DLFdRF9z+MEE2h4MMvXDFRTljFGdc3jJpyPj05mZF4Oj4gMvK2k5wF+tsYLTAff+WdbAe
	 /mo/rIqLjSf0dsLuuhwetslAQ+/dxhydaPfAFbmXytt3xSNgGZbCp/douKxckd489uJya
	 4YoeO6H8o9gIWBlQIAf1FuGsCvENBNOiGQ209AFQr9VTGyJ93JDaSbojjypv5O5gej054
	 9SlO9lRHiIc6V8xAuVyBTeH+4qyn50CgtqUxEJWjXTIvekGqH7LjRTn0TuWxLf/duzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=q/8R9k5SS0zg4GnLQRvfd4X3LZCWlZa0P8CAISMUkZA=;
	b=xdxtK1VyUYK28xTEwC4q23jOXkrHdFpgMHZ0ocV3kdBhw034E5PCoryvIrvaQllSMUeg
	 yTDpe6qtmWyP2zRrUMIPde6eDXBoip8YBm08GDxUf46cMUABS8Mfh3nnRw6p1fqnuRt19
	 Leit8Vqzccw5DFNKpKXd0Eeq/eieTrt0g9XfAVwzm9Un4YRRfzMpnGIrrahTwu8kGfsU1
	 xH7acsLefWSTyAs983l2AFvkWAmCsKMMo6m0ziUCsanDp56RTNCdN+HBcW008HFTxY7Xf
	 kyRTAJYg1zDvTNzWCwQT9GUMIyHbqnQ5P+tTn5DPCc6iT815BfkNixa9JoDFYatX71A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=omnibond.com;
	spf=pass smtp.mailfrom=omnibond.com;
	dkim=pass header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=hlloAoov;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23850606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 20:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23850606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omnibond.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnibond.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=hlloAoov
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso38063a12.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 12:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797883988; cv=none;
        d=google.com; s=arc-20260327;
        b=VfZj7X7SAsb8bx7gOTSrkgwkTCO2znG85/tyv+4y3G/WOb/mvi4rWfUssZdZ7Z9ATh
         qmKj51rXBf2PneHEZhOwc8yms3BkSdKCJDGH+bVoAxEyZJJNYuqUv831ZOt9vQHy+5U/
         ccKlsux4alPhUr21eH+DyUzf/9FpbhcBr6vYaycTiXMCJps5n5vZaBb5k8Nv2XoNFr1k
         ptSLDfx3GxUOi/1229NnOB14uXwRghOvkMBhQoN3gqTg8K6zUWWoGWKzcTlNQ5xlXgnj
         f2AG0WMv224hIZRU5wPvkSx+KfuqLdiT4q7UbUXD4p4OwEJJhKbKx+cmHkjJMO39dGnZ
         yLHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=q/8R9k5SS0zg4GnLQRvfd4X3LZCWlZa0P8CAISMUkZA=;
        fh=sNenEmo7g1BtwKLC7/CNTpl0ADlyYu6P+8C12k0RSlU=;
        b=iHTqBn1l1fiCFJLvYJ5a+JB3K/SjGkVzxICaWsvvgLgnh6VXVNvN3S8tNaB2p9aIZ4
         2s4kVFufHIsvrqnQ6qzzllMYlulcnegsOmj8L+P3H2edyoaDohQ68snTcSM3Mve3XeJQ
         ZDdBLmlP5nn6cXPTGQlQ4IIzzFOahX0m9l/Kn3NepsHEHYC6WPnWK162ly/eJTzM72Tq
         ZB0gNxwDGuWSteXMxRjja4t1FOq+qEGXddvU+X3dBAx4USHmXNsrXBby+nxp7EPkpp7E
         i29GSBr4zo8MeWBpKbd7n4IT7JJOm7fdJyj0SaU5zzb8BdtQZjv1yAFQKe8oXzMCEP0q
         wYrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=omnibond.com; s=google; t=1797883988; x=1798488788; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q/8R9k5SS0zg4GnLQRvfd4X3LZCWlZa0P8CAISMUkZA=;
        b=hlloAoov/6CfDHy4uQndPgbxXgYVxgYzj6Yud2srpGi4kBwHC9iHHCqKx6ergI7uzn
         iyPBQNWirbzLxSd2MENQX73/hyjsw6mwEDJO1mXaocfALmvh5g2vPG9cm/znWIdEH/qF
         xFEhlg7h7c8pM6X/8LG39BVcJe6AegSnlCvYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883988; x=1798488788;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/8R9k5SS0zg4GnLQRvfd4X3LZCWlZa0P8CAISMUkZA=;
        b=t/OQrKCr0P5uqH/IG9GIljM8VAry02drFkcJABUZCvVOZ7DQHuiAuZv/Vs8vzo3nbr
         yMMCoIJz0HIU2QW5BhBlZ/NaODhg3UvXb1O8utsz2x4pKpD/OoNVZCNQ1prx2JAKu3ZH
         xvIqlGdOHQ/hNVwIVs6B3UjTpz9nI/BlcvJq/EGctDteS25DWtjF4lMqdujZNbOjrVLR
         QMNBICVlcXuDCUmwYpy7lr5Lix7olamcPNO0VmpECRlBYxxv2GmQHd2yU9Y77la/kVW9
         r6TzkMZpHMddzcjuCw2zAsLy/3dP6eVC/l2CYo+xe0tBO8B7rirw5Z7+bK3TSEcbG9fd
         7RYw==
X-Forwarded-Encrypted: i=1; AL+hErH3EX8YwM0YPxEhRIVmnGJfbCegS4QhEHoQaKqPANTFj6yqJAq2ysSChGtBJGlMofRDNPrDJE/DmTHAo4SI@vger.kernel.org
X-Gm-Message-State: AB4q+uEUhSMtKnxYoINW2ANh4qywmrV5PiIog4tyMomzG7xn++HGkHYX
	vA/YwJKRhMrVzOHkipFiaO+Odrnxwc1bpZ2TK34o4WHvS0spzS7W6PO/z6kjtos0n9dWnTc6PWq
	edgYL8Xd846lyYXcoTvdxv0dYUfX+xOjjhGFmyfP8Fkge6QesyfMJQ2FgVxA=
X-Gm-Gg: AZFdTZeyVylRVDs+HMUB+2ERXI0g2UYfz34wodGkVvKyZtlynPFhK+Bn7A4k8h0It2p
	SftRhOSDsXf7mrroKqfo9n4buSxkgS55/oZ+bmfPy1fwU5SRy7A+YNpDbfzcFfYXqExbu03tNdA
	OWuBs0xkV/egrssAZeQnQ8Uv7eq1r8mlmXox/2axlV8kft9aZNLy4RDbxnb7g1S3Ztn/uIyYhp+
	+zxwbbZNko1J21Qet4cHtckrQptxxcsvZAqUCtyAlSj73Pfz+MO3XaoM88ntdhYNkGjEE0UZec0
	DMKUTWTSLKRTdwPVZqCCDP9yeubL/HYOAIYqUf5bX51TX3ahF2eNczu9AOvwZUUmM2djlB/botY
	FXo0lkJ/8LX6/yDy1uJegh47Qe8bHRdU6FY2w3XxVg1qnw8dQN7Rt+esZ808y9aw5yecYew==
X-Received: by 2002:a05:6a00:2e95:b0:882:e3a6:27c9 with SMTP id
 d2e1a72fcca58-8f2460fc4d4mr5670694b3a.30.1797883988275; Mon, 21 Dec 2026
 12:13:08 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mike Marshall <hubcap@omnibond.com>
Date: Mon, 21 Dec 2026 15:12:46 -0500
X-Gm-Features: Aa3M54ontScO6QcIon67aM5XKIX2r_THvnKx00Mu_KpZxZsi12iVkiGzfbK9eEw
Message-ID: <CAOg9mSQdtYX_CLsFysnDGY=bjVx813bR_Ks_oLwV2t-uKDgyug@mail.gmail.com>
Subject: [GIT PULL] orangefs changes for 7.5
To: Linus Torvalds <torvalds@linux-foundation.org>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Mike Marshall <hubcap@omnibond.com>, 
	devel@lists.orangefs.org
Content-Type: text/plain; charset="UTF-8"

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/hubcap/linux.git
tags/for-linus-7.5-ofs1

for you to fetch changes up to 6d9352b5915438da4e9405c4c29fd570250e03e7:

  orangefs: serialize client debug keyword table updates (2026-12-19
06:57:59 -0500)

----------------------------------------------------------------
Linus... The patches (from me and from others) in this submission include
a lot of code produced with the help of various AI. I have reviewed
all of it and tested all of it, there's nothing in here just
cut-and-pasted from some chatbot. Some of the submissions from others
seem to be AI detected theoretical problems, but seem valid anyway
in the context of "don't blindly trust input from userspace"...

changed:

move up to 2 MiB through the page cache: This is the second
half of my attempt to move folios, instead of pages, between
the userspace buffer and the page cache.

fixes:

bound op_timeout_secs and slot_timeout_secs: keep timeouts within the
allowable range.

do not keep a write range for bytes that were not copied: don't
change i_size in write_end if no data was moved.

do not post writeback that starts at or past i_size: skips 0 byte
writes and attempts to write past EOF.

drop the write range when page_mkwrite loses the folio: don't forget
to clear folio private data.

orangefs userspace wants mode 0777 for synmlinks: kernel module
was initializing symlink mode as 0755, userspace requires 0777.

serialize client debug keyword table updates: use a mutex to keep
reads and writes to the client debug list coherent.

skip client debug keyword lookup when cdm_array is NULL: don't follow
a null pointer to a fault. The shipped userspace client always sends
a string, but a rogue client could do anything.

Free client debug mask array on errors and exit: fix memory leak.

free bufmap->folio_array in orangefs_bufmap_free(): fix memory leak.

clear downcall trailer_buf on copy-in: set pointer to null on error
path to prevent freeing arbitrary userspace supplied pointer.

avoid recursive i_lock deadlock in orangefs_inode_getattr(): refactor
logic around i_lock spin_lock to avoid potential deadlock.

cleanups:

validate returned_count before size == 0 probe in orangefs_listxattr():
check for overflow in xattr count obtained from userspace client.

prevent zero or overflowing sizes in orangefs_bufmap_initialize():
sanity check computed number of pages used in pin_user_pages_fast.

reject undersized readdir downcall trailers: sanity check buffer
from userspace.

reject downcalls whose type does not match the upcall: sanity check
response from userspace.

Preserve client debug request errors: exit properly after logging a
failed service_operation (interaction with userspace client).

----------------------------------------------------------------
Mike Marshall (7):
      orangefs: do not keep a write range for bytes that were not copied
      orangefs: do not post writeback that starts at or past i_size
      orangefs: drop the write range when page_mkwrite loses the folio
      orangefs: move up to 2 MiB through the page cache
      orangefs: orangefs userspace wants mode 0777 for synmlinks.
      orangefs: skip client debug keyword lookup when cdm_array is NULL
      orangefs: serialize client debug keyword table updates

Minwoo Choi (1):
      orangefs: Free client debug mask array on errors and exit

Yingjie Wang (1):
      orangefs: bound op_timeout_secs and slot_timeout_secs

Zhu Jun (1):
      orangefs: Preserve client debug request errors

Ziheng Wei (1):
      orangefs: free bufmap->folio_array in orangefs_bufmap_free()

Zong Cao (6):
      orangefs: avoid recursive i_lock deadlock in orangefs_inode_getattr()
      orangefs: clear downcall trailer_buf on copy-in
      orangefs: reject downcalls whose type does not match the upcall
      orangefs: reject undersized readdir downcall trailers
      orangefs: prevent zero or overflowing sizes in
orangefs_bufmap_initialize()
      orangefs: validate returned_count before size == 0 probe in
orangefs_listxattr()

 fs/orangefs/devorangefs-req.c  |   9 ++
 fs/orangefs/dir.c              |   5 +-
 fs/orangefs/inode.c            | 200 ++++++++++++++++++++++++++++++++++-------
 fs/orangefs/namei.c            |   8 +-
 fs/orangefs/orangefs-bufmap.c  | 127 +++++++++++++++++++++++---
 fs/orangefs/orangefs-debugfs.c |  70 +++++++++++++--
 fs/orangefs/orangefs-kernel.h  |   5 ++
 fs/orangefs/orangefs-mod.c     |   8 +-
 fs/orangefs/orangefs-sysfs.c   |  19 +++-
 fs/orangefs/orangefs-utils.c   |  58 ++++++------
 fs/orangefs/xattr.c            |  17 +++-
 11 files changed, 437 insertions(+), 89 deletions(-)
