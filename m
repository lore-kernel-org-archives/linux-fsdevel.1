Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888908;
	b=KC/WgxcvKDGmRn1ikLiiCKVb7ke9aLogkuMRwcJjhhfh3790tcqvVQQ/Zr64gL+1A1/V
	 cSQNdibSApvIfxZOhERYcmdHZvbePEiCRc7+XTNYine/OCp3K3pLxOY/dVc9969IAh+W6
	 x9L5liZJw4vmkkTOm+wl0WO1LA9kdtYE1vTbbsGVT6qRJ5wZQaY8tYiX5jny4GcrS481M
	 T00Vv3TZJq5XhZKWKhrx0TDhCBOASGBDOKgyU/sPATOekBAp8/YkN0p9D017w3HjCozn/
	 xj0TjrUKClRmYZpUgCUjQiD062nwaFSXeCHCc4EkaPZg2zNy0xbOZeZcnO3UcP+lGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ReJFWY7pfy4CJ76ZEoB93oJ3ZEizxI9A1j1L61khfCA=;
	b=eGnyRwmRfB7+r8b8EGZUMDf0hjy748XB0syCbakyqnMePuX/z1V98Ux3mgmM2llTmZHQ
	 6fRiiWHA+PLEaSa3jZysWooKEU9voGWA7+wtGRixm2cErn9s/qNC1hbp2XJUYEUhtfbUF
	 5t9v0h/1zHfbrHGwjnRV0SMI4NOU8bN8RkHaC0cnq7Tsf+4tztFWu6hSmGlwZRwNkFY4K
	 KIofHYmx/GQHPTJ8d3Fk8+XdcxUsQE0S+1jPe+TclmwxW01Yoh22v7Ith3dAgWeO2YFzZ
	 KGK2TnxFEQy9ScUjkKwAJX74+6Z/OuMqlQ6qZEfvEj+J4LYf4AcXyR4IX9DAgc6O58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kj4opJIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1947B606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 07:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kj4opJIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0010A1F0092B;
	Thu, 10 Dec 2026 07:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888907;
	bh=ReJFWY7pfy4CJ76ZEoB93oJ3ZEizxI9A1j1L61khfCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kj4opJIBpFpsDizNkE3kwnFgkFwkcCaGE4dJiuq7CTMmcZGNYizvxacd9GifilEQa
	 MxgcX1gYcIDK4O/pUU15otfMmbhpdGLXFU5Tqc75FhFE0617CHgAWoAwrDJa139W9Y
	 S7ei246Lfr1nLybKLPD5Qt+Gs0jG/dHSgEhpUTSo+u/PRD0sMU1iZD+bDhROfixLU7
	 7jyTGY9iHlkA5gXH+9mxLGwIZrBcRjHIE/sBvm2hzkCdl+AS+xOGhu1OQPE8IevkYT
	 7Qw+zX1O8CfgU0CaijGeE7GhPtpmTXjz65+5Ur20i83lTdNRuK8EE/U49IXO2YceTW
	 uGVLaka6pRVuw==
Date: Thu, 10 Dec 2026 08:48:23 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261210-salamander-bungalow-lachen-e337fe72b255@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
 <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
 <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
 <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
 <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
 <gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org>
 <20261210-fundort-erstmal-extrem-7f9cd166efdd@brauner>
 <CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="t3wu6dw2nonfns43"
Content-Disposition: inline
In-Reply-To: <CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com>


--t3wu6dw2nonfns43
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Wed, Dec 09, 2026 at 04:04:45PM -0800, Linus Torvalds wrote:
> On Wed, 9 Dec 2026 at 15:32, Christian Brauner <brauner@kernel.org> wrote:
> >
> > Crying a little for that fmode bit tbh.
> 
> Yeah, I agree, it may be too ugly to be worth it.
> 
> That 'struct file' is completely packed and exactly three cachelines
> on 64-bit kernels, though.

So, I shrunk struct file massively over the years and I actually have
another series that shrinks it very very bigly that I haven't cleaned up
yet. Right now it's 176 bytes in total so I have spare room that I'm
defending quite heavily against special-purpose non-core VFS creep.

With the series I'm sitting on it's down to 160 bytes. But in both
kernels - today and especially after my change lands - we have the
ability to add a new "fmode" member. I have been thinking about this
actually for a bit but didn't pull the trigger. So might just be a good
time as any to try and do this.

Just appending the _not cleaned up_ draft to shrink struct file further
I have been sitting on for a long time.

> What ext4 does is to have a EXT4_HTREE_EOF_64BIT magic value, which is
> pretty clean.
> 
> btrfs actually seems to do something very similar, just using LLONG_MAX.
> 
> And both of those have some crazy 32-bit thing going on too.
> 
> We _could_ just move that logic into the vfs layer.
> 
> But it would be a bigger change, and it would affect every filesystem
> that buys into that model - and it would require that filesystems that
> don't buy into it don't use that magic value for something else.
> 
> It might be worth it, though.
> 
> Because yes, that fmode bit is ugly (the VM side already does play
> games with FMODE_RANDOM and FMODE_NOREUSE, so it's not like this would
> be the first "play games with fmode on an opened file)
> 
>              Linus
> 

-- 

--t3wu6dw2nonfns43
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment;
	filename="0001-mm-shrink-struct-file_ra_state-to-24-bytes.patch"

From 5fc59995926bf93fec28640d094fd6132904fd77 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 6 Nov 2026 11:43:28 +0100
Subject: [PATCH 1/4] mm: shrink struct file_ra_state to 24 bytes

struct file_ra_state is 32 bytes and sits in the union of struct file
with f_task_work, f_llist and f_freeptr, which need 16. So the readahead
state is what sets the size of that union.

Two of its fields are wider than what the code does with them:

- prev_pos holds the byte position the last read ended at but the only
  readers, page_cache_sync_ra() and the "same folio as the last read"
  test in filemap_read(), only ever look at the page it is in. Store the
  page index of the last byte read in 32 bits instead and compare modulo
  2^32. A false match needs two requests exactly 16 TiB (with 4k pages)
  apart, in which case we start a readahead window one request earlier
  than today.

- size and async_size are page counts bounded by the readahead window,
  which is bdi->ra_pages or bdi->io_pages for an oversized request.
  Make them 16 bits and clamp the window in ractl_max_pages() to 65535
  pages, 256 MiB with 4k pages. readahead_expand() and the mmap
  read-around are the two other writers and get the same clamp.

That makes it 24 bytes: start, prev_index, ra_pages and the four 16-bit
fields. The readahead tracepoints print prev_index instead of prev_pos.

While at it, drop the prev_pos store in shmem_file_splice_read(). tmpfs
has no readahead and nothing ever read it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/dir.c                    |  2 +-
 fs/ntfs3/fsntfs.c                |  2 +-
 include/linux/fs.h               | 13 +++++++++----
 include/trace/events/readahead.h |  8 ++++----
 mm/filemap.c                     | 27 ++++++++++++++++-----------
 mm/readahead.c                   | 18 +++++++++++-------
 mm/shmem.c                       |  1 -
 7 files changed, 42 insertions(+), 29 deletions(-)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 8d7b81e6948e..674e632da9d2 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -201,7 +201,7 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 					sb->s_bdev->bd_mapping,
 					&file->f_ra, file, index,
 					1 << EXT4_SB(sb)->s_min_folio_order);
