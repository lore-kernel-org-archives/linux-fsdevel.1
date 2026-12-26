Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307502;
	b=1i6EzhoB32UXh561jkmA3mIWIODuUReE8PLZ/1KcRzESjq1t2eWraG0HmolxSPzNkYuL
	 F6zFlg5/1teX8oPRkblfnGbTD5cBMt21/j7WfbkvgRUZb047lbRzvuoNEgr7k0emREdxk
	 iryx55K0HH2iAxRvs21ihQP6hwDYXw20P7VK64gchalyFbTUjVEGkAIY3o1hCAC0fuKT4
	 LjT3g1AmunD3Vsx1KPW6nI3FFt5Cv5u2lUcVRcyVzv12QmA6XR3XyouRbFuXLWIJdaQtC
	 pakPL+t3+q1z6nMfPx/l38yYJeIpVFA7D+OWYKUMmkswctbRGgHuuvkcWv3AEo6kHFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
	b=B53FR0XJpCkI6cV0OEYLS75Z6FjrBogL4mMeQng6dZANHIIeMB5Gb2h65OkQyc1c1dC5
	 EyURJexxA9XwYJvQoG0WnPVpNMwX9bslYlRF1mS1KeroVqQ1MMDrl/qS3135YtZ9arsY0
	 BQ0+RIGYMPe/k7MccSXo8q3nEQyWVp59pL6xO1l4B6HiEChWTB+7IltmwZs/Ws6Z7TISD
	 DHGfPBOzTAJnLiQ19Lg+bLQfo6voW9uVBUnUrl8CEK21YDKAs37fL5rIjZhUsBbmxP5jM
	 DdOqVIBLjhFu1X2i4ANr6jIwD5yn9iW8GzjQ56suBvBgHgI8UEoGDVwy61iCSvs0c1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XUT1Jgq1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55A1606A329
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 17:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XUT1Jgq1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so34277685e9.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 09:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798307500; x=1798912300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=XUT1Jgq1osv1RJpGDNHdLxQmLem4cZ5xmc9+cNPbzO33u0LIWgvQVRf9YurpUiq1kt
         PpaQMmo3t+m/FE8Cd/3V2NnO+LaDnCK3gaRPSOy2lFPLt8qaOjZQVdlAGu9403ByVVfy
         JycqOst1DohBhZI0phplHboOB6drif7ipyDu9SsSqrMybidVCQGvYcupudYoywcqGsmH
         +AWgKf7mNYsQk2K+1KiZLuoQZJzhBVsb+y6o0YFPpGt1L2Q/sKHTC8WDM4s6hTYHH3Kg
         5sNzpqb70OtTsh8voEcqmyREc/l1fT3nRdLpyuGq7vCQs2CYIE5TtAQvej95+RBDuh33
         4mwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307500; x=1798912300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=agh/bYfiWlTWGAdzbV9a8c4TOexkE2PORiE9N6p81FDeMyR1fvCRoit8ZtBMu5zHAg
         Hrc51LJYhBBuInoHx6J99JskeLqWTXQxF/RygC6cpjd2j9JTrSyB5TF1kLgbLT2Gji7H
         zt8z+/WaBtQpWENO/IKFg4+axdy/Bhzms3J8x3MP7qU+PVuZw3SihZy7HK6mDPAi2qAV
         34W+27gPa+EAz2YtTvWJXLp0DwwptUWKNbvD5Rb2v6k0nO6aEVdndimfScwRu93lYlj8
         g2m49aNASvAi9BLQGX0Kvi0OwQ9mv8o4XIQ8GHWQGxS3evyYZlZvWqTn9DuQmOTEq6tp
         A89g==
X-Forwarded-Encrypted: i=1; AL+hErEutcYSEllSezCbe4K6F/f9hLiOi523oK16/XA3gjbBlxN4G9CrGekaohSSGMCtFKZj7KMPZowFBd26KifR@vger.kernel.org
X-Gm-Message-State: AB4q+uEyB92vn75ssRL8wrD6uUjui1XtVhdCCRAACeiKEFzqoO0c227o
	fvUN51xRDjfmK5CeEQUSKVX9Yd9eGrGqHKKwy6HXFnXCO0IBv1OffwP2id6GOvSQxC0=
X-Gm-Gg: AZFdTZd5OmBP/bZGTc4XPrSdMlgKVbBioVwK855+agPahh2FxpuSuBf3H+rQDE068+/
	JfVKrgMwTTmOfvUCvCx5bTM0WOBYP8H//wK7KVbEMVcZAgB3328VaZUbpQqGq0BOQi8JNtXFxSg
	ffU1/VXu7PeMxZx7TcBlXvPTVhkzF28d6XwizF10VG0UhjG5yj4rmJcU/Ev9QpgGqY6ZPIVSP1m
	CLlJrwzY/M6doKttUMOKL+URK8rKy1p3ww1JLx6xxtpZKZk4d2PEcF4diWMW/ddKhwG+BiYZWhR
	UyhMMPT12gXXqgXdgbkiLV99yXaYOkxQmDyzPGxAd/40pBgPfgM+r4tlRd/d/hrWN7TzLXWZtVy
	DACoqC6fyU95bE79SrZkdoJIXBwcBu2D4J5kO6epcZWDa86CXoA9p0hf5ppwg8GpcbKKuRGAh/T
	DftAFi+8tFy91E6PI7WD1i14uHXwyGFIXI8h+n2wMoSMA+64WIBkSc4tXvEJTqVO2ctH+lNpBj1
	hEJe+i3LtKMXnDEgiH4emGzI5KO+ca3oHjAq5OfQBjUiSYR+8Jg//+sRy+fXFlRlezv4yMmGsnl
	XrAghjMGZPMbh/AGCr0NwH8mqLcVGIBlQ4BpDnMqx2KFsflz5tVq4ZbYBVWOGCQP9A+LuIvgwif
	FmNHwRHWH3eN+aWCw1URSKCjd4F1Lqk3UdcFrebLfTR/5
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr261598665e9.6.1798307500141;
        Sat, 26 Dec 2026 09:51:40 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm735602805e9.8.2026.12.26.09.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:51:39 -0800 (PST)
