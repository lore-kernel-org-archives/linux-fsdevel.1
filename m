Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275258;
	b=fJD4LQL8TUMrOuEmewpTIypm4zaTAqAke9dYrPP1ORi0DLGk9ESlYpeAkiRY5yrmJQCj
	 7bbaHDFFYOzKzS9sQ7hJO/hjk7PZuNF2eWk0EoJXkC8EJ/SXV2b3NMjNhLSgre5SIFNnF
	 NeyjqY0GcjjdtnVPaxB2NDEDX87JJ/c6fy+VhjL4HT+EBmXi8pOUk9BVDpzIQ5lKlm0q3
	 qUkqlXIMZUiJLAuC930xawj5r+49/zZ+3W2sW6ui6Jt5UDWqN3o+a5PIHRiIq4kAICwDP
	 rWAeqmhbaa1iwYzPVHq88fVK9y282RpNzaPcZ1R76POFIoqOHlVbLZX5uxwr74ZYMTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275258;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=qGKKcciaJUWf4X1WIYvptSnxnigkvq8XQO+vf2WT+JBtDht420OQHlnKFj9YpKUlPc83
	 l61vdKcRsqdYB0ze55v73m0eq5CvIlVqhyexDnlr6LEUCVXLVWMZ7PIUrmppsHNnmZax3
	 r9sxD3eAgCh/E2zM3Z3IAKIhLQP2qvTSlospp1j4C1w8DGfrc0edIX00/GbZQNpNJ2qxx
	 labCjwKKdTyyfHzc1cgY2a5KSwoUG/mAV8yQ5o1zMl9n/U4LX3kZTRzapnF4QxX5nUphN
	 xuxSjDDylzF6Iyv0WU5HMmD5RoQeMWoViOJtHTJtDpEP+tNg9P9LHycCJS3JesqUoSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R8pKYfjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA37606A324
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA37606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R8pKYfjJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=RTeLVNJ8a4woN4kIpKh7BrkAz85j18r5t86hO8Y/Dd/Pfq4iCWoWDCbEBW2Wd1EELpP1BX
	V+/196GAROdX2M1tG/JWbA69Nq89wQTzWqUgXXRWGt9TqDRzrcXQgTBV61YXiKHmdFTM07
	dRixed4nSLP3hEVKQ/jtUFqTU3qSWD8=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-186-KDPM3u6cO_m-MRate9xOag-1; Mon, 14 Dec 2026 19:07:34 +0000
X-MC-Unique: KDPM3u6cO_m-MRate9xOag-1
X-Mimecast-MFC-AGG-ID: KDPM3u6cO_m-MRate9xOag_1797275254
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6803d3bdd31so36955d50.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275254; cv=none;
        d=google.com; s=arc-20260327;
        b=Fk8bzzyrsrlV9FEoQ2Sp8lyOo6Kc3EVbvvMW1j4RPT1pxXN/kTDrrjMUSOiKQrXhyU
         m1moRAi+6L6i2N4an0H5BrwgBcthaTvYVnThvVNQeVPAS+cTdk+Iiavg8+tfgrVV/oh6
         dK8bRifi5ANmwv1rJs5eBWhTYihltDdRc4MRkrogL3Q3oQt68qpB2VTkE1mxArFsg6rE
         WvhMy0a91teYgz1v/CdR8wU8XcZZtYKyWhC7rwifcgROY6T2mueVythshP17YeQR6cyj
         Vmj6gG/Ol6/H3s2mjE9XEeJIZKZPYK2oRnFRlwZL6egiuu9lgxyfowRYDwqPHC7OACz8
         9gbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        fh=YD4ukjLFYb95lcMVX8F04Uk/EWCi0VG2PKBR3W4EVTU=;
        b=YMe8sf+ZGw4Drp9z1Hl/whuBRHtT1t2xgz4UH7Xsn1I3tQGHdzTerViILhprCKenyF
         2h3TMbln+gkvgs8OVoo1Bt9KYgfkfsQs4/ZBK5Y3hyGLtzWeTWC1lwSW6fR5LeqI/eJs
         7O2bx1vF7kxK6UioipNFwuruUi9tYorjYyNS7lBZorCSJroh5BBevwgaYAUp6G+CKZl0
         i5tUtmK+IoVwXnWJ/G5+F7fCHyvsOH1rTqY9thBiEwU+s1jFVDvi9fVaD4VrPT/pNjOt
         7dHczdObhMlrml7wGHe7EHILQ0dzGpyEzpEZwcASmc4wLhvj8JZnkShozmDwmZtg8BEO
         w5sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275254; x=1797880054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        b=R8pKYfjJDiwP1m5s4yYIH/21Yqow3ZHkJ0Ku7jffj0T87d+8AU0igum3LMdYT9qKw7
         uiVOQD2WgFECS7o/ucKilYZdv3sfGu9ZXxqpbTLQUsThQ0KAgI8eihXxuiTy7YFXZi/l
         EY2tcOkjzX3t/QrbnqFIudSD5NgF+QXAzN0WG6b3fP3ql6Fxsanb/bJir50YSiGh3/mS
         W8yBli8MHd6H1XWD4QlP31lIcPabX1h6+jjVW/cV06UmPPvY3hUtbymcdHLzaeLfMccT
         E2laPcuR6TT2WihDM8jD8VfFuDkt2vIaiL4vP8VESukspiZWUPSy3bpVBlWF60D03b5f
         RYMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275254; x=1797880054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        b=nncMs2aKbKT4NkoKi2HmAD+xB/jP7vr0+a397Pl6C+O+lJZvPZHHEgNLNPKGmL38Vz
         uM9Jmw1+mJ0CA1EoGWAby5Iu8sJon6oiX1hSf5dTZCrdXjMZW9UusXonf6O2WeasZpUE
         0mGCNkUVfGKwjEeJcdeME2BzlGciA+rGsWo6oViyguYCKvcMncHIfjpeC4kk4E0Atf1r
         kA204tQFvre0zzuw6GDTszud1c3qRSj37zOjjfahHQckBLYC5MPN+KfCG1vsCerxZeCe
         kG+2ndYPTRW/ymGaS+UwsSzjVXXu25QHSg10EFTr11D1i9g6uIX+16BTWaaQcEipXCeI
         Tm5w==
