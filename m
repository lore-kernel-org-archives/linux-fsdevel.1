Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796883678;
	b=fRJBpEwQ8ZfY5SJQNOQ1gSK/gV75maGPZq/Lyfc3iq4SM4kHkNmiy5l0jVSyEEk/Tng6
	 vDaOBNvnF1+5KPctlZ8JtSvK8WmTR3el0g1qbWI65C2+2uO1Iux9hNM6iiwfJir1GjCOd
	 bbQ5xS0mgRdVarNG0KQXVD+/4dVcHbB313YQLelTnbkKJWw7mhW6xQEMF/q3WGk10/CL0
	 V0RQnzEu95EzNKQHtHK5xsfACJMO+mMbKPkT6XIsqaPSZHm8wem126CSr2GqRWrj0QBLO
	 PSsJm2l8SZU1TWe3mDzJGtlq+KbIzJcpRxTA6DUDv2Q2/9GhhlHYm4c1vGGMwon/OWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883678;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xAkYN2+p36peN9p2xZTh4oKNlPuyTqu8AiMrXshyhWs=;
	b=gOLbgPBsUVQZgrrj8P7tqaLYpKoAF6GvxuQzhshPCu6u5aXMrP/arcVOyx22jWUhWnDo
	 Vmq2QYBAnEK0GEZMy8B0AwC/0Jf4yBfbwbUWCZOAd0puq26jfjGFt23iwKse5fq+Kl0Z/
	 yf0qhbSymoqinrXk5cJWtxsGo4I8jT16iOeZCKMhX0Zw40WhW8OSmLzOohJabm5qBr5Hx
	 NVZR/Vd3NxN1oPfQw6XdBlZ6x85IhMW1haw4GOti3gFmxnzSv3X7hwTYRmfOdunMtEQ0H
	 RrzjJMx1p5O3eBoqyDSrRUNgSpfzBdgMTfCpNdxlfj8fk1DIxCWwrPrMtz6Hy8QC7xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9SlmvKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1733E606A325;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9SlmvKa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796883677;
	b=AVh5keP7LvaQojrJ3KWE8CBor6cjAxA0KQv/c5PZhJkzgHZtDo6JBKey0at5NqvLtU6T
	 ySbSlWoPpPRqSQ2EGLBggMnMvJSE5GeptXwtUl8fba9AVK/frSa3SdhsyMLR+oHHkgZbg
	 //HQ2nXH8taX2OTiFeJo6s7vO/r8F9OOvr7k5ngQ90qyXCMLjAP/OHhxn3KpwyQXMxoiH
	 w8f931Ug5iSHkIWRKO/IR8v9c/1jJVWhEiT2LXqm+wgGn1D+y1opc32YdStMkX2Hzj9FI
	 ZwiWIlcVq9vfgGkIErbYV4hq0zw5anULxiZ3mTdD+dmQFOlfFlQu9c3R2imo5K9TPSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796883677;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xAkYN2+p36peN9p2xZTh4oKNlPuyTqu8AiMrXshyhWs=;
	b=1GRLEAI7DSnMv91vrnqz0ukG8BswSi2mgX3uIVhRoYx7KzEIcox4Z1WkmqdE2LPzCq1v
	 sFPjad3QwPTr5iCt6VLjlDP/2KDj/ixq7n9dIF2LApvrVU/Ryfs/4WBNOIQxc6JMfPuTc
	 TxtTNW+zlnsg2kLBpjdd2CX6WXk7/RpwGXy8QK1NBCi3zEI17M8qLAJyw00AUHhucEFuS
	 o0d23Wvma/eU4IPObcBszfvaDtVVdT4BgOf/MBJS5WZ0/pkgtAUnKG7+gI+0zofFHKUSl
	 I5AnbT61ggj+tNu9TxOjl0ZAX6fDJnayOzvMAEu3PrxWklo1hmeJipAWQX8z5AOTBlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FF9D1F00A06;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883677;
	bh=xAkYN2+p36peN9p2xZTh4oKNlPuyTqu8AiMrXshyhWs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n9SlmvKaM1Ui7igNL7YHcC1ETedyDQGM7CuE7Lenmc4sOighasMCcAKsWtaf1Xcph
	 C5oha2V69/kjSbyJbkbMOsj5F3ZelLrk+ITBksAbAi5De4J/Zb9AyTe7w53uQB8i7S
	 MvzadWLXDoShFbnVivwdGl5PELRvpyU5spRsyygld/rBKJHi+L2HmXjnGGZ+e5eNDe
	 FRYl1upcj7RuMILps9zynxNGjJ7ZlXfXzGm41ER5+7JQq6MHkI8qITeEjW7KWS+LEc
	 ZRH+VMKfKM4QFA81/F2gekIwVxmhZ72OixoiWcrNsLRSbk6W4NT9gx7108S/Mvg/aU
	 2ORNXBVpqcl1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A34FB51E09;
	Thu, 10 Dec 2026 06:21:16 +0000 (UTC)