Date: Sat, 26 Dec 2026 18:51:37 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
Subject: Re: [RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <ay_-qR3vwI8JQih3@grappa.linbit>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

This is one answer to all the Sashiko reviews of this series, because
many points come up for more than one patch.

I will fix the points below with v2, but I will wait some more days
before I post it, to see if there is additional feedback on v1.
Comments on the interface are the most useful now.

Will fix in v2
==============

block:
- Add an end argument to ->seek_hole_data() and bdev_seek_hole_data(),
  so that a query on a partition or on a dm segment stops there.
- Fail the lseek() if the writeback before the query failed.
- Handle a partition that extends past the end of a disk that shrank.
- Use the device size, not MAX_LFS_FILESIZE, as limit for the position.

dm:
- Return -EAGAIN while the device is suspended. This also covers the
  table swap, and the dm-thin origin_size before preresume.
- dm btree: release the spine before the leaf walk, and stop at "end".
- dm-thin: use a smaller window under the root lock, and ask the origin
  only about unmapped ranges.

loop:
- Read lo_offset after the Lo_bound check and the barrier, and guard
  against the overflow.
- Handle -ESPIPE as "no hole support".
- Report the block with a partial last sector as data.
- Patch 9: do not depend on a stale cached i_size.

null_blk:
- Report the whole logical block as data if one of its sectors is bad.
- Take the lock in the error path of null_init(). This is older than
  this series, but simple, so I will add it as a separate patch.

What I do not plan to change
============================

- -EOPNOTSUPP instead of -EINVAL if the driver has no support:
  This is intentional, so that userspace can tell "not supported" from
  an invalid whence. QEMU handles every error except ENXIO as "no
  information, assume data".
  File focused tools usually do not copy the content of block devices.
  GNU cp tries SEEK_DATA only on regular files, so would need to change
  before it even sees this errno.
  The users I have in mind are qemu-img, block level backup tools, and
  in-kernel users.  If you know a program that breaks, please tell me.
  
  If you feel that this is non-negitiable, sure, we drop EOPNOTSUPP.

- dm-linear on a device without hole support should be -EOPNOTSUPP:
  "All data" is a correct answer, and a table can mix targets with and
  without support. I will mention it in the commit message.

- Look at the page cache instead of writing it back:
  mapping_seek_hole_data() reports every cached uptodate block as data,
  also clean zeroes that were only read. A device that was read once
  would lose its holes. The page cache would also have to be checked
  before the driver is asked, or a writeback in between leads to a wrong
  hole. The cost of the writeback is real, but I prefer the simple and
  correct version first.

- dm-zero reports a hole while the page cache still has written data:
  The target drops all writes. These bytes are not stored anywhere, and
  are gone when the page cache is dropped.

- Second open of the backing file in loop (leases, fanotify, cost):
  llseek() on the user's file would move its f_pos, which userspace can
  see. The race on the f_pos of the second file is harmless, nothing
  uses that position.

- No limit for the recursion through stacked devices:
  ->report_zones() recurses in the same way: dm-linear calls
  blkdev_report_zones() for its lower device, without a depth check.
  If that does not need a limit, ->seek_hole_data() does not need one
  either. One level needs about 185 bytes of stack for dm-linear, and
  about 235 for loop (x86_64 without KASAN, calculated from the output
  of -fstack-usage), so real stacks fit easily.
  Only a cycle of dm tables recurses without end. Building one needs
  CAP_SYS_ADMIN, and I can not stop root from sabotaging themselves. 

  If you want a limit anyway, it could look like below.
  The counter is in task_struct, because loop recurses through vfs_llseek(), 
  which cannot pass a depth. It could be generalized to be a recursion
  limit through stacked block devices for other call (report_zones).
  I don't like it.

    --- a/include/linux/sched.h
    +++ b/include/linux/sched.h
    @@ struct task_struct {
     	unsigned			in_nf_duplicate:1;
    +#ifdef CONFIG_BLOCK
    +	/* Nested calls of bdev_seek_hole_data() */
    +	unsigned			bdev_seek_depth:5;
    +#endif
    --- a/block/bdev.c
    +++ b/block/bdev.c
    @@ loff_t bdev_seek_hole_data(...)
    +	if (current->bdev_seek_depth >= 16)
    +		return -ELOOP;
    +	current->bdev_seek_depth++;
     	ret = disk->fops->seek_hole_data(disk, start + pos, start + limit,
     					 whence);
    +	current->bdev_seek_depth--;

- Recursion in find_next_absent_single() on corrupted metadata:
  dm_btree_lookup_next() recurses in the same way. If this needs a
  limit, it should be a separate change for both.

- dm-thin reads past the end of the external origin when the pool is
  read-only or out of space:
  Such a read goes to the origin, while a pool in write mode returns
  zeroes. That difference exists without this series, and I think it
  should be fixed there, not in SEEK_HOLE.

Thanks,

    Lars
