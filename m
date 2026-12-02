Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224726;
	b=mJEBZPRHJ5KyZLXPE2HDKwIVM2sVcR9nj+72FQvZc7BAqYd/zqpWeSVXGrZJz1+xnneD
	 366pPJQcGrqOPdgT2mlvlH7fR0tAyw1p4DHNvoPzfPvdmHWN2LdwEC2kpWrslGl7ogFiI
	 D2kLjl4E+tx3YpZl4wyq/syv4wfOjky0FFX/oPb92Zf6EyiwJhnUPJkmOrMaVr3mahIB9
	 KY1Svkqs4yUcFNKwRKgrWO2jYZ+6sk92hioiK93S+h6tLn692EklB15EqRY6dwa1vYcRb
	 j7syMTel9kgQloxEhPCQOgvbV9B6aNAUMeIii2cpSwSONlI/kbQ1TeINoIWyVEiXQ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224726;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=9xmnyveg5QS7s8yHO18Esj5GcvsV+RM4mUr5sfsAefk=;
	b=DApk0QR8EvwymphP+3CGZ5GODkZBqYjk+51qdX8myar6t9KbWp3qmdzjAeHjHFFoB2JK
	 NQwi0p7uvU3e1KlL7+OSFwVXCIP0KswNOnjtcpZq7EuUbz97YITaKuL607LRXtP9rgoY6
	 cO7Z4k0d/c0sr/dF1I5D7YbxtVqe3a4fWt48rm2xCG8AdjRuPZ4vTaFncMHn1uCzvO2YM
	 Dqhee6e163PxXTufjcHTRVdqU8iW/RFCi2yPXwuYtNyLKsI2bIRvG5Js6Flt9MZKwvE95
	 6hqT40pfMRs4puYwP1DhkQ3ctNvf4BnDxBLpopmDw36TLQGOoVpL1KKCep9ieT4BUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUOkp2DY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A43606A31A;
	Wed,  2 Dec 2026 15:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUOkp2DY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2ACF1F00893;
	Wed,  2 Dec 2026 15:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224725;
	bh=9xmnyveg5QS7s8yHO18Esj5GcvsV+RM4mUr5sfsAefk=;
	h=Subject:From:To:Date:In-Reply-To:References;
	b=FUOkp2DYFsxu3gitk2kBMEsb9dPsbiV4vpSD8Dn9SUnTL5IqrEIj9IKiMU0w5mlAI
	 Ty5trK3us6fk0Ag7zTZSAeNL7QqBrMZHHBQw5ZSM77OAJSdMIHiVGtd3jN/Rv+tDm4
	 zdK7m9xCVM8zG7Zh1EUORdPNQmq8SWaWkTzJIB6FzM3wNK9UZIxb5kqY03qcKN1WrI
	 NC2j9wTp4YMCI/yaVS/qY2BIgZjSDHw2+tlk4CuMmOvH0yw2sSZ5nIuYH9Er5XBwFo
	 y6gb/ihduZEWyFrIyT/wMheztcZrjjudcuMrzlXi8s4UrRgPdiZK5av4k+rTJGp1U6
	 dNfFY+d3i19Zw==
Message-ID: <c2eae8e13edd4dd86e505f39fb2c41318bcf1906.camel@kernel.org>
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
From: Jeff Layton <jlayton@kernel.org>
To: Usama Arif <usama.arif@linux.dev>, Andrew Morton
 <akpm@linux-foundation.org>, 	willy@infradead.org, jack@suse.cz,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, brauner@kernel.org, tz2294@columbia.edu, 
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, 	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, 	joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, 	clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, 	linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, 	riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Date: Wed, 02 Dec 2026 10:18:40 -0500
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
	 <20261202142513.2951661-5-usama.arif@linux.dev>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 06:24 -0800, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
