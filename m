Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874561;
	b=GezsLB+HXGRfPXs+p3yEZvRczgo1QHuJScgYWDwd1/8cAt9QyM3JA89lUZ7QdtX4R/a6
	 8OmYHizUoWISLxu6j/hp/AmJG1ZPM2Ef09eJBLbIWJ+9Lh2v+WhVjw/XGI3m7mdZV9OhU
	 Xycrlf1cAR3+FRvmvx0Q6bQjyNzfGNCtTput7areGrqPj35j/qwDnxDXoiLAtrg9VWlhe
	 XNkeMtM0dhCpflvmklM8UVastgp1eujQGjVBkXSPjD0LV+BBjT851bqvilaZNt7LttXIN
	 9kyiTZAzLdA1GRrQbqCVpeu3CkwoqTVIJKoE5621nDinmff0Z3A+ss0SvgO2wBLBaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
	b=jz8jq+L5WGy6KgmhJ9FtUOgA1RQ76ioK/rtGCBflqqOd2VbqVpO6A5zApfC+orx1PnnE
	 DV56v39NYmVxL2mKWr306OF3hehhKXcd5NvXovX33A6LYyEFxsFzEpQnvmvaY3UH0abHC
	 rVgOfr/q+QXNvGFjPO1XcD5TJR+UdlAQa5yZKEhIK0Rgus9T8uCqRKVFEXYog3yQDCXso
	 uM9QxfNBmzitrQicadIm/GlyQch7Gui6MgbvQlmmxWxE5o+q9Pu/gC5ypbPO+dIx0Zgwh
	 gVNhCbfZbhe4oY04ypsAHD7kwDtSf3HrA/Sf34Yg9gr7CVx42CTTtnsPd5Pq+GEgJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xgnMpnfc;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CDF606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xgnMpnfc
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1716548d50.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 19:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874560; x=1797479360; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=xgnMpnfcHNWClRXVuZ4WftdwkzwIb4Mw0Mb+nwoJAmCuxF6peWgrm6s9QWmiV3iZ77
         NOENkBsZQjM96kPqgUwYLG3F+3h56nlYmHzkt+Sr+PQ1ytBuV0pgWhW51xIgjNJ9M2P7
         VYBeDLgl8XF4i7DegvqkzYu7vrfWI/zr5Q8ZI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874560; x=1797479360;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=hwQxzNmhz1XNs9OLNR/Nrn3Mygsy4v/lbTss9vKLlcnImwLyE8GH2YmvKLcwCRnjI7
         5ITTkyCmMrQsMsedLfTgxh9wdkFMxxX+EUA+idtzid1EgnIKoUIUNvAGIx+eM3SX+YK+
         ViCglcza2s0Urq2s6uTOj13ByGEaBDII8Ot7Apu0LR6i2Q6yEogTsbcctW6AMPs7b+kn
         quqp9efFW6kdBGx+5PPVinhX0nZAPY68TPItN267959skEaahc5L3R6NfIm2VbmvEVul
         oaRlEJ94Pncvswj1MSdQ3Ik5FSUgy6fhOH1/HzqXIUV0sXUBerUHOlzEcJqCAZQUzpQi
         JpQw==
X-Forwarded-Encrypted: i=1; AL+hErEx3a8tHEHDxk1Vvs5P/9Bc8gI6SNZyD7EFdEKaSy7NFGBUwBakiq6WkikGEEA8FOsvMxH7U/Y8/6OBk9BM@vger.kernel.org
X-Gm-Message-State: APuU4Z8etTNvItJSpEsM+UdJtyhN4nH4jn7I6uSBoPJCylrUbm8MF1SM
	aguz4VGkHLuWRlRsyBEzrHfPvBoXYA8wAS53jEE4jK603pOJ1VguE4aGJBb7iUFsY/w=
