Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608376;
	b=bNiF8fpsFf4VJ9Qwvs1DvX7WgPL7NQUD/cyHuoWTznohQG+FSiUEn8Ecy07j/o1XZx9g
	 t6+CaSa3crHTE0lG2ANYeUYF3m+7ABG0ojI9tF6LBm0q1BplNI+BEt1P/g7Bt9EgohO8Q
	 EHlS/6T/pAGBvJQOqnInTu+itUiRdq6MBkIqtN+ha3sDJHe/1NAzttKPPydp8vBEGPFvq
	 2y50TFcl7Cd5vlgzjJkEM53WLBJ0wfJqmGOOCSwQUyoyrWMYTosRhbzM124uAbIkigFUd
	 vvoQTnw6nXzt6I3jK0hImJJ+MQ1noWX2g03L0ctaO8U60TCXp2YGOUlgu/mWmRL4rTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=udmXvE/V+HE5sACYhla53bk/chGplBALfJQ+92Pz0NI=;
	b=tED4YP9tod9xumeyhC+ib5w+xr5j2bkbzLSTxfZ3cHqzqBFTP4HYXASM1rARKqlFJhjB
	 n8Zu8CxUZtR69rR5Jw+NScAvOUvK12sTM41ZvSFtPdi40qaCYISSgUPUrkT/PLGENr9W4
	 olnSyOEFAbchsBrim4+B71tOoTTNv7Dx07OlZ3hJQhnkPCC3edQAEuq9a3b5nveauWcbV
	 j148ETihQ+TmZsUmDoeGHuUVWPI/o/tlKkzk/wd2M5alSQC2mqVBygcu+ZrSFOcmogBUt
	 TF+tL4GfdAHjEqmiQ8SoGfHJy6N7Qc3B1dPMnNrZulbm7I/MLjYQvt6Pr9UsOanT0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l8IJBaAi;
	arc=none smtp.remote-ip=95.215.58.4
Received: from out-4.mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C1606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 05:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l8IJBaAi
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kwZ9Lcmk/o6Heoz74h1ZI0rAYIjwS/ubczStDL111iw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798608368; v=1; x=1799213168;
 b=l8IJBaAiGU0UlS13jprkbAKRHjPGeKrc5Q5OQcvkUG2O12vNAuiX8VjtbWdEbq3XwgRg03+m
 ZUjg49xioGupWetqlCGuEgArJ8vjOrXS0bYj6L+kAUwhDuFeK6jL94JGj79y/MyghToAbmsB5JI
 gFb8G9v+r26VDF7m2FIFC/Jc=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a158fac32dd163a3;
	Wed, 30 Dec 2026 05:26:07 +0000
X-Mizu-Trace-ID: a158fac32dd163a3
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 13:25:56 +0800
Message-Id: <20261230052556.1678861-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev> <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 20:30:33 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Great, thanks, let me throw this into the testing grinder.

Thanks. One correction first: the cover letter says that patch 1 fixes the
regression, and that is too much. It fixes only part of it.

Walks that go backwards without touching the last page of each folio first
are still slow, as the cover letter says. Today I found that 0b9c0aeba938
slowed those down too. Seconds to read a cold 2 GiB file backwards with
MADV_HUGEPAGE; "parent" is the parent of 0b9c0aeba938, "change" is v3
against parent, the chunks are read last one first, each forwards, and the
8 threads read every page:

                ra (KiB) parent (s) 0b9c0ae (s) mainline (s) v3 (s)   change
  every page         128       0.83       18.78        18.64   0.39   -52.6%
  every page        8192       0.71       18.16        18.35   0.30   -57.3%
  one in four        128       0.79        4.46         4.66   4.51  +469.6%
  one in four       8192       0.75        4.62         4.60   4.62  +515.7%
  64 KiB chunks      128       0.68       18.17        17.89  17.52 +2466.8%
  64 KiB chunks     8192       0.75       17.96        17.37  17.57 +2233.1%
  1 MiB chunks       128       0.50       18.19        17.94  17.60 +3392.1%
  1 MiB chunks      8192       0.71       17.93        16.98  17.47 +2360.8%
  8 threads          128       0.22        0.32         2.63   0.22    -0.2%
  8 threads         8192       0.22        0.30         2.21   0.22    -1.1%

Without the last-page check, one in four and the 1 MiB chunks take about
0.3 s, but then 8 processes reading at random in a MADV_HUGEPAGE mapping
read up to 36% more than on mainline. I do not have a check yet that
covers both.

In all tables, "ra" is read_ahead_kb and mainline is a79543c10b20. The
values are medians over two rounds of booting each kernel in turn, on ext4
in a 16 vCPU, 8 GB VM. Each table comes from one set of runs.

[...]

> - read()/pread() exist!  I'm not sure what a read-in-reverse pread()
>   access pattern actually looks like but are we even testing for that? 