> under writeback when invalidating. With large folios one writeback bio
> can hold hundreds of megabytes, none of which leaves writeback until all
> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> file left all of it cached. Syncing first avoids this but blocks the
> caller, and RWF_DONTCACHE does not help writers using a shared mapping.
>=20
> Mark the unmapped dirty folios in the range dropbehind before starting
> writeback, and the unmapped writeback folios after it, so that writeback
> completion drops them as it does for RWF_DONTCACHE writes. Marking the
> dirty ones before submission lets their writeback complete in task
> context, where they can be dropped. Folios that were already under
> writeback and complete in interrupt context stay cached.
>=20
> Skip the folio extending past EOF, which an appender calling DONTNEED
> after each write would otherwise have to read back. Only do this for
> regular files on filesystems that support RWF_DONTCACHE: those are
> prepared to drop folios at writeback completion, and unlike block
> devices, regular files rarely dirty an unmapped folio without its lock,
> which would race with the WB_DONTCACHE_DIRTY accounting.
>=20
> On XFS and ext4, new files and overwrites, written with write() or
> through a shared mapping, were then dropped within a second, apart from
> the EOF folio; before, most stayed cached.
>=20
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/fadvise.c        | 60 +++++++++++++++++++++++++++++++++++++++++----
>  mm/internal.h       |  1 +
>  mm/page-writeback.c | 23 +++++++++++++++++
>  3 files changed, 79 insertions(+), 5 deletions(-)
>=20
> diff --git a/mm/fadvise.c b/mm/fadvise.c
> index b63fe21416ff21..6e7b86f072fe84 100644
> --- a/mm/fadvise.c
> +++ b/mm/fadvise.c
> @@ -13,6 +13,7 @@
>  #include <linux/fs.h>
>  #include <linux/mm.h>
>  #include <linux/pagemap.h>
> +#include <linux/folio_batch.h>
>  #include <linux/backing-dev.h>
>  #include <linux/fadvise.h>
>  #include <linux/writeback.h>
> @@ -28,6 +29,43 @@
>   * deactivate the pages and clear PG_Referenced.
>   */
> =20
> +/*
> + * Folios under writeback cannot be invalidated. Mark the unmapped dirty=
 and
> + * writeback ones dropbehind so that writeback completion drops them, as=
 for
> + * RWF_DONTCACHE writes. Only filesystems that support those can do that=
.
> + */
> +static void fadvise_mark_dropbehind(struct address_space *mapping,
> +		pgoff_t start, pgoff_t end, xa_mark_t tag)
> +{
> +	loff_t isize =3D i_size_read(mapping->host);
> +	struct folio_batch fbatch;
> +	pgoff_t index =3D start;
> +	unsigned int i;
> +
> +	folio_batch_init(&fbatch);
> +	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
> +		for (i =3D 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio =3D fbatch.folios[i];
> +
> +			/* Don't mark the EOF folio, appenders write it again */
> +			if (folio->index < start ||
> +			    folio_next_index(folio) - 1 > end ||
> +			    folio_next_pos(folio) > isize)
> +				continue;
> +			if (folio_test_dropbehind(folio) ||
> +			    !folio_trylock(folio))
> +				continue;
> +			if (folio->mapping =3D=3D mapping && !folio_mapped(folio) &&
> +			    (folio_test_dirty(folio) ||
> +			     folio_test_writeback(folio)))
> +				folio_mark_dropbehind(folio);
> +			folio_unlock(folio);
> +		}
> +		folio_batch_release(&fbatch);
> +		cond_resched();
> +	}
> +}
> +
>  int generic_fadvise(struct file *file, loff_t offset, loff_t len, int ad=
vice)
>  {
>  	struct inode *inode;
> @@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, l=
off_t len, int advice)
>  	pgoff_t start_index;
>  	pgoff_t end_index;
>  	unsigned long nrpages;
> +	bool dropbehind;
> =20
>  	inode =3D file_inode(file);
>  	if (S_ISFIFO(inode->i_mode))
> @@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset,=
 loff_t len, int advice)
>  		spin_unlock(&file->f_lock);
>  		break;
>  	case POSIX_FADV_DONTNEED:
> -		filemap_flush_range(mapping, offset, endbyte);
> -
>  		/*
>  		 * First and last FULL page! Partial pages are deliberately
>  		 * preserved on the expectation that it is better to preserve
> @@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offse=
t, loff_t len, int advice)
>  			 * file cache which is not what was asked.
>  			 */
>  			if (end_index =3D=3D 0)
> -				break;
> -
> -			end_index--;
> +				start_index =3D 1;
> +			else
> +				end_index--;
>  		}
> =20
> +		dropbehind =3D end_index >=3D start_index &&
> +			     S_ISREG(inode->i_mode) &&
> +			     (file->f_op->fop_flags & FOP_DONTCACHE);
> +		if (dropbehind)
> +			fadvise_mark_dropbehind(mapping, start_index, end_index,
> +						PAGECACHE_TAG_DIRTY);
> +
> +		filemap_flush_range(mapping, offset, endbyte);
> +
>  		if (end_index >=3D start_index) {
>  			unsigned long nr_failed =3D 0;
> =20
> +			if (dropbehind)
> +				fadvise_mark_dropbehind(mapping, start_index,
> +						end_index, PAGECACHE_TAG_WRITEBACK);
> +
>  			/*
>  			 * It's common to FADV_DONTNEED right after
>  			 * the read or write that instantiates the
> diff --git a/mm/internal.h b/mm/internal.h
> index 8942e57744a96e..7a64b5c27f3064 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -626,6 +626,7 @@ static inline void hugetlb_folio_restore_rsv_on_unmap=
(struct vm_area_struct *vma
>  #endif
>  int folio_unmap_invalidate(struct address_space *mapping, struct folio *=
folio,
>  			   gfp_t gfp);
> +void folio_mark_dropbehind(struct folio *folio);
> =20
>  void page_cache_ra_order(struct readahead_control *, struct file_ra_stat=
e *);
>  void force_page_cache_ra(struct readahead_control *, unsigned long nr);
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 5939f781fc5402..13f4408f068d5e 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -2654,6 +2654,29 @@ void folio_account_cleaned(struct folio *folio, st=
ruct bdi_writeback *wb)
>  	task_io_account_cancelled_write(nr * PAGE_SIZE);
>  }
> =20
> +/*
> + * Mark a locked page cache folio dropbehind, and account it in
> + * WB_DONTCACHE_DIRTY if it is dirty.
> + */
> +void folio_mark_dropbehind(struct folio *folio)
> +{
> +	struct address_space *mapping =3D folio->mapping;
> +	struct inode *inode =3D mapping->host;
> +	struct wb_lock_cookie cookie =3D {};
> +	struct bdi_writeback *wb;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	if (folio_test_dropbehind(folio))
> +		return;
> +
> +	wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> +	folio_set_dropbehind(folio);
> +	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
> +		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
> +	unlocked_inode_to_wb_end(inode, &cookie);
> +}
> +
>  /*
>   * Mark the folio dirty, and set it dirty in the page cache.
>   *

I like this idea. I think that the only reason we don't mark these
dropbehind today is=C2=A0because all of the DONTCACHE code was added more
recently than the posix_fadvise() handling, and no one thought to do it
until now.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
