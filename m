Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592527;
	b=XcXBc2hyi9mYkCW+d0Q8FZyysAk9U+BDwFhaWdpRmo/G4VBxKr6Zumi/Lo7Xo5r7EEAt
	 uesB8hx01hF6H5JHK4V3eskVG5VKfdNjcClv9Cpg4kwEDpeMVhecBAFLIJCu66L+GZmre
	 fm8Vy7TjL4CcTm2RD/BoaD8qT/QrjeqnPdauFB/jjnJTiTy8AP7wT53eIolcAIiR4sfgG
	 I7zwrjt5xLuDHBXuGZWJvB9VsKF/GKPyyZl91uN8gYSfdVmJsqnCL7kip277ewNqGuEIn
	 M59pHD4ed4CCkz8eul4QhHKzPsoiNRNMt2Mi6T5bzkYJmW8qKCOPhx73/qHzmOi5Vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592527;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ixQ6QxbZJY7TTXpdwqeh5x8Hc0aaxK5p9JfRBB5NFDE=;
	b=GQpcxTfRm0dGNudCbr3erAHHa13mTzJ56TuKws4O6c2suS6Nqoks7IqKTpV3pCE0qUf9
	 6AJD1YtF4nVMN3Donu0WcjYGPtePPDiAXezMDI3dUcGZJ58nbpL7jri5u6i02K9alm44W
	 NM2znkrrQJNTprUx8E4eSZOoCwMrOenFNtmFoeBVS6k6G3cX3N6kiTSQBqzM6B/AnlSCe
	 POV4Ae8VAKhSFuVk2JRhpONYKGgW9ujZDMXBNieNriiFt798ApdnVaWy4W3/rtD7gNn0y
	 liVy1xrhXBriGP3o7RidAn18c05uz40XXg3c1p9e23Y+7gdPUnyJjZtMTuF3OzmzAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lScNSHd2;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97650606A321
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 21:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97650606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lScNSHd2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796592523; x=1796851723;
	bh=ixQ6QxbZJY7TTXpdwqeh5x8Hc0aaxK5p9JfRBB5NFDE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lScNSHd2aAsFVgzVdgdynXaM+VOcTukknqTc5aAnnvCJESbga0AC665or2CvUmR/v
	 JqFiv7JSeatRVD5babHfeo7PfK7VighifjG5YXW+3Y3S4Uq3JDEEzSLCEYh2hRhOxp
	 5E/QWEVnY45FhJWUK6cUBTtqB6kT1ta0LiO/0dew4IjRPM7FlCH7FBa+lkz6AGzpUb
	 qlo1sEGHNiSh+wQxxKvwrh1sM0mGhRKMQ43Bv1nhgDKanxU/ykVNOPKCSeJO/aCxoU
	 gXjcQ+ofYTgub6xTj3Tf5QkW92wBVnE5o0PcNGV5B63yf8AhpNeJMJD4ds+5+Ft20Y
	 muVXxtIKywVRw==
Date: Sun, 06 Dec 2026 21:28:36 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v5 13/13] ntfs: allocate delalloc clusters at writeback only for dirty folios
Message-ID: <179659250917.314560.10343915917186372645.b4-reply@b4>
In-Reply-To: <ff489dfe-9fae-4b52-aa8f-646ab5c27698@163.com>
References: <20261204-b4-ntfs-delalloc-fixes-v5-0-1cd0267df2cd@proton.me> <20261204-b4-ntfs-delalloc-fixes-v5-13-1cd0267df2cd@proton.me> <ff489dfe-9fae-4b52-aa8f-646ab5c27698@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: f8daaa59d24faaeb1331397b20f542a33c9d7d0a
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

On Sat, Dec 05, 2026 at 09:42:06PM +0800, liubaolin wrote:
> Could you help check whether this can actually happen?

Yes, it can, at every cluster size larger than the block size, which is
the sector size.  For clusters up to a page, ntfs_writeback_cluster_end()
does not zero at all.  For larger clusters it checks the dirty tags of
whole folios, so a folio with one dirty block counts as dirty.  With
clusters smaller than a folio, ntfs_writeback_run_end() stops the
mapping at the dirty blocks, but ntfs_attr_map_cluster() still allocates
the whole cluster.

I tested it with a debug patch that pauses ->iomap_end() after a short
copy, while another process runs sync_file_range() and fadvise(DONTNEED)
on the range.  The copy stops 512 bytes into the last page of the first
cluster, or 512 bytes into the cluster with 2 KiB clusters.  On v5, once
the write returns, fsync and drop_caches show the rest of that cluster
with its old contents: 1536 bytes at 2 KiB clusters, 3584 bytes at 4, 16
and 64 KiB.  512-byte clusters pass.

There is a second window.  iomap marks a folio dirty before
->put_folio() moves uncopied_start past the copied bytes.  If writeback
of the previous folio runs in between, it sees this folio dirty and maps
its cluster too.  When the copy into this folio is short, that cluster
is not zeroed.  The debug patch also pauses ->put_folio() to hit this.
The test is in [1] and the debug patch in [2].

> If it can, maybe the zeroing could be decided for clusters up to a
> page as well, from the dirty blocks of the cluster instead of whole
> folios.
> The zeroing you added to ntfs_attr_map_cluster() in patch 12 seems
> like a good place for that.

Agreed on the zeroing in ntfs_attr_map_cluster().  I would decide it from
the uncopied range that patch 13 already records, though.  iomap does not
show a filesystem the dirty blocks of other folios, and the range also
closes the second window.  ->put_folio() already moves uncopied_start
past the copied bytes, and ->iomap_end() clears the range only after
patch 10's zeroing.  ntfs_writeback_run_end() would check the range at
every cluster size, not only below the folio size:

- a mapping that starts before the cluster holding uncopied_start stops
  at that cluster;
- if uncopied_start is inside that cluster, past its start, a mapping
  that starts in that cluster covers only that cluster.  It sets
  NTFS_IOMAP_FLAGS_ZERO_NEW when the cluster is larger than a block and
  starts below initialized_size.

Without the first rule, the second window still fails at 4 KiB clusters.

After a copy of whole folios, uncopied_start is on a folio boundary.  So
with clusters up to a page, writeback zeroes a cluster only while the
copy is inside it.  That happens after a short copy, or before the first
copy of a write that starts inside a cluster.  With the change, the test
passes at all five cluster sizes in both windows.  I'll fold it into
patch 13 for v6.

Thanks for finding this.

Ernest

[1] https://github.com/xerrni/linux-ntfs/blob/master/tests/short_copy_wb_dr=
op.c
[2] https://github.com/xerrni/linux-ntfs/blob/master/patches/debug-short-co=
py-delay.diff

