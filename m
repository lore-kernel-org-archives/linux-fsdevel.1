Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425435;
	b=cW/6JXOInTO+f6JNIN0STG7oICw8ttRRqtVEAclzwq7COMlBW9H32AMNos++Wvmbhjlu
	 y18UldOxJfCeU/8orXQUBl0yfDYIr1YNqYrwz22WPP85Djmg84ZVH8Icmqj9po95WuwjI
	 dVroNG+Bcsk0dn24FK5KtYurMJPbWy0c03Jz0Qypekb6NQ8KO+18EYQ+Dpx0VA/PHN+EG
	 dQBLC1gZQj9TmMUkz4OrF5znySG6EtO6TATyvX47xYNXM1rV2A0QfOBt3bWlGeqh1iUpP
	 sjA8Y00HZnUyrqngoKP3Xi1aoIPSeh58BGb3Oujne0psan2ZV30kMJfGr3ve2vx3GLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425435;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pdsAdOT4Ri/E1Fn+DcRRppeaSUgdm6XbUm9v6xR0T4E=;
	b=iy1l4cL3zRngtRXOr1F7fT9819uzi6mdju4uEait0osYB/n+dxFXjmQz6F3UhIT4KtBg
	 1G30HjgAZN30/wMffViOQCoa5LZwNQwJ5MOQ7MwhRqa5db/AQxjLPQqK+eViVG1yf++Gr
	 V2f9uuk1MWgyLB5yB4eNTJ1wNBsi7uQQI2hs6Ba0r12za+ziHP5DEy9E/op0nyUYS4s3N
	 5aexMWwHDwoKjFPIHE2fZjqDQjc4X/dP8cPSqaJtMt652kL2ug3hy/jt4tmjnAPjQcQ2R
	 bcZ0KqPXS0kKla/8OUa+kCDv/r2ATmA+69WDQr9wGE9XOlKBSIkd159mIrxGGU0oBXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BbW8N+Jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2FA606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 02:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BbW8N+Jh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0964C1F000D9;
	Mon, 28 Dec 2026 02:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798425435;
	bh=pdsAdOT4Ri/E1Fn+DcRRppeaSUgdm6XbUm9v6xR0T4E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BbW8N+JhYrptmwHIwqsmnHTiG7KeIxegm3vV+1BUEpV05fLMyFxNym6rCkxzEvGF7
	 Qg3Jybb06tD/SzG9EGTs069yMqFkA7wWsabG+HRSlZ2E4Wi6wTXpgQ/w0520XUJFEL
	 cBqAKySEFozDaBL2b/K3zOFkA2poTQaZ9fN7P+/Q=
Date: Sun, 27 Dec 2026 18:37:14 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: peder.bergan@gmail.com
Cc: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
Message-Id: <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
In-Reply-To: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
References: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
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

On Mon, 21 Dec 2026 19:07:33 +0100 Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org> wrote:

> From: Peder Bergan <peder.bergan@gmail.com>
> 
> On a cache hit, page_cache_ra_unbounded() calls read_pages() to
> submit any folios accumulated before the hit. For a run of cached
> pages, only the first hit can have anything to submit.
> 
> read_pages() already returns early for an empty batch, but both GCC
> and Clang kept it out of line and set up its stack frame before
> checking the count. Check readahead_count() at the cache hit too.
> This avoids 32 empty calls in the loop for a fully cached 128 KiB
> request with 4 KiB folios.
> 
> I timed repeated POSIX_FADV_WILLNEED calls on a fully cached ext4
> file in x86-64 KVM guests on a Ryzen 7 9800X3D. Median reductions in
> elapsed time per call across paired boots were
> 
>                          128 KiB     2 MiB
>   GCC 16.2                 16.6%     18.0%
>   Clang 23.1               11.2%     16.8%
>   Clang 23.1 ThinLTO        4.7%     11.5%
> 
> With GCC the median time per 128 KiB call fell from 203 to 170 ns.
> A hit that does flush a batch now tests the count twice. In a
> follow-up test with 64-page requests, alternating cached and missing
> pages took 0.4% longer on ext4 with Clang. A cached second half took
> 0.7% longer on ext2 with Clang ThinLTO.

Fair enough.

> --- a/mm/readahead.c
> +++ b/mm/readahead.c
> @@ -279,7 +279,8 @@ void page_cache_ra_unbounded(struct readahead_control *ractl,
>  			 * have a stable reference to this page, and it's
>  			 * not worth getting one just for that.
>  			 */
> -			read_pages(ractl);
> +			if (readahead_count(ractl))
> +				read_pages(ractl);
>  			ractl->_index += min_nrpages;
>  			i = ractl->_index - index;
>  			continue;

Problem is, helpful people will now say "hey, that's unneeded" and will
send us cleanup patches.

An explanatory comment

> +			if (readahead_count(ractl))	/* here */

would help.

But perhaps this would be a better approach?

--- a/mm/readahead.c~a
+++ a/mm/readahead.c
@@ -157,15 +157,12 @@ EXPORT_SYMBOL_GPL(file_ra_state_init);
  * to the end of the originally requested range because, for example, the
  * filesystem may expand the range upwards.
  */
-static void read_pages(struct readahead_control *rac)
+static void __read_pages(struct readahead_control *rac)
 {
 	const struct address_space_operations *aops = rac->mapping->a_ops;
 	struct folio *folio;
 	struct blk_plug plug;
 
-	if (!readahead_count(rac))
-		return;
-
 	if (unlikely(rac->_workingset))
 		psi_memstall_enter(&rac->_pflags);
 	blk_start_plug(&plug);
@@ -192,6 +189,12 @@ static void read_pages(struct readahead_
 	BUG_ON(readahead_count(rac));
 }
 
+static inline void read_pages(struct readahead_control *rac)
+{
+	if (readahead_count(rac))
+		__read_pages(rac);
+}
+
 static struct folio *ractl_alloc_folio(struct readahead_control *ractl,
 				       gfp_t gfp_mask, unsigned int order)
 {
_


(I guess the read_pages() kerneldoc will need to be moved to suit)