X-Forwarded-Encrypted: i=1; AL+hErFkyZJdru0nUfDsBU+bfjkr0wcHnhgxb0BL01OqghYkZ1ejAS0riX60b6DhAk0b+jwakMDUYGfYthUfB2h5@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZzfUe7+f/jCKmcJj5SNfkEIF80dKH/h1mwGX7S60/JL5TulD
	aMOhInAOQ9ln5xXEb4yaZZrtWY8U9v2cqRqf/PB8LT9/FKeDvZHsBsgCrGHFVtLroEM1xnspKuD
	Jl3Iqn3pMakVpRaPfX57TX7psBcc/5+bHc7F7oHLveRO5BITk7I9Ww4WXXjUYNqAflfjz/Xacg0
	QwshFHsNs1MMRbnfOc4DO7t84h47julanM/2wOowj9wg==
X-Gm-Gg: AZFdTZfG4+OV2HWiFih+fb4hWwddc/LZs4vuC2yWAmzBN99m5wyB9QOj2q//9B4HGjc
	NHJfsMByUy+KCWOS7mJFTkVeaZPhbiQspA3tyDQKInB478Vas0IuVpSMJQg0BwUtBLogu+WnUzI
	9aTomrwCmbcdMdZApJ9lCEBHbTHzyLfIpIAZ2GlbBLf/RtKc0YDeIwAuL9e+/vDkEo9Ehdwjt86
	ZJOEl7hBtVTh4CkIgsRSaEd9FlqeN5xnimipz9dYO0b/A==
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id 956f58d0204a3-68067dc8439mr3393926d50.22.1797275253785;
        Mon, 14 Dec 2026 11:07:33 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-68067dc8439mr3393910d50.22.1797275253066; Mon, 14 Dec 2026
 11:07:33 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:07:21 +0100
X-Gm-Features: Aa3M54q5pm0-xqBWdvQTfNuQvtbcEH2PmDlPArE2c80WlRFrgq6p8sbD-1Yzu3g
Message-ID: <CAHc6FU75hJ6UpOO5KUmLJpXsNSwiVug5=o9iChpxSsbH=W+6ew@mail.gmail.com>
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:44, Christian Brauner <brauner@kernel.org> wrote:
> FS_IOC_FIEMAP copies every extent to userspace from inside ->fiemap().
> So the copy and with it any page fault on the caller's extent array
> happens under whatever the filesystem holds at that point. For ext4
> that's inode_lock_shared(), for xfs it's the iolock, nilfs2 even holds
> inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> directories so there it's the i_rwsem of the directory.
>
> We should avoid taking page faults under filesystem locks. A page fault
> can take a very long time. It can wait for reclaim, for a memcg that's
> at its limit, for a FUSE server or for userfaultfd. And everyone who
> needs the lock waits.
>
> And the page fault can end up in the same filesystem again. The extent
> array can be a mapping of the file that is being mapped. We've been
> fixing bugs caused by this in individual filesystems for a while now:
>
> * commit b0ad381fa769 ("btrfs: fix deadlock with fiemap and extent locking")
> * commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap call")
> * commit e411d74cc5ba ("gfs2: fiemap page fault fix")
>
> That's three different workarounds for the same bug in three
> filesystems and none of them helps anyone else. The gfs2 one doesn't
> even help gfs2 with the directory case because it faults the array in
> with i_rwsem held. Everyone else is still exposed and the next
> filesystem that takes a new lock in ->fiemap() will run into the same
> problem.
>
> So let's fix this in the VFS for all filesystems.

