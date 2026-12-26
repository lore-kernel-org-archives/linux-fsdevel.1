Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249294;
	b=iAL4u6sa4mAmfyB2rUFbeQ907M6t4TqiX/Zskw4cebh2Ho1NKkKxALuEY7GXMSMZW4iu
	 evtY0iINDoMeo+1v+yp9/weFc4r55aSAH1rmS8VGN1VV+RoCZy2sFTwKl1TVlYFZJ4usX
	 OubLEgPKehYVU08xkkMlWmotAoBdhFvjzBSYo42VA3UTIy1mjQXx/oHzP+8zCsWnXl7dg
	 G/JyhxZJKBMBbXT+MUN+hB/0nE+ythe2GZhlE3BtPS+aGg8F8uLZxSuG/Q+2SKlWe0FQF
	 3AMfYNNGaUGZdy5Dxg4nAbcubVx7qobxgydoUpLcdO3qr4DYyB8BA40Up/zGcegSBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249294;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3Bh2uAROxvO8VIXZ0x9hsnmGfm2EHiWkt30L9SZFpWQ=;
	b=FA3SttpD8l/H4e200kRr1RTQDDtjeoBnJ4t39fr4vj79Tk8BwR9IBE17pa5y7OjdEWc+
	 H5jCdVDaOzAEkW1yF4gKex+iH88nx3zDupyoli3vYrTG28WrTYnAf4fTAapkTKBGvngM7
	 Xj5zKS5kT/K2+yw9USYa+jgBpUgf7kab3FFbjM7jXGew9eyNR6+f/egJUSJMfzOuqsyXG
	 JMnzQ+J5iFJYsJaIfninzeo7NoiWasK5seLuvb3Tk+bn4n7RCNnLKHSMTaLtwDTZQY/D/
	 IEMQpSj8p3w5BoRZoMjw0BcMocxODLMyB8y5xVUPMH6N0uSDwKs3zwCX1xiqtT9b2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvsihFMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819EF606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 01:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvsihFMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6997C1F000D9;
	Sat, 26 Dec 2026 01:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249294;
	bh=3Bh2uAROxvO8VIXZ0x9hsnmGfm2EHiWkt30L9SZFpWQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvsihFMhJ/HXrPIQ+CzEeMbKP/+4XysiscQcTg2FDqPNchoi9qsMBPAq4h920Bp1X
	 Z6f8Ma5pYSrd4WGccSazEvd31X3SCbsnogHImU+YLiSNXuwBujACX5v/ptvu/vtM10
	 hw2Gb/TdmiN5CvOPATwFrvEOMuBYuMyx9v7+bqbzf+C4Ou9aYbIw0FFD/f8awufSwd
	 IPlCWeg29TVj8Zo5YC6cDPLjH5lex2XiIBnaxDOycMdqcLxqwLolZQVp1YBquuucFw
	 FZuQWCee0Ac8hMDPElNHDYaCEPAC8Tlg6F51NF+9FLPhTHgFNNkV5skZ+xJYV3lo84
	 kEnQREjrYArcw==
Date: Sat, 26 Dec 2026 02:41:28 +0100
From: Gao Xiang <xiang@kernel.org>
To: Peng Hao <flyingpenghao@gmail.com>
Cc: xiang@kernel.org, chao@kernel.org, hongbohbli@tencent.com,
	linux-erofs@lists.ozlabs.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] erofs: support DAX for FLAT_INLINE inodes except the
 inline tail
Message-ID: <ay8bSJtXMj0sMXvS@MacBookPro.fritz.box>
Mail-Followup-To: Peng Hao <flyingpenghao@gmail.com>, xiang@kernel.org,
	chao@kernel.org, hongbohbli@tencent.com,
	linux-erofs@lists.ozlabs.org, linux-fsdevel@vger.kernel.org
References: <20261225024347.10973-1-flyingpeng@tencent.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261225024347.10973-1-flyingpeng@tencent.com>

Hi Hao,