I had not, so I ran it today: pread() of a cold 2 GiB file in blocks, first
block first or last block first, with no advice or POSIX_FADV_SEQUENTIAL.
Seconds, and the number of reads sent to the disk with v3; "change" is v3
against mainline:

  advice, block        ra (KiB) mainline (s) v3 (s) change reads (count)
  NORMAL, 4 KiB, fwd        128         0.63   0.63  -1.1%         16399
  NORMAL, 4 KiB, back       128        19.18  18.75  -2.3%        524358
  NORMAL, 4 KiB, fwd       8192         0.40   0.38  -4.4%           528
  NORMAL, 4 KiB, back      8192        19.20  18.93  -1.4%        524302
  NORMAL, 64 KiB, fwd       128         0.60   0.56  -5.4%         16394
  NORMAL, 64 KiB, back      128         1.97   1.95  -0.8%         32778
  NORMAL, 64 KiB, fwd      8192         0.28   0.34 +22.4%           526
  NORMAL, 64 KiB, back     8192         1.92   1.91  -0.6%         32778
  NORMAL, 1 MiB, fwd        128         0.43   0.35 -18.2%          2058
  NORMAL, 1 MiB, back       128         0.99   0.96  -3.4%          2060
  NORMAL, 1 MiB, fwd       8192         0.30   0.34 +14.8%           526
  NORMAL, 1 MiB, back      8192         1.05   1.05  +0.1%          2059
  SEQ, 4 KiB, fwd           128         0.51   0.49  -5.0%          8210
  SEQ, 4 KiB, back          128        18.79  19.08  +1.6%        524303
  SEQ, 4 KiB, fwd          8192         0.41   0.37  -9.6%           526
  SEQ, 4 KiB, back         8192        18.64  18.52  -0.6%        524302
  SEQ, 64 KiB, fwd          128         0.43   0.44  +1.5%          8204
  SEQ, 64 KiB, back         128         1.96   1.96  +0.1%         32779
  SEQ, 64 KiB, fwd         8192         0.29   0.29  +0.3%           526
  SEQ, 64 KiB, back        8192         2.01   1.83  -8.8%         32779
  SEQ, 1 MiB, fwd           128         0.34   0.35  +2.6%          2058
  SEQ, 1 MiB, back          128         0.96   0.84 -12.3%          2060
  SEQ, 1 MiB, fwd          8192         0.33   0.30  -9.6%           526
  SEQ, 1 MiB, back         8192         0.92   1.06 +14.6%          2059

Backwards there is no readahead: each block is one read from the disk,
whatever read_ahead_kb or the advice says. page_cache_sync_ra() only looks
for a stream below the offset, so it takes a small block for a random read.
lseek() and read() of 4 KiB blocks behave the same. v3 only changes mmap
faults and sends as many reads to the disk as mainline, so I take the
differences between them as noise. I have not tried older kernels.

MADV_REVERSE and POSIX_FADV_REVERSE would be new interfaces, so I would
keep them out of this series. Patch 1 is needed either way: programs that
use MADV_HUGEPAGE today would not pick up a new flag.

The rest answers your mail in the v2 thread:

https://lore.kernel.org/r/20261229195800.4346e02d6ae8285f37fe9737@linux-foundation.org

On Tue, 29 Dec 2026 19:58:00 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Have you done much testing with MADV_NORMAL/MADV_RANDOM?

Only some with MADV_NORMAL and none with MADV_RANDOM, so I ran both today.
Seconds for a cold 2 GiB file, backwards unless noted; "random" is 20000
single reads, and "change" is v3 against mainline:

                          ra (KiB) parent (s) mainline (s) v3 (s) change
  NORMAL, forwards             128       0.70         0.67   0.67  -0.7%
  NORMAL, forwards            8192       0.33         0.36   0.31 -15.3%
  NORMAL, every page           128       1.92         1.85   1.84  -0.5%
  NORMAL, every page          8192       0.72         0.74   0.71  -4.6%
  NORMAL, one in four          128       1.71         1.55   1.67  +7.1%
  NORMAL, one in four         8192       0.70         0.69   0.67  -3.3%
  NORMAL, 64 KiB chunks        128       1.40         1.32   1.29  -2.5%
  NORMAL, 64 KiB chunks       8192       0.71         0.72   0.67  -6.9%
  NORMAL, 1 MiB chunks         128       0.78         0.80   0.80  -0.9%
  NORMAL, 1 MiB chunks        8192       0.71         0.71   0.68  -4.5%
  NORMAL, random               128       0.95         0.72   0.72  +0.6%
  NORMAL, random              8192       0.68         0.84   0.69 -17.8%
  RANDOM, forwards            8192      20.12        20.04  19.38  -3.3%
  RANDOM, every page           128      19.47        18.95  18.54  -2.2%
  RANDOM, every page          8192      19.91        20.04  19.46  -2.9%
  RANDOM, one in four         8192       4.78         4.92   4.81  -2.2%
  RANDOM, 64 KiB chunks       8192      19.76        20.26  19.68  -2.9%
  RANDOM, 1 MiB chunks        8192      19.86        19.85  19.79  -0.3%
  RANDOM, random               128       0.78         0.74   0.75  +1.5%
  RANDOM, random              8192       0.80         0.77   0.73  -5.6%

