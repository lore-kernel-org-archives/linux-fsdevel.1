Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081079;
	b=MvXg1Q54PfA+6BiK4cj2D1RToaP8K8PK7AfkftZcItFbzpeXc+fltcplXnxlKr646UFm
	 u112QpGQhkAU70eneR4nuI+iGEvATGZ9DaYijJUuYbx96NplInlGlIYRuoe1+bSBJpBfL
	 osHsfIaFaG2bHphPPfin93d6f3ODejcMXEY5Rh+vHfgsM2+w8SLrROyEJDIXUG4lSEOq+
	 CdZIiWgY92Smd8LaCb3KNf83S442CHrmioGIT4ZXzDU0wPleG/jDjRkDq451lbUFEzf1y
	 atQUSJnqjdDXuir7MmFeBn11iVUhWJgaCh6+wzS+GPdu8uv251uUtwGYRjJ0JfERCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zRBfKxGBk5jO4Qh+3d8OUeihElXJaRA0Tt3EmWf5qV0=;
	b=suWYgxdv53ngk2f9bV9jZT8q8eRzqZ9KZ8yF3i8t31E+ktHlq3CQeplulmX1f76b5ddC
	 gxHt6rN0l2xoCYDmbPCb/h3OdDQhamWOI0TA6Sa6gsAtYjBjqC+P5mtUK9TH1UACRDVzF
	 4zYZx4aQdAn47F4M78e939cAztWEo5ktZOblVrlE/bj7HKK+2UXGC7GwtvaQngCfiAafu
	 vEZUJs/lm4q6H7ntvek6xLJyH3WGr5hb2Xf3DWdMHQHhEf4Z5XDGpqccSX2XbdBwmiCHk
	 ItLfixH7tPQc4bEm8RnMc0NUcUFXb8dfMlYaxxRNwWNWAjDae++t+YS4ZgWeeHZf1LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LzKjtbmf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080BB606A325;
	Mon, 30 Nov 2026 23:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LzKjtbmf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2241F00898;
	Mon, 30 Nov 2026 23:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796081078;
	bh=zRBfKxGBk5jO4Qh+3d8OUeihElXJaRA0Tt3EmWf5qV0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LzKjtbmfIkcQNCfnlED/fbZnIX/2l4x7VtNX7M91lFX8IBH/qexv8rad31qirqLxG
	 bgqNjWXn7QGgSTerDVLJugv0QeGdsN7gU3if13S4xLD2uGe4+z8v5YoBLvvmhkzLEp
	 khQI8I65Hf0y/w14TNYyeg60MCqKkIjZwLjn+n4g=
Date: Mon, 30 Nov 2026 15:24:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Carol L Soto <csoto@nvidia.com>
Cc: willy@infradead.org, jack@suse.cz, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, John Hubbard
 <jhubbard@nvidia.com>
Subject: Re: [PATCH] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
Message-Id: <20261130152437.b31acd84e6baabe58d23eb9e@linux-foundation.org>
In-Reply-To: <20261130181703.836051-1-csoto@nvidia.com>
References: <20261130181703.836051-1-csoto@nvidia.com>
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

On Mon, 30 Nov 2026 10:17:03 -0800 Carol L Soto <csoto@nvidia.com> wrote:

> When a filesystem block is smaller than a folio, a write that ends
> before the last block of a new folio leaves the folio partially
> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> file is such a write.

So the write which makes all blocks which are inside EOF uptodate
doesn't bring the whole folio uptodate because the parts which are
outside EOF haven't been zeroed?

> A read of that folio takes the folio lock and checks the blocks in the
> range that the caller asked for. If one of those blocks is not uptodate,
> the read calls ->read_folio(), which brings the whole folio uptodate.
> If, on the other hand, all of those blocks are uptodate, then the read
> copies its data and leaves PG_uptodate clear.

But does that read zero out the outside-EOF page contents?  Seems not.

> For the 1280-byte file, an
> 8 KiB request is the first case and a 1280-byte request is the second.
> 
> A reader whose requests are all in the second case never brings the
> folio uptodate, so every one of its reads takes the folio lock.
> Concurrent readers of a small, newly written file therefore end up being
> serialized on the folio lock.
> 
> Fix this by making a blocking read bring the folio uptodate in the
> second case as well. If every block of the folio below EOF is uptodate,
> the read calls ->read_folio(), as in the first case. The call does not
> issue any I/O for the blocks below EOF, because they are already
> uptodate. The filesystem zeroes each block beyond EOF,

ah, there it is.

> or reads a block
> that holds fsverity metadata, and sets PG_uptodate. Every later read
> then finds PG_uptodate set, so it does not take the folio lock.
> 
> The read path calls ->read_folio() and does not zero the folio itself,
> because only the filesystem knows whether a block beyond EOF is zero.
> The filesystem also keeps an uptodate state for each block, and iomap
> requires that state to agree with PG_uptodate.
> 
> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
> start I/O and wait for it to complete. A ->read_folio() call may do
> both, so the read path never makes that call for such a read. The fix
> keeps that rule, so such a read still takes the folio lock, as before.
> 
> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
> workers each served the file over HTTPS to 16 wrk threads per instance.
> Each figure is the median of three 90-second runs, in million requests
> per second:
> 
>     How the file was created                Before    After
>     1280-byte write                          1.255    5.417
>     1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>     64 KiB write, truncate to 1280 bytes     5.369    4.949
> 
> In the last two rows, the reads never find a partially uptodate folio,
> so the fix does not apply.

OK.  Seems a rare case - is any real workload known to be affected?

> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2535,8 +2535,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>  
>  static bool filemap_range_uptodate(struct address_space *mapping,
>  		loff_t pos, size_t count, struct folio *folio,
> -		bool need_uptodate)
> +		bool need_uptodate, bool can_read)
>  {
> +	loff_t isize;
> +
>  	if (folio_test_uptodate(folio))
>  		return true;
>  	/* pipes can't handle partially uptodate pages */
> @@ -2557,6 +2559,18 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>  	if (pos == 0 && count >= folio_size(folio))
>  		return false;
>  
> +	/*
> +	 * If only blocks beyond i_size are not uptodate, have a caller that can
> +	 * read the folio bring it uptodate, so that later reads do not have to
> +	 * take the lock.
> +	 */

"a caller that can read the folio" is a head-scratcher.  How about 

/*
 * If all blocks below i_size are uptodate, complete the folio now
 * so later reads need not take the folio lock.
 */

> +	isize = i_size_read(mapping->host);
> +	if (can_read && isize > folio_pos(folio) &&
> +	    isize < folio_next_pos(folio) &&
> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
> +						  isize - folio_pos(folio)))
> +		return false;
> +
>  	return mapping->a_ops->is_partially_uptodate(folio, pos, count);
>  }
>  
> @@ -2564,6 +2578,8 @@ static int filemap_update_page(struct kiocb *iocb,
>  		struct address_space *mapping, size_t count,
>  		struct folio *folio, bool need_uptodate)
>  {
> +	bool can_read = !(iocb->ki_flags &
> +			  (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
>  	int error;

nit: 

	bool can_read;
	int error;

	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));

avoids the 80-col party tricks and creates a convenient place for adding
an explanatory comment (not that I think one is needed in this case).

>  	if (iocb->ki_flags & IOCB_NOWAIT) {
> @@ -2597,11 +2613,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  
>  	error = 0;
>  	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
> -				   need_uptodate))
> +				   need_uptodate, can_read))
>  		goto unlock;
>  
>  	error = -EAGAIN;
> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
> +	if (!can_read)
>  		goto unlock;
>  
>  	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
> -- 
> 2.56.1