On Fri, Dec 25, 2026 at 10:43:47AM +0800, Peng Hao wrote:
> mkfs.erofs without -E noinline_data packs the last partial block of every
> file (up to 4032 bytes) inline into the inode's metadata block, so over
> 98% of files in a typical image are EROFS_INODE_FLAT_INLINE.  Currently
> only FLAT_PLAIN/CHUNK_BASED inodes get S_DAX, so flipping an existing
> image to virtio-pmem + dax=always only accelerates the remaining ~2%.
> 
> All full data blocks of a FLAT_INLINE inode are stored in plain data
> blocks just like FLAT_PLAIN; only the tail block (< blocksize, at a page
> boundary since DAX requires blkszbits == PAGE_SHIFT) lives in metadata
> and cannot be mapped directly.

Thanks for the patch.

Yes, in principle, this is both possible and useful. Honestly, I've been
planning this feature for a while (see also my comment in this thread:)
https://github.com/gvisor/gvisor/pull/17772#issuecomment-6991215116

However, the issue is that the changes aren't simple enough to be
contained entirely within the EROFS codebase.

> 
> Enable S_DAX for FLAT_INLINE inodes that have at least one full data
> block, keep everything below the tail on the DAX path and handle the
> tail page separately:
> 
>  - erofs_iomap_begin(): never hand an EROFS_MAP_META (IOMAP_INLINE)
>    extent to the DAX path.
> 
>  - erofs_file_read_iter(): DAX-read up to the tail offset and copy the
>    inline tail straight from the metadata block (erofs_dax_read_inline()),
>    so read(), O_DIRECT and splice never instantiate page cache for it.
> 
>  - erofs_dax_huge_fault(): a PTE fault on the tail page maps a single
>    page cache folio via erofs_dax_tail_fault().  filemap_fault() must
>    not be used here: its mmap readahead (backward read-around, or 2 MiB
>    aligned under VM_HUGEPAGE) would insert folios at indices < tail and
>    collide with the DAX entries in i_pages, and page_cache_ra_unbounded()
>    does not skip DAX value entries.  PMD/PUD faults that overlap the tail
>    return VM_FAULT_FALLBACK; a PTE fault never does, as VM_FAULT_FALLBACK
>    is part of VM_FAULT_ERROR and would hit BUG() in mm_fault_error().
> 
>  - Inodes of other layouts keep the plain dax_iomap_rw()/dax_iomap_fault()
>    paths, and DAX inodes no longer get large folio support so that the
>    tail page is always a single order-0 folio.
> 
>  - erofs_evict_inode(): truncate the tail page before
>    dax_break_layout_final(), which only expects DAX entries in i_pages.
> 
> A file of at most one block stays entirely in the page cache (no S_DAX).

The main problem is that this approach is somewhat unclean and maybe
buggy to handle DAX page fault directly within EROFS itself.

I think what we should do are

 1) Improve fs/dax.c so that we could insert a non-DAX page/folio (and
    possibly not page cache) to the DAX mapping for tail inline mmap
    usage (but it may be necessary for buffer I/Os);

 2) adapt iomap and EROFS to use fs/dax.c new APIs.

> 
> Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> ---

...

> @@ -468,9 +530,58 @@ const struct address_space_operations erofs_aops = {
>  };
>  
>  #ifdef CONFIG_FS_DAX
> +/*
> + * Fault only the single inline tail page without invoking filemap_fault().
> + * filemap_fault() runs mmap readahead (including backward read-around and
> + * VM_HUGEPAGE 2 MiB alignment), which would insert page cache folios into
> + * indices < tail in i_mapping->i_pages, clobbering existing DAX entries or
> + * causing SIGBUS on subsequent DAX faults.
> + */
> +static vm_fault_t erofs_dax_tail_fault(struct vm_fault *vmf)
> +{
> +	struct file *file = vmf->vma->vm_file;
> +	struct address_space *mapping = file->f_mapping;
> +	struct inode *inode = mapping->host;
> +	pgoff_t index = vmf->pgoff;
> +	struct folio *folio;
> +
> +	if (unlikely(index >= DIV_ROUND_UP(i_size_read(inode), PAGE_SIZE)))
> +		return VM_FAULT_SIGBUS;
> +
> +retry:
> +	filemap_invalidate_lock_shared(mapping);
> +	folio = read_mapping_folio(mapping, index, file);

e.g. barely use this for DAX mapping is buggy if I remember correctly:
it's only for page cache; mixing them is not allowed.

Thanks,
Gao Xiang