X-Gm-Gg: AZFdTZcNMhf6mYeECHhCabC626M2z6i7tPE4LpivbZidRG4lyfHTkeEKUiuWc36eo7X
	z0l6ejHopc5HOFHgw9bZZ9G22t6kveXqhc0zxKiiKgzjwf4c5gkxEtEakLDboIprZkVzw9WUd1F
	g35czP3VnRXL5dfC58KZd6yJJ3fj79tNNwRYTCmjHzNR9aZUjULQ8Ut5hggGr3d6b4vsWfmqrvJ
	sczm0OHOx1lvXNVVyxih0IUB+tUwRXVi247c6H+upABSGl6bVC1yyP61gk+DPvjkGG3E+c0nIW3
	40pwrylEFfr0T3mxp7+gpVebdhWTY9DVAQI6sABK2MnxZgynTOusQiColQA8FW+bOoq7dDaB8+v
	Zf2Hrk4RXF+FUblgZXmz7f7n7sR2us7rpnGJuyDdRtJyFhnsv+R3x4ERtxXiX8YJNX5aWOTTTNE
	FMIb8C48jM8SZpE/hY+2XQiRmczJFLCXYX0d/yJPGs0zglzVe3bvubAxjPWOAtpEfapZRw1Lf51
	Pzjl7IDfgRKBBmk28hRcITcja5o1s9SgIL/5BX8o1dWr8oesI5/zjZPzrQ75R2Cki66uaitw8B/
	r0mh7bNqlfCGcSXuDJGQMP9GAEiFUcvwxbbOhD2ubvqMhpow8y9nd9RAX3HgRANNtXZIXDNAyK+
	FDktiMhpxzLiz4d0EQ1loLAcFHJ0imwxR56HjobtNO99oBa7tkjitCSlEAToPWWah3NItQ1iNG7
	Hpb2Nxx1S86HuQLSWlV9ARbKfZspDXGlvXfHY688hlgGdVSUAlK2Bp/QHnpskLV+vXzpNc6J8Ev
	dxqniUFmdbwtQ83s5dsOjt5usC83C3r1wz4Zhty
X-Received: by 2002:a05:690e:144c:b0:67c:2488:b2e7 with SMTP id 956f58d0204a3-6802db178cfmr2773304d50.62.1796874559811;
        Wed, 09 Dec 2026 19:49:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19379667b3.14.2026.12.09.19.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:18 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
Message-ID: <axohO716m1gKfhXF@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Usama,

Usama Arif writes:
>context, where they can be dropped. Folios that were already under
>writeback and complete in interrupt context stay cached.

I might be off base, but can't the following happen?

1. Mark a folio under writeback as DONTNEED. Let's say its bio was
   submitted before the mark.
2. The bio completes in interrupt context, so folio_end_dropbehind() leaves
   the folio cached with PG_dropbehind still set. The memory is not
   released when DONTNEED asked for it.
3. Any later read() of the file then drops the folio through
   filemap_end_dropbehind_read(), which seems a bit silly.

Tal's patch [0] seems relevant here. I think a folio that DONTNEED marked
but writeback couldn't drop should end up the same as without the series
(that is, cached and without the flag) perhaps?

>regular files on filesystems that support RWF_DONTCACHE: those are
>prepared to drop folios at writeback completion, and unlike block
>devices, regular files rarely dirty an unmapped folio without its lock,
>which would race with the WB_DONTCACHE_DIRTY accounting.

I think possibly some negative interactions with NFS here.

NFS sets FOP_DONTCACHE and it also redirties folios that are still under
writeback from rpciod without taking the folio lock. So the
PAGECACHE_TAG_WRITEBACK pass can end up like this I think:

    fadvise                             rpciod
    -------                             ------
                                        filemap_dirty_folio()
                                          folio_test_set_dirty()
    folio_mark_dropbehind()
      folio_set_dropbehind()
      folio_test_dirty()
        WB_DONTCACHE_DIRTY += nr
                                          __folio_mark_dirty()
                                            folio_account_dirtied()
                                              WB_DONTCACHE_DIRTY += nr

Chris

[0]: https://lore.kernel.org/all/20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu/
