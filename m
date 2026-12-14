Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231399;
	b=3pIcQWAjm5W7qi3H/9H6rk+shiEOpTb112GYKZDRyh5HTmu+IhThR6/1LdWu4+qUVXnl
	 J0TQ7TYnnqCdQw/DQg/Myf6+BgSyPvew9G/kBRc+ReTHB4BwjbgWtLjw25186+xtyeUXH
	 aMGcSh8GY8Q/glUVjl5/TTJ9i/pv6ehAZrQWhyMHOnxyYLhJM0thIGylFUxENDn68hNdD
	 ij9Sz8q2cwRfrBPVhUOYqdWebBZODbkbptTPKgQyj+SHJyFpE+LJaSBwDSF77Qq6pvkuS
	 cTiV9mE55mySKsbZph8OTEZ4qOxvodwp7qX+a2EU+C29K+LQQKflO1cjxBpLOf2tvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231399;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vjbZuKPKsyo7zkImrEFfz6oR9zkT4+wZIZd3GDPF/YY=;
	b=II+9a8XKiRV/mTjN/148xK1xmNxeVLDHhl9KGdQp3Da0dxIZVXxHdlAVUlCnfz9emmAD
	 Y5qAfI/Yq/2G5gASvOBAHlfUpdD9epPrjri2cIJ0NG82aulgB2Il+xyefEuwl2CYfZ0Wm
	 3QHCxXiHuP+fBa4exTLdVhKTotN9MpM3US7djgMDZr/Ujt0nmblgbc15rlQmrIMb8dRRR
	 I5VcNea3s2OnGYvtjybGTMyjESQMzTxWiDMTyBfEd6apmOCg6lig1lGRLYHsLYh0OPvWP
	 JDBa5+UxCiXx011RzYwitAC/I7pXWRXByBdeYxBSRqxvUxCt/x0feVCCXC53bFaK7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnYZLnZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714A3606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnYZLnZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495BF1F0156F
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231399;
	bh=vjbZuKPKsyo7zkImrEFfz6oR9zkT4+wZIZd3GDPF/YY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mnYZLnZzEqlsCmI88P6TSAylYHji9tkyW5tl+1o7KLrVpH2LT5u/kA7+x3QEdWY+z
	 VfF99tsL7LHK79cW7j1+2uuShHt8MfBL5eO2gEXmYoP0XRwyk+7PigEKe+dI9p5Evu
	 97pVBk3LrGCGcThzkwNZTXrsb3pjRcgxT+nh2ymYLiinfhfpyJT7JeVPZTjrcgGe18
	 6IHCt04r5vEIDE7b1z2dfzCx96wIoKHhXyGnl8c82DZgq8ZiyA3g4MQjuYcU3bowJp
	 Qe2SQIer78zeljvxVq7sk5b0PLKKFLj70ks3BtEj8mP3pGq86ibf3qeBtQ3POCCxBD
	 QrQeNNPLYWloA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso22776511fa.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:56:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGd63EjNS/jCzhnhUFUT1LQ5EmZPGByBlLM9tzFSAoZ09zbpMfLecC6O6OXt6NgXo/EgQIPhhQIw6onpI3a@vger.kernel.org
X-Gm-Message-State: AB4q+uEEAfer2MJpVzWrH0M4RUVw6hmfQpvtbq/h3GB7Kmz/VgmPOfl7
	4NRvJDQd0FKRS5/fUSPa6QCv0XCRRW7FwqK7GfEdT92aTd4zyjy8WJv9O/e6AkKE0vOegWde2zV
	/mFgHsoy2cUgOTsStVPArbKbyZSvqRwE=
X-Received: by 2002:a05:6512:1049:b0:5c0:bcb:bcf9 with SMTP id
 2adb3069b0e04-5c51897d1a5mr1327073e87.50.1797231398067; Sun, 13 Dec 2026
 22:56:38 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117171958.2982801-1-dhowells@redhat.com> <20261117171958.2982801-15-dhowells@redhat.com>
In-Reply-To: <20261117171958.2982801-15-dhowells@redhat.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 07:56:25 +0100
X-Gmail-Original-Message-ID: <CAOuZWzwcs7=uDd2hMK_Pipp=oH1EKE1yyghjGn7b7pmiFN7Hgw@mail.gmail.com>
X-Gm-Features: Aa3M54pZbs1mrEql0wjK7g-6O_ks3XmvCCnSBeS5VnzVK2bAE3tOEq-L5kJ32uo
Message-ID: <CAOuZWzwcs7=uDd2hMK_Pipp=oH1EKE1yyghjGn7b7pmiFN7Hgw@mail.gmail.com>
Subject: Re: [PATCH v18 14/17] netfs: Switch folioq to bvecq
To: David Howells <dhowells@redhat.com>
Cc: Christian Brauner <christian@brauner.io>, Paulo Alcantara <pc@manguebit.org>, 
	Matthew Wilcox <willy@infradead.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Marc Dionne <marc.dionne@auristor.com>, Stefan Metzmacher <metze@samba.org>, 
	Eric Van Hensbergen <ericvh@kernel.org>, Dominique Martinet <asmadeus@codewreck.org>, 
	Ilya Dryomov <idryomov@gmail.com>, netfs@lists.linux.dev, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-nfs@vger.kernel.org, 
	ceph-devel@vger.kernel.org, v9fs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Christoph Hellwig <hch@infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi David,

I ran the series (vfs-7.5.netfs, with both of Christian's folded
fixups) on top of the ceph-client testing branch, in a KASAN + lockdep
kernel against a vstart cluster.  14/17 needed a trivial context fixup
in read_retry.c there, as testing doesn't have Paulo's read_retry
fixes yet.  What I covered on CephFS:

 - kunit: bvecq 42/42, iov_iter 17/17.
 - Buffered reads and writes on 10 file sizes from 1 byte to 64 MiB +
   4097 (page and bvecq-node boundaries included): sequential read,
   random pread with FADV_RANDOM, random mmap reads (read_folio) and
   partial writes into uncached files (write_begin).  Mounted with
   default options, rsize=65536,rasize=8388608,
   rsize=16384,rasize=1048576 and sparseread.  All data matched.
 - fsx without mmap (20000 ops), fsx with mmap (~29000 ops; stopped by
   my timeout, as the OSDs in the VM are slow) and fsstress: no
   miscompare.
 - netfs read retry: ceph never asks for one by itself, so I made it
   return short reads for readahead in a test-only build and fed the
   retries through.  That exercised netfs_reset_iter() and
   subreq->bvecq_pin across bvecq nodes: 3888 retries without fscache
   and 1408 with it, with all data correct.
 - fscache (PG_private_2 copy-to-cache, then reads from the cache): no
   difference from the same tree without the series.
 - fscrypt (iov_iter_get_pages_alloc2() on ITER_BVECQ), with and
   without sparseread: all data correct.
 - failslab on kmalloc-512..4k in the reader: 10 bvecq_alloc_one()
   failures in rolling_buffer_bulk_load_from_ra(), no hung reads, no
   locked folios left behind, and the re-reads were correct.
 - The bq count in /proc/fs/netfs/stats was 0 after every umount, and
   there were no KASAN or WARN reports.  Lockdep switched itself off
   partway through (MAX_LOCKDEP_CHAIN_HLOCKS, hit from btrfs on the VM),
   so it didn't cover all of it.

Tested-by: Xiubo Li <xiubo.li@clyso.com> # CephFS

Thanks,
Xiubo