v3 and mainline have the same median number of major faults in every row
and read the same amount to within 0.1%, so I take the time differences
between them as noise. Backward walks with MADV_NORMAL did not regress in
0b9c0aeba938. MADV_RANDOM is slow in any direction because it turns
readahead off.

With 8 processes that read a cached 2 GiB file at random in a smaller
memcg, with MADV_NORMAL and 20000 reads each, MB read (10 runs):

  limit  ra (KiB) parent (MB) mainline (MB) v3 (MB) change
  1536M       128        4188           537     537  +0.0%
  1536M      8192      208901         38012   40274  +6.0%
  1792M       128        2698           537     537  +0.0%
  1792M      8192       75748         19349   19164  -1.0%

The ranges of v3 and mainline overlap in all four rows. Mainline reads 74%
to 87% less than the parent here, so I would not want to simply revert
0b9c0aeba938.

[...]

> > I can send the
> > code if it is useful to you.
> 
> Please do.

That is v3, except that v3 also has the last-page check.

> > I have not run your patch yet.
> 
> Not worth bothering, really.  Let's find a fix which uses the existing
> readahead machinery without introducing that pte-peeking.

I had run it by then, so here it is for comparison, in seconds. Both
changes are against mainline:

                       ra (KiB) mainline (s) v3 (s) change yours (s) change
  HUGE, every page          128        17.62   0.37 -97.9%      2.05 -88.4%
  HUGE, every page         8192        17.68   0.29 -98.4%      2.02 -88.6%
  HUGE, one in four         128         4.46   4.56  +2.3%      4.25  -4.8%
  HUGE, one in four        8192         4.38   4.56  +4.1%      4.42  +0.9%
  HUGE, 64 KiB chunks       128        17.95  17.92  -0.1%     17.66  -1.6%
  HUGE, 64 KiB chunks      8192        17.50  17.48  -0.1%     17.51  +0.1%
  HUGE, 1 MiB chunks        128        18.03  16.97  -5.9%     17.64  -2.2%
  HUGE, 1 MiB chunks       8192        18.08  17.41  -3.7%     17.91  -0.9%
  HUGE, 8 threads           128         2.59   0.23 -91.2%      0.32 -87.7%
  HUGE, 8 threads          8192         2.70   0.22 -92.0%      0.32 -88.0%
  SEQ, every page           128        19.49   1.06 -94.6%      1.03 -94.7%
  SEQ, every page          8192        43.80   0.51 -98.8%      1.06 -97.6%
  SEQ, one in four          128         5.58   5.54  -0.8%      5.23  -6.4%
  SEQ, one in four         8192        11.19  11.22  +0.3%     11.47  +2.5%
  SEQ, 64 KiB chunks        128         1.94   1.91  -1.6%      1.88  -3.0%
  SEQ, 64 KiB chunks       8192         3.05   3.11  +1.9%      3.07  +0.8%
  SEQ, 1 MiB chunks         128         1.37   1.25  -8.8%      1.33  -3.0%
  SEQ, 1 MiB chunks        8192         0.91   0.89  -2.8%      0.98  +7.9%

For the chunks and one in four, all three kernels take the same number of
major faults.

MB read by 8 processes at random in a smaller memcg, as above but with
MADV_HUGEPAGE and MADV_SEQUENTIAL (10 runs):

  limit        ra (KiB) mainline (MB) v3 (MB) change yours (MB) change
  HUGE, 1536M       128           562     558  -0.6%        557  -0.9%
  HUGE, 1536M      8192           917     906  -1.3%        901  -1.7%
  HUGE, 1792M       128           504     492  -2.3%        504  +0.0%
  HUGE, 1792M      8192           714     722  +1.2%        720  +0.8%
  SEQ, 1536M        128          3448    3452  +0.1%       3448  +0.0%
  SEQ, 1792M        128          2268    2274  +0.3%       2267  -0.0%

Eight threads that fault on the last pages of the same 400 blocks get 400
of them mapped with a PMD in each of 10 runs with v3, 316 to 398 on
mainline and 305 to 400 with your patch.

v3 looks at the page cache and at PG_readahead only, not at page tables,
and adds no field to the vma.

[...]

> Well that's the access patterm we're trying to fix, yes?

Yes.

Thanks,
Qiliang
