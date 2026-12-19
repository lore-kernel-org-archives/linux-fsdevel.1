Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642495;
	b=EmTe4b/EOiAdVnpdPZzWX/1zfe5QtgBVRYPInn82Zff30wMSao7rXcFV2/84Rzm+1hlK
	 qRtU8ZUKDBC0xiRdy7yukvaHTFgm4h8rI7d7/PlZU23rXu/h7eD+ikOtkpWpLK6GnlAjA
	 Gf6KBqCJxQ2bY6cK8C8YCYKsjK3dcvqMgCOaOw30Yant/62AizLXDYmE1Q5AD8xgp8aHL
	 os9m229bSl043Jo0GSosCPT2iv5KkewdeduL9Xoh0IG0+XbqY8U1jvNd4zmrmqvBZqsUN
	 4m6GBpqykb7PHIl9mljKnnPHSNuop0IZEk3RJLyxeiloe+/NupisnMRRvqKd0eg/WAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
	b=2B6xC4kCiE3L2HVj+Dtps3S6Pd9hogDwyP0IpfDRYWtorvrWpX0YnQulVv72OvA5K0xw
	 GujijKOezpsKLNd+AaPi3/gZr/cZ3nFOCuls3/rut0e/DLz+MvqbWkCPKacGKROk3pRb/
	 NQStGq2f4OPpss8lcEiN6C+1z3zfduT4dPgDPXxCgQsfXuOvlkC3vHubwI9BQx1Mij31f
	 /Gs71AKovyQNP++KYZnq4wSl7BL+CGD5lK1ChqUT5nrFWNfgRlPs8mOjppsRJl+bjXMh0
	 vYacWHfk3B/SxoaI+B59IIMVihqj5Hz/wyQdq1WXUQ5Mrg+Gl+99u3jmATyGgqv9VLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6CA606A32D
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 01:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so2258658eaf.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 17:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642493; cv=none;
        d=google.com; s=arc-20260327;
        b=IhjrYAiILyNXQTZSY1Gb1X36dFfKK02gI+I7q/WdMh65gKJPVeCYtHonpixPKhzK53
         0kMr/eRBOVSgVhswaUyiCfYeROX7lFYsAFd7+vrS7uKDVrVcTKsl3SaW3FuKl4BGA+R1
         zSSCfv0P8Rivj8ZMc0OE82kvUvFXCdjTi886xFAFlOKvytGhpcNkskjaopTx4y1G9lku
         3XQcIq8MwkoP9sluSWZ38lLuFCmIA5n7Rmap6qEW78cl2WqeS1e5SUj6QywGyq4uV3yc
         4LISmxyziwem+WB8ozDT6onaNx1ncRV1SAa/b0tmCQB5WTSiqeJVs3cI8gHNpRgJXHSH
         i4vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        fh=RCknD1REHV2fgqxjviNYu5VtKFP4UYYcOGW14VGtJgQ=;
        b=Xaj86HLaHz/L6Di5WoMBHjE29cQhwF0XanVA6YzpWqZjDkhT76Oz54EfHtk2NBV/bZ
         zfgWaTrNytYyf44Wz/brMoE2kerU/SQiw+Zx4ARYTcu6NWp2qNqmltdhUrmFYw3Irhih
         NSkF35txN71k7pTlMMmVh+DuHvy9TW4GvIqWXJ4G7JrAT5UkM9CeZJjHSKM2NPb0Q7al
         qjTWh+umkLc1674IQ7AjCfz/mmxbMbZx+s3C8wyO4ImKSyYIN/4wH1B9kWmX45M739ah
         0H0N0/zSrrMFobYFnVMbZMFPDGJlM1nvEE1pkYqLQwd8HPnzWpyIDXTwXIpEP/SRLpO4
         HV2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797642493; x=1798247293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=cnuXksbzFbr8EnAOwJQDGd7wxtacn0ABJa3xSMMjTWRfiLJxjt2KetTdYQE3S9BaTj
         wM2N/D87aAWTOmsAUgphm69d7aXLJTQ18fi/k6LCuLBmT6inm30q66IhUsLm3mYyVXu4
         8jrvlePfLvsifrAoKCKUzJZvXwdG1/YJnL2JW6WYBnRton4ATzeZrNjVSdav777zCu09
         /tUqzP1/vVfbI0bHytTttum7QLgHE0hs4f99Ct1wVs37kj514Ho09AWzLAPhvwCn2Tqu
         HfQadZn0+tMGEPNWFmBand0zvM+Mr5VY1+lQFdKIm63JP5xrkOd2bOfjLla8G/8KYfRj
         273Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642493; x=1798247293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=nBM2SuJNeKXEouA34LvYxFCL1G6s0GYUoWWrulowfUhmJ1x0FGspsnf2SArl6gPBwG
         b9aElWTAXRs7Lo6kkrssO3rnZTAB/IKfiZPyYNzHtNgK+e7Ncu9hjUQhYYwrHKsVnfp2
         ZMZIYu3CW19opKuB6ypjIJmJzOUcYZXJ5N6uTI4T0RxSxzxLvqmOOW4Qu0Vsmxw0uzrB
         gLYpadhDWfVRNVtyvSBAJYarzQ2Zzli2QrT3hejRvgd6s5Iq1sjHiqzReO/8ZDl+x3Eg
         KlRJgwekWhm4XNkd9fOj9ezJNtQq2zcIPtxmKGzaQEdOKk+YUY5pyPw7fSP07i8L8yYD
         TP1A==