From: David Crawshaw via B4 Relay <devnull+david.exe.dev@kernel.org>
Subject: [PATCH v2 0/3] fuse: fix data loss when writeback races a
 write-through extending write
Date: Thu, 10 Dec 2026 06:21:09 +0000
Message-Id: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANVEGmsC/3WNQQ6CMBQFr0L+2m9opUVdeQ/DgtJXqQswLVQM4
 e4Crl1OMm/eTBHBI9I1mykg+ej7bgV5yKhp6+4B9nZlkrnUQsiSTcFujOD3wOgdl6YUhb6c1cm
 A1tErwPlpD96rH8fRPNEMW2UzWh+HPnz2xyQ27288Cc4ZuVKQtdNK2hsmHC0SVcuyfAH7w1xav
 AAAAA==
X-Change-ID: 20261127-b4-fuse-wt-eof-7b71469853be
To: Miklos Szeredi <miklos@szeredi.hu>, 
 "Darrick J. Wong" <djwong@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, regressions@lists.linux.dev, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, 
 David Crawshaw <david@exe.dev>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796883676; l=3305;
 i=david@exe.dev; s=20261127; h=from:subject:message-id;
 bh=8EPyyZFr3Ef2QoykIEFSIUrosY2HwaOsFWmER+d4LnE=;
 b=vWcAo8fIqtejaCHdTPTVDOxHJcyVoL3KFBIs/FrI4FwBXu85l6sdFm0lJrSu8k2ui0mDWtbHR
 BD0rl+cKvrsAsk085kWJzS2TwtKVWShdUQwWK/hxwLsTW7wXG+9NYy9
X-Developer-Key: i=david@exe.dev; a=ed25519;
 pk=eQfKiR9S2peqiHuuNGCAaWlxwP+RerhKT2wVxakCrjQ=
X-Endpoint-Received: by B4 Relay for david@exe.dev/20261127 with
 auth_id=1661
X-Original-From: David Crawshaw <david@exe.dev>
Reply-To: david@exe.dev

Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
a write-through pwrite() that extends a file inside the folio
holding EOF can return success and lose its data. This happens
when that folio is dirty and writeback of it starts while the
FUSE_WRITE is in flight.

The mechanism is that fuse_perform_write() unlocks the folio before
sending the request and only updates i_size after the reply, and
iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.

Patch 1 keeps a folio that straddles i_size locked over the request
when the write extends the file within it, and updates i_size before
the folios are unlocked, like iomap_write_iter() does.  Such a folio
is always the only folio of its request.

Patch 2 adds a deterministic selftest case for the data loss, and
patch 3 one for the deadlock v1 had with multi-page writes.

Reproduced on v6.17 and v7.4-rc4+ (9437ee8b6cf9); not on v6.16.

Data lost in the reproducer:

                                   unpatched        patched
  WRITE delayed 200us/0/2ms        1428/1500        0/6000
  8 mounts in parallel             3229/4000        0/4000
  EOF in a large folio (THP)        811/900         0/900
  selftest case (patch 2)          50/50 fail      50/50 pass

The multi-page write beside writeback (patch 3, and a go-fuse
version of it for 30 s at three WRITE delays) deadlocked v1 within
seconds and runs to the end with v2, 0 data lost; it also passes on a
lockdep/KASAN build.  fsx with mmap on, and the 48 generic mmap and
buffered-write fstests that run on a go-fuse loopback, show no change.

(All testing done on x86_64 KVM guests.)

Changes in v2:
- v1 kept the EOF folio locked at any position in a multi-folio
  (big_writes) request, so fuse_send_write_pages() waited for the
  writeback of the earlier folios with it held, while writeback,
  which locks folios in order and sends a batch only once it has the
  next folio, waited for its lock.  Found by sashiko and confirmed by
  Eric Yun Lin Chiang on x86_64 and ARM32.  Now a request stops before
  such a folio when it already holds some, so the folio starts the
  next request and is its only folio.
- New selftest case for that shape (patch 3), with the test server
  advertising FUSE_BIG_WRITES.
- Link to v1: https://lore.kernel.org/r/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev

Disclosure: the bisection and the patches were produced by an AI
coding agent (exe.dev's Shelley, using the Opus 5.5 model).
I reviewed the work and wrote the bulk of the prose.

#regzbot introduced: ef7e7cbb323f

Signed-off-by: David Crawshaw <david@exe.dev>
---
David Crawshaw (3):
      fuse: update i_size before unlocking the EOF folio in write-through writes
      selftests/fuse: test a write extending the file beside writeback of the EOF page
      selftests/fuse: test a multi-page write extending the file beside writeback

 fs/fuse/file.c                                     |  37 ++++-
 .../filesystems/fuse/write_extend_eof_test.c       | 177 ++++++++++++++++++++-
 2 files changed, 212 insertions(+), 2 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261127-b4-fuse-wt-eof-7b71469853be

Best regards,
--  
David Crawshaw <david@exe.dev>


