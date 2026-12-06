Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594119;
	b=3mr/7NID8yDNXo+RDlt5GgHyx6N3nbOgKVlwH/8CQiHH47aQNuApJn8hO8WzE0iDZ/D1
	 0Ku4bbIf3TJzlnht1b92IN3/jQ60kWJv+8lkb/XLuZUFjzhuPgjpfFaIiHFABVxu3EnQM
	 EIDH+brdO1m1AnO7+HRQc5zGT4RAHi04R9pyP5fKsRr/OAXRNMYMa9Z/+3LQjeSj4hqVq
	 wUCbiVUpvLqIevHX++7vgIhBxGJjp/qHx4EU2fX8zzHfk4ErdNHgFjuGG3yNzkgeL5uMh
	 B2lG9rGgr49NPKE8PH1QDvZcehOHR7XzwW9//MdAgdIdzF3D1xwTz7ePQEppGnq2h2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RjjUsjINJMLDa2HqwUFudPxV3ctnTXk4KWmQrOgug7A=;
	b=FdeE3aqjHoNVDHFpqCg8QgxJ5ifTkgn8EwweZW+5GpmquXuB5xrbSvj549pLC5yidUA8
	 EJKtBxhSWGfTuUorg76RFM2rrsd5OFmE6b0XzkA5cBU3QrhyFgU/9GfSkxtbviixu8ea8
	 15Wp3vojdnJ58fx+WXIqVHtS4BnOYbxRpX+ilxNVrU1M34Su3STTE/WmkkgJXtOCbSRi9
	 POybWkRxR+PDiuODTZG3s7Uvoqqs497bKwsqOLBP4IoR7cOYsnFF8zhew3ATDS64lUvjL
	 dyFkeCCzgfGFjlZzpCHOkStqsQsPVeOZKtMidwFlMTLqt0rYabvZpXXLipbH9+D0rBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XjxtX3g1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35430606A31F;
	Sun,  6 Dec 2026 21:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XjxtX3g1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02A61F0093B;
	Sun,  6 Dec 2026 21:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796594118;
	bh=RjjUsjINJMLDa2HqwUFudPxV3ctnTXk4KWmQrOgug7A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XjxtX3g1+rGCs1iNJjJCASy28/mAqO5+09VbQdSvzbJ6eE9PLo3wsFInuff+D7U5H
	 7M81A2uAqigXBMt3JP+mYzrzYIMQlt30zPgk7jyTr/i6AMaiYZxOSkZWyIRYDKw4js
	 MkMNPwxi3WrXw59f1ilLXbpeQNNF1aiDkCi0O/9c=
Date: Sun, 6 Dec 2026 13:55:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit truncation of
 balanced_dirty_ratelimit
Message-Id: <20261206135518.88d437e894637d2f449c2412@linux-foundation.org>
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun,  6 Dec 2026 19:38:00 +0800 Jingyi Sun <1045704958@qq.com> wrote:

> In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
> div_u64() and then clamped to write_bw:
> 
> 	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> 					   dirty_rate | 1);
> 	if (unlikely(balanced_dirty_ratelimit > write_bw))
> 		balanced_dirty_ratelimit = write_bw;
> 
> Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
> the 64-bit quotient is silently truncated to 32 bits before the comparison
> against write_bw.
> 
> When write bandwidth is moderately high and dirty_rate is small during an
> estimation interval (e.g. dirty_rate == 0, making the divisor 1),
> (u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
> with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
> If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
> and stores an erroneously small value (or zero) in
> wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15): with
> write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
> dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
> clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
> wrapped to 32704 instead of 200000.
> 
> Clamp the u64 quotient against write_bw with min_t(u64, ...) before
> assigning it to balanced_dirty_ratelimit.

Checks out, thanks.

The changelog should describe the worst-case userspace effects.  My
thing tells me "buffered writers on 32-bit can be throttled slightly
too hard for about a second and this is very rare".

> Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")

"The Fixes: tag names the wrong commit.  be3ffa276446 (writeback: dirty
rate control) added the truncating assignment.  bdaac4902a82 added the
clamp, which is what hides the truncation nearly every time.  Both are
from 2011"

I'll make those adjustments and I'll queue the patch for testing and
for maintainer review.

> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
>  	 * the dirty count meet the setpoint, but also where the slope of
>  	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
>  	 */
> -	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> -					   dirty_rate | 1);
>  	/*
>  	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
>  	 */
> -	if (unlikely(balanced_dirty_ratelimit > write_bw))
> -		balanced_dirty_ratelimit = write_bw;
> +	balanced_dirty_ratelimit = min_t(u64,
> +					 div_u64((u64)task_ratelimit * write_bw,
> +						 dirty_rate | 1),
> +					 write_bw);
>  
>  	/*
>  	 * We could safely do this and return immediately:
> 