X-Forwarded-Encrypted: i=1; AL+hErEA1aav6tq5iPcD/+7liHwsqI/X0D3TTkrR87PLd+7z3DpfVP+RCIXWMNkoJipB9lhxFmdeF1EGa8oLhxYs@vger.kernel.org
X-Gm-Message-State: AB4q+uFzw52JDKSuRfBNTqAJa++2i1trGOlm3PdLuglyVXQmD1jzUOaH
	132X/WD+5AAea6ZNnSE7IdyPywtbUM1fBb17gm5cWWrOToXD1Z1dAzt0R5TZj2T+wWpT6LSTyyE
	e8VBYDhMQz5l/SR7uK79hA7liJo3TNqMoPfE/7So+p8g=
X-Gm-Gg: AZFdTZf0Z5+x6YxTP1bsqhtuHSYmrQz+nOPSBE8lUEXGoY8Msv5gz8K08KwewB+MiWk
	AKYUuqz7lQio2LlDoKBZ9+OxcUee/ZiJmpwf1fCEBhPKhqEww+lT+3G6R4dFiJxhgf9lQ0RuAVt
	rgxp0gJ0B717FLiYQydUDbxil9/TGBDKxsrFFxZlgbxuu0Pvpbd3EIK8mMuQg1EUH5FP7qhG+Uq
	PyRpeUABnkZ3vebgCNk+tWd8g9rZoJHrwzfG9fEgNWDqvY2udytv/Ua64iB+SY7fsBNN28cU/A4
	FxBoLvIXvtCoDpEQlO/0nRjDxiYfzF+/qoJ3snEVsgnMivBO7/hWLrQQ7ZL8xEY2ht9B483Hnwz
	tfbIE1Iv9Y5mgRWUSCeri6dicCi9PqQzvftkKLTvBnSR3v+A/URGn6vVxtL8=
X-Received: by 2002:a05:6808:bd1:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-58542c07c73mr318605b6e.59.1797642492974; Fri, 18 Dec 2026
 17:08:12 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com> <ayWy1VwicI2CWpl_@linux.dev>
In-Reply-To: <ayWy1VwicI2CWpl_@linux.dev>
From: Kendall Clark <k@pentad.ai>
Date: Fri, 18 Dec 2026 20:08:01 -0500
X-Gm-Features: Aa3M54pHw-PyWcxttHtAyWCl8KMdf_dfJsi7NKMDxLG7A7pacsbL3HMTT0Rsmws
Message-ID: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

  On Dec 18, 2026, Shakeel Butt wrote:
  > Kendall, can you please test this patch.

  Tested on db76e4b3b62c (v7.4-rc7) with the patch applied as posted,
  against stock and against a revert of d9b3ce8769e3. All runs are KVM
  guests (32 vCPU, 6 GiB) on one shared x86_64 host. Arms were rotated
  in blocks, and each comparison below is paired within a block.

  1. Reproducer for the original stall (fdatasync, then a small append
     in a memcg near its dirty limit, peer cgroup dirtying 0/24/96 MiB):

                       stock      patch     revert
     worst append    1659 ms    31.9 ms    30.1 ms
     median append   1087 ms     5.2 ms     2.3 ms
     zero-rate sleeps   2114          0          0

     (Appends after periodic stats flushing only; 7 per kernel per
     boot, 2 boots for the patch.) The stall is gone. With the patch,
     the 24 MiB peer case takes 26-32 ms in every boot, against about
     2 ms on the revert, with no zero-rate sleep. That looks like real
     throttling on fresh stats, as the commit message describes, but I
     have not confirmed it.

  2. Four PostgreSQL servers in one memcg, each driven by sysbench
     oltp_write_only (4 threads), with 4/16 MiB dirty limits
     ("pressure") and at default limits. Median of 6 paired blocks,
     change vs stock; p99 is the worst of the four servers:

                            patch     revert
     pressure TPS          -0.4%     -51.3%   (revert slower in 6/6)
     pressure worst p99   -46.7%     +42.1%
     default TPS           -2.2%      -4.8%

     Under pressure the patch's TPS is level with stock within block
     noise (+-15%), and its tail latency is lower in all 6 blocks. With
     tracepoints in balance_dirty_pages, median per run:

                       stock      patch     revert
     zero-rate sleeps  25107       2184      57236
     stats flushes        10       2216     242878

     So the gain comes from far fewer zero-rate sleeps at the cost of
     about 2k flushes, while the revert flushes 100x more and still
     sleeps more than stock.

  3. Our own workload (a storage engine doing bulk durable loads in a
     16 GiB memcg with 64/256 MiB dirty limits, and a scheduled reader
     alongside), 9 paired loads: load time -5.4% vs stock (7/9 faster).
     Reader tail latency is inconclusive. It is dominated by CPU
     scheduling delay on all three kernels (reader service time is
     0.7 ms everywhere; no arm showed a stall longer than 400 ms), and
     the paired p99 ratios scatter on both sides of 1. The host was
     busy during this run; I will repeat it on a quiet host with
     balance_dirty_pages tracing.

  I did not test the always-flush variant, and I have no bare-metal or
  large NUMA results.

  Tested-by: Kendall Clark <k@pentad.ai>

  Kendall