Thanks, this is a much appreciated improvement.


> fiemap_fill_next_extent() stores the extents in a kernel buffer and we
> copy them to userspace after ->fiemap() returned when the filesystem
> doesn't hold any locks anymore. The buffer is a single page, same as the
> buffer btrfs uses. I'm not allocating anything based on fm_extent_count.
> Userspace can ask for 76 million extents.
>
> If the caller's array has room for more extents than fit into the page
> and the filesystem stopped because the page was full we call ->fiemap()
> again for the range behind the last extent. That is what userspace has
> to do anyway when its array is too small. filefrag, xfs_io and e4defrag
> all do it and btrfs and cifs already do it internally. A request that
> only counts extents doesn't need a buffer and nothing changes for it.
>
> Unfortunately two filesystems get continuing behind the last extent
> wrong today:
>
> * btrfs reports the same extents again if the range starts in the
>   middle of a prealloc extent or a hole that has delalloc ranges in it.
>   That's already a bug without this series. filefrag gets duplicates
>   and never gets past that extent. And btrfs does the same to itself
>   when it restarts after it flushed its own buffer. With 100 delalloc
>   ranges in a prealloc extent a single fiemap call returns 100000
>   extents of which 99872 are duplicates and a request that only counts
>   extents spins in the kernel until writeback got rid of the delalloc
>   ranges.
>
> * EXT4_IOC_GET_ES_CACHE reports nothing if it starts in a gap of the
>   extent status cache.
>
> What changes for userspace:
>
> * A caller with a large array could rely on most filesystems mapping
>   all extents without dropping i_rwsem. Now it's dropped after each
>   page of extents, i.e., after 73 extents with 4k pages. So the file can
>   change in between just like it can between two calls. I don't think
>   that's a problem. It was never a snapshot as neither writeback nor
>   mmap writes care about i_rwsem and all the tools I looked at have to
>   continue across calls anyway.
>
> * If the extent array is bad we only notice after a page of extents has
>   been mapped. It's still -EFAULT.
>
> * btrfs reports a prealloc extent from the start of the range if the
>   range starts in the middle of it. That's what ext4 and xfs do for all
>   extents.
>
> I've compared the fiemap output of v7.4-rc1 and this series for files
> and directories on ext4, ext2, xfs, btrfs, f2fs, nilfs2, gfs2, ocfs2,
> ntfs3 and overlayfs from the same images. It's identical apart from the
> things above. The fstests fiemap group gives the same results on ext4,
> xfs, btrfs and f2fs. And there's a selftest.
>
> Mapping a file with 100000 extents is about 6% faster on ext4 and about
> 12% faster on xfs because we do one copy_to_user() per page of extents
> instead of one per extent. btrfs is unchanged.
>
> The workarounds in btrfs, ocfs2 and gfs2 are removed in this series.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (9):
>       btrfs: don't report ranges in front of the fiemap range
>       ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in the cache
>       fs: add vfs_fiemap()
>       ext4: use vfs_fiemap() for EXT4_IOC_GET_ES_CACHE
>       fs: copy fiemap extents to userspace after ->fiemap() returned
>       gfs2: don't handle page faults in gfs2_fiemap()
>       ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
>       btrfs: remove the fiemap extent buffer
>       selftests/filesystems: add fiemap tests
>
>  Documentation/filesystems/fiemap.rst              |  17 +-
>  fs/btrfs/fiemap.c                                 | 165 ++----------
>  fs/ext4/extents.c                                 |  16 +-
>  fs/ext4/ioctl.c                                   |  29 +--
>  fs/gfs2/inode.c                                   |  16 --
>  fs/ioctl.c                                        | 163 +++++++++---
>  fs/ocfs2/extent_map.c                             |   6 -
>  include/linux/fiemap.h                            |   8 +-
>  tools/testing/selftests/filesystems/.gitignore    |   1 +
>  tools/testing/selftests/filesystems/Makefile      |   2 +-
>  tools/testing/selftests/filesystems/fiemap_test.c | 297 ++++++++++++++++++++++
>  11 files changed, 489 insertions(+), 231 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261214-work-fiemap-kbuf-9bc1be299b5f

Andreas