-			file->f_ra.prev_pos = (loff_t)index << PAGE_SHIFT;
+			file->f_ra.prev_index = index;
 			bh = ext4_bread(NULL, inode, map.m_lblk, 0);
 			if (IS_ERR(bh)) {
 				err = PTR_ERR(bh);
diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b55311ccd229..505618c81bc2 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -1245,7 +1245,7 @@ int ntfs_read_run_nb_ra(struct ntfs_sb_info *sbi, const struct runs_tree *run,
 			if (!ra_has_index(ra, index)) {
 				page_cache_sync_readahead(mapping, ra, NULL,
 							  index, 1);
-				ra->prev_pos = (loff_t)index << PAGE_SHIFT;
+				ra->prev_index = index;
 			}
 		}
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 99caef43ff3c..5277331d2bae 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1202,19 +1202,24 @@ struct fown_struct {
  * @ra_pages: Maximum size of a readahead request, copied from the bdi.
  * @order: Preferred folio order used for most recent readahead.
  * @mmap_miss: How many mmap accesses missed in the page cache.
- * @prev_pos: The last byte in the most recent read request.
+ * @prev_index: The page the last byte of the most recent read request was
+ *      in, truncated to 32 bits; only ever compared to another page index
+ *      modulo 2^32, see page_cache_sync_ra() and filemap_read().
  *
  * When this structure is passed to ->readahead(), the "most recent"
  * readahead means the current readahead.
+ *
+ * @size and @async_size are page counts and cap a readahead window at
+ * U16_MAX pages; ractl_max_pages() clamps the window to that.
  */
 struct file_ra_state {
 	pgoff_t start;
-	unsigned int size;
-	unsigned int async_size;
+	unsigned int prev_index;
 	unsigned int ra_pages;
+	unsigned short size;
+	unsigned short async_size;
 	unsigned short order;
 	unsigned short mmap_miss;
-	loff_t prev_pos;
 };
 
 /*
diff --git a/include/trace/events/readahead.h b/include/trace/events/readahead.h
index 087f171e2b02..21257d2a4de0 100644
--- a/include/trace/events/readahead.h
+++ b/include/trace/events/readahead.h
@@ -81,7 +81,6 @@ DECLARE_EVENT_CLASS(page_cache_ra_op,
 
 	TP_STRUCT__entry(
 		__field(u64, i_ino)
-		__field(loff_t, prev_pos)
 		__field(pgoff_t, index)
 		__field(unsigned long, req_count)
 		__field(dev_t, s_dev)
@@ -90,6 +89,7 @@ DECLARE_EVENT_CLASS(page_cache_ra_op,
 		__field(unsigned int, async_size)
 		__field(unsigned int, ra_pages)
 		__field(unsigned int, mmap_miss)
+		__field(unsigned int, prev_index)
 	),
 
 	TP_fast_assign(
@@ -101,16 +101,16 @@ DECLARE_EVENT_CLASS(page_cache_ra_op,
 		__entry->async_size = ra->async_size;
 		__entry->ra_pages = ra->ra_pages;
 		__entry->mmap_miss = ra->mmap_miss;
-		__entry->prev_pos = ra->prev_pos;
+		__entry->prev_index = ra->prev_index;
 		__entry->req_count = req_count;
 	),
 
 	TP_printk(
-		"dev=%d:%d ino=%llx index=%lu req_count=%lu order=%u size=%u async_size=%u ra_pages=%u mmap_miss=%u prev_pos=%lld",
+		"dev=%d:%d ino=%llx index=%lu req_count=%lu order=%u size=%u async_size=%u ra_pages=%u mmap_miss=%u prev_index=%u",
 		MAJOR(__entry->s_dev), MINOR(__entry->s_dev), __entry->i_ino,
 		__entry->index, __entry->req_count, __entry->order,
 		__entry->size, __entry->async_size, __entry->ra_pages,
-		__entry->mmap_miss, __entry->prev_pos
+		__entry->mmap_miss, __entry->prev_index
 	)
 );
 
diff --git a/mm/filemap.c b/mm/filemap.c
index b74bc1e5015c..c8311a18b8a4 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2813,7 +2813,7 @@ ssize_t filemap_read(struct kiocb *iocb, struct iov_iter *iter,
 	int i, error = 0;
 	bool writably_mapped;
 	loff_t isize, end_offset;
-	loff_t last_pos = ra->prev_pos;
+	unsigned int prev_index = ra->prev_index;
 
 	if (unlikely(iocb->ki_pos < 0))
 		return -EINVAL;
@@ -2864,10 +2864,11 @@ ssize_t filemap_read(struct kiocb *iocb, struct iov_iter *iter,
 
 		/*
 		 * When a read accesses the same folio several times, only
-		 * mark it as accessed the first time.
+		 * mark it as accessed the first time. prev_index is the page
+		 * the last byte read was in, truncated to 32 bits.
 		 */
-		if (!pos_same_folio(iocb->ki_pos, last_pos - 1,
-				    fbatch.folios[0]))
+		if ((u32)(iocb->ki_pos >> PAGE_SHIFT) >> folio_order(fbatch.folios[0]) !=
+		    prev_index >> folio_order(fbatch.folios[0]))
 			folio_mark_accessed(fbatch.folios[0]);
 
 		for (i = 0; i < folio_batch_count(&fbatch); i++) {
@@ -2894,7 +2895,8 @@ ssize_t filemap_read(struct kiocb *iocb, struct iov_iter *iter,
 
 			already_read += copied;
 			iocb->ki_pos += copied;
-			last_pos = iocb->ki_pos;
+			if (copied)
+				prev_index = (iocb->ki_pos - 1) >> PAGE_SHIFT;
 
 			if (copied < bytes) {
 				error = -EFAULT;
@@ -2912,7 +2914,7 @@ ssize_t filemap_read(struct kiocb *iocb, struct iov_iter *iter,
 	} while (iov_iter_count(iter) && iocb->ki_pos < isize && !error);
 
 	file_accessed(filp);
-	ra->prev_pos = last_pos;
+	ra->prev_index = prev_index;
 	return already_read ? already_read : error;
 }
 EXPORT_SYMBOL_GPL(filemap_read);
@@ -3164,7 +3166,7 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 			len -= n;
 			total_spliced += n;
 			*ppos += n;
-			in->f_ra.prev_pos = *ppos;
+			in->f_ra.prev_index = (*ppos - 1) >> PAGE_SHIFT;
 			if (pipe_is_full(pipe))
 				goto out;
 		}
@@ -3354,6 +3356,7 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 	vm_flags_t vm_flags = vmf->vma->vm_flags;
 	bool force_thp_readahead = false;
 	unsigned int thp_order = 0;
+	unsigned long ra_pages;
 	unsigned short mmap_miss;
 
 	/* Use the readahead code, even if readahead is disabled */
@@ -3422,6 +3425,8 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 		return fpin;
 	}
 
+	/* the window fields of struct file_ra_state are 16 bits */
+	ra_pages = min_t(unsigned long, ra->ra_pages, U16_MAX);
 	if (vm_flags & VM_EXEC) {
 		/*
 		 * Allow arch to request a preferred minimum folio order for
@@ -3442,7 +3447,7 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 		ra->order = exec_folio_order();
 		ra->start = round_down(vmf->pgoff, 1UL << ra->order);
 		ra->start = max(ra->start, start);
-		ra_end = round_up(ra->start + ra->ra_pages, 1UL << ra->order);
+		ra_end = round_up(ra->start + ra_pages, 1UL << ra->order);
 		ra_end = min(ra_end, end);
 		ra->size = ra_end - ra->start;
 		ra->async_size = 0;
@@ -3450,9 +3455,9 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 		/*
 		 * mmap read-around
 		 */
-		ra->start = max_t(long, 0, vmf->pgoff - ra->ra_pages / 2);
-		ra->size = ra->ra_pages;
-		ra->async_size = ra->ra_pages / 4;
+		ra->start = max_t(long, 0, vmf->pgoff - ra_pages / 2);
+		ra->size = ra_pages;
+		ra->async_size = ra_pages / 4;
 		ra->order = 0;
 	}
 
diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287..1d72ba06b373 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -142,7 +142,7 @@ void
 file_ra_state_init(struct file_ra_state *ra, struct address_space *mapping)
 {
 	ra->ra_pages = inode_to_bdi(mapping->host)->ra_pages;
-	ra->prev_pos = -1;
+	ra->prev_index = UINT_MAX;
 }
 EXPORT_SYMBOL_GPL(file_ra_state_init);
 
@@ -441,7 +441,7 @@ static unsigned long get_next_ra_size(struct file_ra_state *ra,
  * indicator. The flag won't be set on already cached pages, to avoid the
  * readahead-for-nothing fuss, saving pointless page cache lookups.
  *
- * prev_pos tracks the last visited byte in the _previous_ read request.
+ * prev_index tracks the last visited page of the _previous_ read request.
  * It should be maintained by the caller, and will be used for detecting
  * small random reads. Note that the readahead algorithm checks loosely
  * for sequential patterns. Hence interleaved reads might be served as
@@ -571,7 +571,8 @@ static unsigned long ractl_max_pages(struct readahead_control *ractl,
 	 */
 	if (req_size > max_pages && bdi->io_pages > max_pages)
 		max_pages = min(req_size, bdi->io_pages);
-	return max_pages;
+	/* the window fields of struct file_ra_state are 16 bits */
+	return min_t(unsigned long, max_pages, U16_MAX);
 }
 
 void page_cache_sync_ra(struct readahead_control *ractl,
@@ -581,7 +582,7 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 	bool do_forced_ra = ractl->file && (ractl->file->f_mode & FMODE_RANDOM);
 	struct file_ra_state *ra = ractl->ra;
 	unsigned long max_pages, contig_count;
-	pgoff_t prev_index, miss;
+	pgoff_t miss;
 
 	trace_page_cache_sync_ra(ractl->mapping->host, index, ra, req_count);
 	/*
@@ -604,13 +605,15 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 	}
 
 	max_pages = ractl_max_pages(ractl, req_count);
-	prev_index = (unsigned long long)ra->prev_pos >> PAGE_SHIFT;
 	/*
 	 * A start of file, oversized read, or sequential cache miss:
 	 * trivial case: (index - prev_index) == 1
 	 * unaligned reads: (index - prev_index) == 0
+	 * prev_index is the 32-bit page index of the last byte read, so
+	 * compare modulo 2^32.
 	 */
-	if (!index || req_count > max_pages || index - prev_index <= 1UL) {
+	if (!index || req_count > max_pages ||
+	    (u32)(index - ra->prev_index) <= 1U) {
 		ra->start = index;
 		ra->size = get_init_ra_size(req_count, max_pages);
 		ra->async_size = ra->size > req_count ? ra->size - req_count :
@@ -852,7 +855,8 @@ void readahead_expand(struct readahead_control *ractl,
 			psi_memstall_enter(&ractl->_pflags);
 		}
 		ractl->_nr_pages += min_nrpages;
-		if (ra) {
+		/* both move together, so the readahead marker stays put */
+		if (ra && ra->size <= U16_MAX - min_nrpages) {
 			ra->size += min_nrpages;
 			ra->async_size += min_nrpages;
 		}
diff --git a/mm/shmem.c b/mm/shmem.c
index af21a89abb0f..b6082a6e1503 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3787,7 +3787,6 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 		len -= n;
 		total_spliced += n;
 		*ppos += n;
-		in->f_ra.prev_pos = *ppos;
 		if (pipe_is_full(pipe))
 			break;
 
-- 
2.53.0


--t3wu6dw2nonfns43
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment;
	filename="0002-fs-fix-the-cacheline-comments-in-struct-file.patch"

From 2457e8d2612b2baa027760d694e035ab5ee5a192 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 6 Nov 2026 16:14:04 +0100
Subject: [PATCH 2/4] fs: fix the cacheline comments in struct file

Since commit 25500ba7e77c ("locking/mutex: Remove the list_head from
struct mutex") struct mutex is 24 bytes and f_pos_lock with it, so the
second cacheline ends after f_sb_err and f_ep starts the third, which
now ends 24 bytes short of the slab object with the readahead state at
24 bytes. Say so.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/fs.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5277331d2bae..74809c943eba 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1285,9 +1285,9 @@ struct file {
 #ifdef CONFIG_SECURITY
 	void				*f_security;
 #endif
-	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	/* --- cacheline 2 boundary (128 bytes) --- */
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
@@ -1298,7 +1298,7 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
-	/* --- cacheline 3 boundary (192 bytes) --- */
+	/* 24 bytes free; the slab object is 192 bytes */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
 
-- 
2.53.0


--t3wu6dw2nonfns43
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment;
	filename="0003-fs-move-f_owner-f_ep-and-the-LSM-blob-behind-one-poi.patch"

From b7b3ec285375f331ea4891cf89b358dd8e004f88 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 6 Nov 2026 17:41:26 +0100
Subject: [PATCH 3/4] fs: move f_owner, f_ep and the LSM blob behind one
 pointer

Three pointers in struct file are NULL for most files most of the time:
f_owner is allocated when someone asks for SIGIO, f_ep when the file
sits in an epoll set and f_security points to the LSM blob which only
exists when an LSM keeps per-file state.

So fold them into one struct file_ext that is allocated on demand and
freed with the file. The LSM blob becomes the tail of that object so
that on systems with SELinux, AppArmor, Smack or Landlock loaded nothing
changes about the number of allocations per open: the lsm_file_cache
allocation simply grows by two pointers and is done in init_file().
Without such an LSM the object only exists for files that are watched
by epoll or have an owner, which is what epitems_head and fown_struct
are today. Like lsm_file_cache the new cache isn't accounted to the
memcg.

That frees 16 bytes and takes struct file from 168 to 160 bytes. Every
member stays on the cacheline it has today: f_ext takes f_owner's slot
on the first line, the readahead state moves up to where f_ep was and
the 8 bytes of f_security on the second line stay free, so that f_pos
keeps the line of its lock and the readahead state a line of its own.
Note that packing the struct to 152 bytes instead, with the readahead
state next to f_pos_lock and f_pos next to f_ref, measured 12 to 23%
slower on lseek() and 3 to 17% slower on read() over a descriptor
shared by many tasks, with the extra instructions spent spinning on the
lock. The slab object is still 192 bytes, so this is headroom, not
memory. On a system with an LSM that keeps per-file state a file now
costs 16 bytes more, the blob allocation grows by the two pointers,
until struct file gets below 128 bytes.

The cost is one more dependent load for the epoll and fasync paths and
for the LSM hooks that look at the blob. eventpoll_release() in __fput()
now tests f_ext before the epoll list. Measured on a 64-vcpu guest with
SELinux active (fdbench, instructions and cycles per operation via
perf): one or two instructions per read() and write() for the LSM
hook, 15 per open and close, 25 per epoll_ctl ADD and DEL pair, one per
io_uring request, and no change in cycles that the run-to-run band of
about 1% resolves. Without an LSM the epoll path pays the same
instructions and the first epoll_ctl(ADD) on a file allocates its ext.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/eventpoll.c                    | 51 +++++++++++++++-----------
 fs/fcntl.c                        | 10 ++++--
 fs/file_table.c                   | 46 +++++++++++++++++++++---
 include/linux/eventpoll.h         |  4 +--
 include/linux/fs.h                | 60 ++++++++++++++++++++++++-------
 include/linux/security.h          |  6 ++++
 security/apparmor/include/file.h  |  2 +-
 security/landlock/fs.h            |  6 ++--
 security/lsm.h                    |  1 -
 security/lsm_init.c               |  4 ---
 security/security.c               | 41 ++++++---------------
 security/selinux/include/objsec.h |  2 +-
 security/smack/smack.h            |  2 +-
 security/smack/smack_lsm.c        |  2 +-
 14 files changed, 152 insertions(+), 85 deletions(-)

diff --git a/fs/eventpoll.c b/fs/eventpoll.c
index 7a32c70bf2ad..1548ba771119 100644
--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -70,7 +70,7 @@
  *     > ep->mtx     (per-eventpoll; sleepable; serializes most ops)
  *       > ep->lock  (per-eventpoll; IRQ-safe spinlock)
  *
- *   file->f_lock    (per-file; NOT IRQ-safe; guards f_ep hlist ops;
+ *   file->f_lock    (per-file; NOT IRQ-safe; guards f_ext->ep hlist ops;
  *                    nested inside ep->mtx, outside ep->lock)
  *
  * Rationale:
@@ -168,20 +168,20 @@
  *
  * Coordination:
  *   A and C exclude each other via the watched file's refcount.
- *   A pins the file with epi_fget() before touching file->f_ep or
+ *   A pins the file with epi_fget() before touching file->f_ext->ep or
  *   file->f_lock; if the pin fails, __fput() is in flight and C
  *   will clean this epi up. See the epi_fget() block comment.
  *   A and B both hold ep->mtx serially. B walks the rbtree with
  *   rb_next() captured before ep_remove() erases the current node.
  *   B and C both take ep->mtx; the loser sees fewer entries or an
- *   empty file->f_ep.
+ *   empty file->f_ext->ep.
  *
  * Within every path the internal order is strict:
  *   ep_unregister_pollwait()  - drain pwqlist; synchronizes with any
  *                                in-flight ep_poll_callback via the
  *                                watched wait-queue head's lock.
  *   ep_remove_file()          - hlist_del_rcu of epi->fllink and,
- *                                if last watcher, clear file->f_ep,
+ *                                if last watcher, clear file->f_ext->ep,
  *                                under file->f_lock.
  *   ep_remove_epi()           - rb_erase, rdllist unlink (ep->lock),
  *                                wakeup_source_unregister,
@@ -456,8 +456,8 @@ static struct kmem_cache *epi_cache __ro_after_init;
 static struct kmem_cache *pwq_cache __ro_after_init;
 
 /*
- * Wrapper anchor for file->f_ep when the watched file is not itself an
- * eventpoll; for the epoll-watches-epoll case, file->f_ep points at
+ * Wrapper anchor for file->f_ext->ep when the watched file is not itself an
+ * eventpoll; for the epoll-watches-epoll case, file->f_ext->ep points at
  * &watched_ep->refs directly. The ->next field threads
  * ctx->tfile_check_list during one EPOLL_CTL_ADD path check. The ->file
  * field holds a reference to the associated file while the head is on
@@ -481,7 +481,7 @@ static void list_file(struct file *file, struct ep_ctl_ctx *ctx)
 {
 	struct epitems_head *head;
 
-	head = container_of(file->f_ep, struct epitems_head, epitems);
+	head = container_of(file_ep(file), struct epitems_head, epitems);
 	if (!head->next) {
 		/*
 		 * The caller owns a reference to @file or holds the ep->mtx for the
@@ -1075,7 +1075,7 @@ static void ep_free(struct eventpoll *ep)
  * A successful file_ref_get() additionally blocks __fput() from
  * starting on this file: once the refcount has reached zero it cannot
  * come back. ep_remove() relies on that to touch file->f_lock and
- * file->f_ep without racing eventpoll_release_file() (see commit
+ * file->f_ext->ep without racing eventpoll_release_file() (see commit
  * a6dc643c6931). A NULL return means __fput() is already in flight;
  * the caller must bail without touching the file, and
  * eventpoll_release_file() will clean the epi up from its side.
@@ -1102,16 +1102,16 @@ static void ep_remove_file(struct eventpoll *ep, struct epitem *epi,
 	lockdep_assert_held(&ep->mtx);
 
 	spin_lock(&file->f_lock);
-	head = file->f_ep;
+	head = file->f_ext->ep;
 	if (hlist_is_singular_node(&epi->fllink, head)) {
 		/*
 		 * Last watcher: publish NULL so the eventpoll_release()
 		 * fastpath in include/linux/eventpoll.h can skip the slow
-		 * path on a future __fput(). Safe because every f_ep writer
+		 * path on a future __fput(). Safe because every f_ext->ep writer
 		 * either holds a pin on @file via epi_fget() or is __fput()
 		 * itself -- see the comment in eventpoll_release().
 		 */
-		WRITE_ONCE(file->f_ep, NULL);
+		WRITE_ONCE(file->f_ext->ep, NULL);
 		if (!is_file_epoll(file)) {
 			struct epitems_head *v;
 			v = container_of(head, struct epitems_head, epitems);
@@ -1201,7 +1201,7 @@ static void ep_drain_pollwaits(struct eventpoll *ep)
 /*
  * Pass 2 of ep_clear_and_put(): ep_remove() every epi. The per-epi
  * pwqlist is already empty (ep_drain_pollwaits ran), but the rest of
- * ep_remove() still runs: epi_fget() pin, f_ep clear under f_lock,
+ * ep_remove() still runs: epi_fget() pin, f_ext->ep clear under f_lock,
  * rbtree erase, rdllist unlink, kfree_rcu(epi). rb_next() is captured
  * before each erase so the iteration is stable.
  *
@@ -1396,6 +1396,7 @@ static const struct file_operations eventpoll_fops = {
  */
 void eventpoll_release_file(struct file *file)
 {
+	struct hlist_head *head;
 	struct eventpoll *ep;
 	struct epitem *epi;
 
@@ -1407,8 +1408,9 @@ void eventpoll_release_file(struct file *file)
 	 */
 again:
 	spin_lock(&file->f_lock);
-	if (file->f_ep && file->f_ep->first) {
-		epi = hlist_entry(file->f_ep->first, struct epitem, fllink);
+	head = file_ep(file);
+	if (head && head->first) {
+		epi = hlist_entry(head->first, struct epitem, fllink);
 		spin_unlock(&file->f_lock);
 
 		/*
@@ -1779,13 +1781,20 @@ static int ep_attach_file(struct file *file, struct epitem *epi)
 	struct epitems_head *to_free = NULL;
 	struct hlist_head *head = NULL;
 	struct eventpoll *ep = NULL;
+	struct file_ext *ext;
+	int ret;
+
+	ret = file_ext_alloc(file);
+	if (ret)
+		return ret;
+	ext = file->f_ext;
 
 	if (is_file_epoll(file))
 		ep = file->private_data;
 
 	if (ep) {
 		head = &ep->refs;
-	} else if (!READ_ONCE(file->f_ep)) {
+	} else if (!READ_ONCE(ext->ep)) {
 allocate:
 		to_free = kmem_cache_zalloc(ephead_cache, GFP_KERNEL);
 		if (!to_free)
@@ -1793,16 +1802,16 @@ static int ep_attach_file(struct file *file, struct epitem *epi)
 		head = &to_free->epitems;
 	}
 	spin_lock(&file->f_lock);
-	if (!file->f_ep) {
+	if (!ext->ep) {
 		if (unlikely(!head)) {
 			spin_unlock(&file->f_lock);
 			goto allocate;
 		}
 		/* See eventpoll_release() for details. */
-		WRITE_ONCE(file->f_ep, head);
+		WRITE_ONCE(ext->ep, head);
 		to_free = NULL;
 	}
-	hlist_add_head_rcu(&epi->fllink, file->f_ep);
+	hlist_add_head_rcu(&epi->fllink, ext->ep);
 	spin_unlock(&file->f_lock);
 	free_ephead(to_free);
 	return 0;
@@ -1845,7 +1854,7 @@ static struct epitem *ep_alloc_epitem(struct eventpoll *ep,
 }
 
 /*
- * Install @epi into its target file's f_ep hlist and into @ep's rbtree,
+ * Install @epi into its target file's f_ext->ep hlist and into @ep's rbtree,
  * taking one additional reference on @ep for the lifetime of the item.
  *
  * If @tep is non-NULL, the target file is itself an eventpoll; we hold
@@ -2570,7 +2579,7 @@ static inline int epoll_mutex_lock(struct mutex *mutex, bool nonblock)
  *
  * Always takes ep->mtx. For EPOLL_CTL_ADD, additionally runs the
  * loop / path check under epnested_mutex when the topology can
- * change: @ep is already watched (epfile->f_ep non-NULL), @ep was
+ * change: @ep is already watched (file_ep(epfile) non-NULL), @ep was
  * recently loop-checked (ep->gen == loop_check_gen), or @tfile is
  * itself an eventpoll.
  *
@@ -2600,7 +2609,7 @@ static int ep_ctl_lock(struct ep_ctl_ctx *ctx, struct eventpoll *ep, int op,
 
 	if (op != EPOLL_CTL_ADD)
 		return 0;
-	if (!READ_ONCE(epfile->f_ep) && ep->gen != loop_check_gen &&
+	if (!file_ep(epfile) && ep->gen != loop_check_gen &&
 	    !is_file_epoll(tfile))
 		return 0;
 
diff --git a/fs/fcntl.c b/fs/fcntl.c
index 9b71bc9d71d1..11f4f3ad52d8 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -89,17 +89,23 @@ static int setfl(int fd, struct file * filp, unsigned int arg)
 }
 
 /*
- * Allocate an file->f_owner struct if it doesn't exist, handling racing
+ * Allocate the fown_struct of a file if it doesn't exist, handling racing
  * allocations correctly.
  */
 int file_f_owner_allocate(struct file *file)
 {
 	struct fown_struct *f_owner;
 
+	int ret;
+
 	f_owner = file_f_owner(file);
 	if (f_owner)
 		return 0;
 
+	ret = file_ext_alloc(file);
+	if (ret)
+		return ret;
+
 	f_owner = kzalloc_obj(struct fown_struct);
 	if (!f_owner)
 		return -ENOMEM;
@@ -107,7 +113,7 @@ int file_f_owner_allocate(struct file *file)
 	rwlock_init(&f_owner->lock);
 	f_owner->file = file;
 	/* If someone else raced us, drop our allocation. */
-	if (unlikely(cmpxchg(&file->f_owner, NULL, f_owner)))
+	if (unlikely(cmpxchg(&file->f_ext->owner, NULL, f_owner)))
 		kfree(f_owner);
 	return 0;
 }
diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f6ef4c..8e0685d6d756 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -44,6 +44,9 @@ static struct kmem_cache *__filp_cache __ro_after_init;
 #define filp_cache runtime_const_ptr(__filp_cache)
 static struct kmem_cache *__bfilp_cache __ro_after_init;
 #define bfilp_cache runtime_const_ptr(__bfilp_cache)
+static struct kmem_cache *file_ext_cache __ro_after_init;
+/* An LSM keeps per-file state: every file gets its f_ext at open. */
+static bool file_ext_at_open __ro_after_init;
 
 static struct percpu_counter nr_files __cacheline_aligned_in_smp;
 
@@ -95,6 +98,8 @@ static inline void backing_file_free(struct backing_file *ff)
 static inline void file_free(struct file *f)
 {
 	security_file_free(f);
+	if (f->f_ext)
+		kmem_cache_free(file_ext_cache, f->f_ext);
 	if (likely(!(f->f_mode & FMODE_NOACCOUNT)))
 		percpu_counter_dec(&nr_files);
 	put_cred(f->f_cred);
@@ -176,13 +181,44 @@ static int __init init_fs_stat_sysctls(void)
 fs_initcall(init_fs_stat_sysctls);
 #endif
 
+/*
+ * Allocate file->f_ext if it doesn't exist, handling racing allocations
+ * correctly.
+ */
+int file_ext_alloc(struct file *file)
+{
+	struct file_ext *ext;
+
+	if (READ_ONCE(file->f_ext))
+		return 0;
+
+	ext = kmem_cache_zalloc(file_ext_cache, GFP_KERNEL);
+	if (!ext)
+		return -ENOMEM;
+
+	/* If someone else raced us, drop our allocation. */
+	if (unlikely(cmpxchg(&file->f_ext, NULL, ext)))
+		kmem_cache_free(file_ext_cache, ext);
+	return 0;
+}
+
 static int init_file(struct file *f, int flags, const struct cred *cred)
 {
 	int error;
 
 	f->f_cred = get_cred(cred);
+	f->f_ext = NULL;
+	if (file_ext_at_open) {
+		error = file_ext_alloc(f);
+		if (unlikely(error)) {
+			put_cred(f->f_cred);
+			return error;
+		}
+	}
 	error = security_file_alloc(f);
 	if (unlikely(error)) {
+		if (f->f_ext)
+			kmem_cache_free(file_ext_cache, f->f_ext);
 		put_cred(f->f_cred);
 		return error;
 	}
@@ -211,10 +247,6 @@ static int init_file(struct file *f, int flags, const struct cred *cred)
 	f->f_mapping	= NULL;
 	f->private_data = NULL;
 	f->f_inode	= NULL;
-	f->f_owner	= NULL;
-#ifdef CONFIG_EPOLL
-	f->f_ep		= NULL;
-#endif
 
 	f->f_iocb_flags = 0;
 	f->f_pos	= 0;
@@ -648,6 +680,12 @@ void __init files_init(void)
 				SLAB_ACCOUNT | SLAB_TYPESAFE_BY_RCU);
 	runtime_const_init(ptr, __bfilp_cache);
 
+	/* the LSM blob, if any, is the tail of struct file_ext */
+	file_ext_at_open = security_file_blob_size() != 0;
+	file_ext_cache = kmem_cache_create("file_ext",
+				sizeof(struct file_ext) + security_file_blob_size(),
+				0, SLAB_PANIC, NULL);
+
 	percpu_counter_init(&nr_files, 0, GFP_KERNEL);
 }
 
diff --git a/include/linux/eventpoll.h b/include/linux/eventpoll.h
index de1c738aa8ad..2ff14d1baf13 100644
--- a/include/linux/eventpoll.h
+++ b/include/linux/eventpoll.h
@@ -41,7 +41,7 @@ static inline void eventpoll_release(struct file *file)
 	/*
 	 * Fast check to skip the slow path in the common case where the
 	 * file was never attached to an epoll. Safe without file->f_lock
-	 * because every f_ep writer excludes a concurrent __fput() on
+	 * because every f_ext->ep writer excludes a concurrent __fput() on
 	 * @file:
 	 *   - ep_insert() requires the file alive (refcount > 0);
 	 *   - ep_remove() holds @file pinned via epi_fget() across the
@@ -50,7 +50,7 @@ static inline void eventpoll_release(struct file *file)
 	 * We are in __fput() here, so none of those can race us: a NULL
 	 * observation truly means no epoll path has work left on @file.
 	 */
-	if (likely(!READ_ONCE(file->f_ep)))
+	if (likely(!file_ep(file)))
 		return;
 
 	/*
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 74809c943eba..6fb67c592c59 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1233,7 +1233,8 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
 
 /**
  * struct file - Represents a file
- * @f_lock: Protects f_ep, f_flags. Must not be taken from IRQ context.
+ * @f_lock: Protects f_flags and the epoll list in @f_ext. Must not be taken
+ *   from IRQ context.
  * @f_mode: FMODE_* flags often used in hotpaths
  * @f_op: file operations
  * @f_mapping: Contents of a cacheable, mappable object.
@@ -1242,17 +1243,15 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_flags: file flags
  * @f_iocb_flags: iocb flags
  * @f_cred: stashed credentials of creator/opener
- * @f_owner: file owner
+ * @f_ext: what is needed only now and then, allocated on demand
  * @f_path: path of the file
  * @__f_path: writable alias for @f_path; *ONLY* for core VFS and only before
  *   the file gets open
  * @f_pos_lock: lock protecting file position
  * @f_pipe: specific to pipes
  * @f_pos: file position
- * @f_security: LSM security context of this file
  * @f_wb_err: writeback error
  * @f_sb_err: per sb writeback errors
- * @f_ep: link of all epoll hooks for this file
  * @f_task_work: task work entry point
  * @f_llist: work queue entrypoint
  * @f_ra: file's readahead state
@@ -1269,7 +1268,7 @@ struct file {
 	unsigned int			f_flags;
 	unsigned int			f_iocb_flags;
 	const struct cred		*f_cred;
-	struct fown_struct		*f_owner;
+	struct file_ext			*f_ext;
 	/* --- cacheline 1 boundary (64 bytes) --- */
 	union {
 		const struct path	f_path;
@@ -1282,15 +1281,15 @@ struct file {
 		u64			f_pipe;
 	};
 	loff_t				f_pos;
-#ifdef CONFIG_SECURITY
-	void				*f_security;
-#endif
+	/*
+	 * 8 bytes free. f_pos stays on the cacheline of f_pos_lock and the
+	 * readahead state below on a cacheline of its own; packing them
+	 * differently costs 10 to 20% on a shared descriptor.
+	 */
+	unsigned long			__f_pad;
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
 	/* --- cacheline 2 boundary (128 bytes) --- */
-#ifdef CONFIG_EPOLL
-	struct hlist_head		*f_ep;
-#endif
 	union {
 		struct callback_head	f_task_work;
 		struct llist_node	f_llist;
@@ -1298,10 +1297,43 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
-	/* 24 bytes free; the slab object is 192 bytes */
+	/* 32 bytes free; the slab object is 192 bytes */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
 
+/**
+ * struct file_ext - what a file needs only now and then
+ * @ep: link of all epoll hooks for this file
+ * @owner: file owner, for SIGIO
+ *
+ * Allocated by file_ext_alloc() the first time any of it is needed and freed
+ * with the file. When an LSM keeps per-file state its blob follows this
+ * struct and the object is allocated by init_file() for every file.
+ */
+struct file_ext {
+#ifdef CONFIG_EPOLL
+	struct hlist_head	*ep;
+#endif
+	struct fown_struct	*owner;
+};
+
+int file_ext_alloc(struct file *file);
+
+/* The LSM blob; only valid when an LSM keeps per-file state. */
+static inline void *file_security(const struct file *file)
+{
+	return file->f_ext + 1;
+}
+
+#ifdef CONFIG_EPOLL
+static inline struct hlist_head *file_ep(const struct file *file)
+{
+	struct file_ext *ext = READ_ONCE(file->f_ext);
+
+	return ext ? READ_ONCE(ext->ep) : NULL;
+}
+#endif
+
 struct file_handle {
 	__u32 handle_bytes;
 	int handle_type;
@@ -1345,7 +1377,9 @@ struct file_lease;
 int file_f_owner_allocate(struct file *file);
 static inline struct fown_struct *file_f_owner(const struct file *file)
 {
-	return READ_ONCE(file->f_owner);
+	struct file_ext *ext = READ_ONCE(file->f_ext);
+
+	return ext ? READ_ONCE(ext->owner) : NULL;
 }
 
 extern void send_sigio(struct fown_struct *fown, int fd, int band);
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fab5470..2b753439789e 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -475,6 +475,7 @@ int security_inode_setintegrity(const struct inode *inode,
 int security_kernfs_init_security(struct kernfs_node *kn_dir,
 				  struct kernfs_node *kn);
 int security_file_permission(struct file *file, int mask);
+unsigned int security_file_blob_size(void);
 int security_file_alloc(struct file *file);
 void security_file_release(struct file *file);
 void security_file_free(struct file *file);
@@ -1152,6 +1153,11 @@ static inline int security_file_permission(struct file *file, int mask)
 	return 0;
 }
 
+static inline unsigned int security_file_blob_size(void)
+{
+	return 0;
+}
+
 static inline int security_file_alloc(struct file *file)
 {
 	return 0;
diff --git a/security/apparmor/include/file.h b/security/apparmor/include/file.h
index 1614c07fc53e..db9ab01580ea 100644
--- a/security/apparmor/include/file.h
+++ b/security/apparmor/include/file.h
@@ -31,7 +31,7 @@ struct path;
 
 static inline struct aa_file_ctx *file_ctx(struct file *file)
 {
-	return file->f_security + apparmor_blob_sizes.lbs_file;
+	return file_security(file) + apparmor_blob_sizes.lbs_file;
 }
 
 /* struct aa_file_ctx - the AppArmor context the file was opened in
diff --git a/security/landlock/fs.h b/security/landlock/fs.h
index 50b3ddb8ac1c..06593b844197 100644
--- a/security/landlock/fs.h
+++ b/security/landlock/fs.h
@@ -84,7 +84,7 @@ struct landlock_file_security {
 	 * @fown_subject: Landlock credential of the task that set the PID that
 	 * may receive a signal e.g., SIGURG when writing MSG_OOB to the
 	 * related socket.  This pointer is protected by the related
-	 * file->f_owner->lock, as for fown_struct's members: pid, uid, and
+	 * file_f_owner(file)->lock, as for fown_struct's members: pid, uid, and
 	 * euid.
 	 */
 	struct landlock_cred_security fown_subject;
@@ -95,7 +95,7 @@ struct landlock_file_security {
 	 * owner's own process -- e.g. the thread-group leader reached through a
 	 * process-group owner -- matching the same-process exemption of
 	 * hook_task_kill().  NULL when no domain is recorded.  Protected by
-	 * file->f_owner->lock, like @fown_subject.
+	 * file_f_owner(file)->lock, like @fown_subject.
 	 */
 	struct pid *fown_tg;
 };
@@ -135,7 +135,7 @@ struct landlock_superblock_security {
 static inline struct landlock_file_security *
 landlock_file(const struct file *const file)
 {
-	return file->f_security + landlock_blob_sizes.lbs_file;
+	return file_security(file) + landlock_blob_sizes.lbs_file;
 }
 
 static inline struct landlock_inode_security *
diff --git a/security/lsm.h b/security/lsm.h
index 32f808ad4335..18d8c2916c03 100644
--- a/security/lsm.h
+++ b/security/lsm.h
@@ -28,7 +28,6 @@ extern const struct lsm_id *lsm_idlist[];
 extern struct lsm_blob_sizes blob_sizes;
 
 /* LSM blob caches */
-extern struct kmem_cache *lsm_file_cache;
 extern struct kmem_cache *lsm_backing_file_cache;
 extern struct kmem_cache *lsm_inode_cache;
 
diff --git a/security/lsm_init.c b/security/lsm_init.c
index 8d5ecea99c46..e989dccd21b4 100644
--- a/security/lsm_init.c
+++ b/security/lsm_init.c
@@ -462,10 +462,6 @@ int __init security_init(void)
 		lsm_pr("blob(bpf_token) size %d\n", blob_sizes.lbs_bpf_token);
 	}
 
-	if (blob_sizes.lbs_file)
-		lsm_file_cache = kmem_cache_create("lsm_file_cache",
-						   blob_sizes.lbs_file, 0,
-						   SLAB_PANIC, NULL);
 	if (blob_sizes.lbs_backing_file)
 		lsm_backing_file_cache = kmem_cache_create(
 						   "lsm_backing_file_cache",
diff --git a/security/security.c b/security/security.c
index f6583d507395..dd4dbe790f52 100644
--- a/security/security.c
+++ b/security/security.c
@@ -82,7 +82,6 @@ const struct lsm_id *lsm_idlist[MAX_LSM_COUNT];
 
 struct lsm_blob_sizes blob_sizes;
 
-struct kmem_cache *lsm_file_cache;
 struct kmem_cache *lsm_backing_file_cache;
 struct kmem_cache *lsm_inode_cache;
 
@@ -155,24 +154,14 @@ struct lsm_static_calls_table
 	};
 
 /**
- * lsm_file_alloc - allocate a composite file blob
- * @file: the file that needs a blob
+ * security_file_blob_size - the size of the composite file blob
  *
- * Allocate the file blob for all the modules
- *
- * Returns 0, or -ENOMEM if memory can't be allocated.
+ * The VFS allocates the blob as the tail of struct file_ext, for every
+ * file when this is not zero.
  */
-static int lsm_file_alloc(struct file *file)
+unsigned int security_file_blob_size(void)
 {
-	if (!lsm_file_cache) {
-		file->f_security = NULL;
-		return 0;
-	}
-
-	file->f_security = kmem_cache_zalloc(lsm_file_cache, GFP_KERNEL);
-	if (file->f_security == NULL)
-		return -ENOMEM;
-	return 0;
+	return blob_sizes.lbs_file;
 }
 
 /**
@@ -2418,17 +2407,15 @@ int security_file_permission(struct file *file, int mask)
  * security_file_alloc() - Allocate and init a file's LSM blob
  * @file: the file
  *
- * Allocate and attach a security structure to the file->f_security field.  The
- * security field is initialized to NULL when the structure is first created.
+ * Initialize the LSM blob of the file. The VFS allocates the blob as the tail
+ * of file->f_ext and zeroes it before this is called.
  *
  * Return: Return 0 if the hook is successful and permission is granted.
  */
 int security_file_alloc(struct file *file)
 {
-	int rc = lsm_file_alloc(file);
+	int rc;
 
-	if (rc)
-		return rc;
 	rc = call_int_hook(file_alloc_security, file);
 	if (unlikely(rc))
 		security_file_free(file);
@@ -2450,19 +2437,11 @@ void security_file_release(struct file *file)
  * security_file_free() - Free a file's LSM blob
  * @file: the file
  *
- * Deallocate and free any security structures stored in file->f_security.
+ * Deallocate and free any security structures stored in the file's LSM blob.
  */
 void security_file_free(struct file *file)
 {
-	void *blob;
-
 	call_void_hook(file_free_security, file);
-
-	blob = file->f_security;
-	if (blob) {
-		file->f_security = NULL;
-		kmem_cache_free(lsm_file_cache, blob);
-	}
 }
 
 /**
@@ -2697,7 +2676,7 @@ int security_file_fcntl(struct file *file, unsigned int cmd, unsigned long arg)
  * @file: the file
  *
  * Save owner security information (typically from current->security) in
- * file->f_security for later use by the send_sigiotask hook.
+ * the file's LSM blob for later use by the send_sigiotask hook.
  *
  * This hook is called with file->f_owner.lock held.
  *
diff --git a/security/selinux/include/objsec.h b/security/selinux/include/objsec.h
index 2f21568251ff..7ba8047c2105 100644
--- a/security/selinux/include/objsec.h
+++ b/security/selinux/include/objsec.h
@@ -202,7 +202,7 @@ selinux_task(const struct task_struct *task)
 
 static inline struct file_security_struct *selinux_file(const struct file *file)
 {
-	return file->f_security + selinux_blob_sizes.lbs_file;
+	return file_security(file) + selinux_blob_sizes.lbs_file;
 }
 
 static inline struct backing_file_security_struct *
diff --git a/security/smack/smack.h b/security/smack/smack.h
index 2a60a045b8cf..e1783d4a5971 100644
--- a/security/smack/smack.h
+++ b/security/smack/smack.h
@@ -356,7 +356,7 @@ static inline struct task_smack *smack_cred(const struct cred *cred)
 
 static inline struct smack_known **smack_file(const struct file *file)
 {
-	return (struct smack_known **)(file->f_security +
+	return (struct smack_known **)(file_security(file) +
 				       smack_blob_sizes.lbs_file);
 }
 
diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
index 28a8e12603ce..078c2ebf6d44 100644
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -1717,7 +1717,7 @@ static void smack_inode_getlsmprop(struct inode *inode, struct lsm_prop *prop)
  * The security blob for a file is a pointer to the master
  * label list, so no allocation is done.
  *
- * f_security is the owner security information. It
+ * The LSM blob of the file is the owner security information. It
  * isn't used on file access checks, it's for send_sigio.
  *
  * Returns 0
-- 
2.53.0


--t3wu6dw2nonfns43
Content-Type: text/x-diff; charset=utf-8
Content-Disposition: attachment;
	filename="0004-fs-shrink-struct-file-from-176-to-160-bytes.patch"

From 1094bd6d36b9c56a9491fbe5fba51706acc14112 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 9 Nov 2026 12:07:39 +0100
Subject: [PATCH 4/4] fs: shrink struct file from 176 to 160 bytes

struct file is 176 bytes at v7.4-rc1 and lives in a 192-byte slab object
because of SLAB_HWCACHE_ALIGN. This takes it to 160. The slab object
doesn't change, so this saves no memory yet. What it buys is headroom:
32 bytes at the end of the third cacheline for the next thing someone
wants in struct file, without a fight over every pointer.

(1) struct file_ra_state goes from 32 to 24 bytes. prev_pos becomes a
    u32 page index, compared modulo 2^32, which is all the sequential
    detection ever needed. size and async_size become u16 and the
    readahead window is clamped at U16_MAX pages (256 MiB with 4k
    pages) in ractl_max_pages(), readahead_expand() and the mmap
    read-around. ra_pages stays. Deriving it from the bdi was shot down
    twice on the list and I'm not reopening that.

(2) The cacheline comments in struct file were stale. Fix them.

(3) f_owner, f_ep and f_security move behind one pointer, f_ext, which
    is allocated on demand. The LSM blob becomes the tail of that
    object, so on systems with an LSM that keeps per-file state the
    number of allocations per open doesn't change, the blob allocation
    just grows by two pointers. Without such an LSM the object only
    exists for files that are watched by epoll or have an owner.

The layout of (3) matters more than I would have liked. My first
version packed the struct to 152 bytes by moving the readahead state
next to f_pos_lock and f_pos next to f_ref. That cost 12 to 23% on
lseek() and 3 to 17% on read() over a descriptor shared by many tasks,
with the extra time spent spinning on the mutex: the spinners read the
line f_pos_lock is on, every arriving thread writes the line f_ref is
on, and the holder now dirtied both inside the critical section. So
every member stays on the cacheline it has today and the 8 bytes where
f_security sat stay free, with a comment that says why.

Numbers. Everything was measured on a 64-vcpu guest per kernel on an
EPYC 9754, kernels alternated round after round, medians with spreads,
instructions and cycles per operation via perf next to the throughput.

- (1) changes no instruction count in any of 188 uncontended cells
  (lseek, read, write, getdents, open, dup, pipe, AF_UNIX, io_uring,
  poll, epoll, fstat, seqread, mmap) and is equal in all 36 cells of a
  readahead lane: sequential cached reads, uncached reads through a
  loop device, mmap faults with and without the page cache.

- (3) costs one or two instructions per read() and write() with an LSM
  (the add in the blob accessor), 15 per open+close with an LSM blob
  and four fewer without, 25 per epoll_ctl ADD+DEL pair, none in
  epoll_wait, no cycles outside the +-2% that any two builds differ by,
  and no change in the contended shared-descriptor cells. epoll_ctl on
  a shared descriptor came out 7 to 25% faster, which I can't explain
  from the code and don't count.

- will-it-scale (lseek1/2, read1/2, readseek1-3, write1, writeseek1,
  pread1/2, pwrite1, fstat1, poll2, eventfd1, open1, dup1,
  page_fault2/3, mmap2 at 1 and 64 tasks) is within 2% or inside the
  spreads, except write1 and pwrite1 at 64 tasks, 2.7% slower in that
  build and back at base in the next.

- KASAN + lockdep over every mode: nothing.

What I tried and dropped: not caching iocb_flags() (4 bytes, but 14
instructions and 1% per io_uring request, and Jens asked for that cache
in 2022 for exactly this path). A sleeping bit lock for f_pos (loses 80
to 92% on a shared descriptor, the hashed waitqueue lock becomes the
hottest line in the system). An owner-spinning lock with a hashed MCS
queue (wins 14 to 38% in the same cells, but that is struct mutex
reimplemented in fs/file.c, no). A pos_file container for files opened
by path with the mutex outside struct file (128 bytes for pseudo files,
but a separate container for that is too ugly). With the mutex inside
struct file the floor is 148 bytes, so 128 isn't on the table in this
round.

The ext is also where a rare per-file field like the dma-buf tag Pavel
wants could live, zeroed on allocation. Though for a tag set at open on
every block device and filesystem file the f_op method he offered is
the better answer, since that would allocate an ext for most files on
a system without LSM blobs.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

--- b4-submit-tracking ---
# This section is used internally by b4 prep for tracking purposes.
{
  "series": {
    "revision": 1,
    "change-id": "20261109-work-file-shrink-7859907e7652",
    "prefixes": [],
    "presubject": "",
    "base-branch": "work.file.shrink.base"
  }
}
-- 
2.53.0


--t3wu6dw2nonfns43--
