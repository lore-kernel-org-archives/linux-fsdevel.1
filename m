Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406538;
	b=2Xa9SHf+xQ0XdRlToVcD1rkTdScxqKYIMaopczNeqAMDTlK9mX0epejn6XjVMRzq4KKA
	 /+cNE8wo3IrS8r2eCyhWGV/ehQBl877OLa4y0AGgQ0KkFqArbHP5tHKxy7LbI5xzNwe5q
	 Q4Jsv+6obGsVPRVZ5gi4YvAiiO14wH55dsJhEZwQtGYqBbpauzqFgX4bbzkGkwQ8HkFj1
	 JfmMnUaQMtTIEwOFXwCnz8Rk4Jf8wyQnRW235ux80420pXz2B0JXVGq535hzzMzGm+b8t
	 5mA1UfL9dOcPZVUmZAaY8DKwgMKRDa9OqTMj8wEncvGDAfngek0jfUnga/8NgC9kPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VlnuAaLH8tDHyQ9nX8ver4u6QkNEUI0kLSFlbVvX5v8=;
	b=TtQ2qvOlkZxFDYUYNbDDDi43fLb7jkjlTdxm2kAXMB9Tl5JYmxclVCjCG95XlVhOWH02
	 1KD/Fr820XiM27eyrvVHB/W0w0Coa4CPBAkebeXbqeR9JHMfbCWkhmt01/MQwWNlC7lST
	 sbqMdAcnzh3jYpQT1PEmJZsKd9pB5lvI5dDA5rtLZXMyhXPTSWse1zsqsqu+0FFDebCcD
	 Iro3MwwNiRwiILu+tWvRKfE2amKq8Um2fLwByMrPPexgOyE3a3tcv6f4I9IDU9yJbnOGu
	 Yvhf9JC98euX8zwr7r7jvik+Rp3327n/ug47uOqv/yEFKvaypbSzFylWF6GlJth+WzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uEP7NQ37;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC00D606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 17:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC00D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uEP7NQ37
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mQKHSVVm0OB2VsTaejPEcQRNwCsusqKSvHG/RITvQFk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796406535; v=1; x=1797011335;
 b=uEP7NQ374TPBweDIIc2hZB49/tL7skSQVTrhb2t7OUzpp2+YT3kBMPMRlCSKA5zChBVOdMNl
 QUgKtM91MqNgFAwOCP3+3vk4hnyRhCr6kFjyypjSh34bdORByDT55R/NPq6JWVOInKGQBsdBetZ
 bhHafZfMW/x7So81Z5Fy4GKA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id dc4080be9e74c69a;
	Fri, 04 Dec 2026 17:48:55 +0000
X-Mizu-Trace-ID: dc4080be9e74c69a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Fri,  4 Dec 2026 09:48:47 -0800
Message-ID: <20261204174848.955248-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <whn4cxqhnpqrmctzikfqjmjckt4elijgma3ulj7smxyd6ta5u6@pws3o7sb3bey>
References: 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 3 Dec 2026 10:58:15 +0100 Jan Kara <jack@suse.cz> wrote:

> On Wed 02-12-26 06:24:39, Usama Arif wrote:
> > POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
> > under writeback when invalidating. With large folios one writeback bio
> > can hold hundreds of megabytes, none of which leaves writeback until all
> > of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> > file left all of it cached. Syncing first avoids this but blocks the
> > caller, and RWF_DONTCACHE does not help writers using a shared mapping.
> > 
> > Mark the unmapped dirty folios in the range dropbehind before starting
> > writeback, and the unmapped writeback folios after it, so that writeback
> > completion drops them as it does for RWF_DONTCACHE writes. Marking the
> > dirty ones before submission lets their writeback complete in task
> > context, where they can be dropped. Folios that were already under
> > writeback and complete in interrupt context stay cached.
> > 
> > Skip the folio extending past EOF, which an appender calling DONTNEED
> > after each write would otherwise have to read back. Only do this for
> > regular files on filesystems that support RWF_DONTCACHE: those are
> > prepared to drop folios at writeback completion, and unlike block
> > devices, regular files rarely dirty an unmapped folio without its lock,
> 			^^^^^^^^
> This doesn't put peace into my mind. So we "sometimes" corrupt the
> WB_DONTCACHE_DIRTY counter. Not good and I'm not sure why you thought this
> is good enough. See below for more details.
> 
> > which would race with the WB_DONTCACHE_DIRTY accounting.
> > 
> > On XFS and ext4, new files and overwrites, written with write() or
> > through a shared mapping, were then dropped within a second, apart from
> > the EOF folio; before, most stayed cached.
> > 
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> 
> ...
> 
> > +/*
> > + * Folios under writeback cannot be invalidated. Mark the unmapped dirty and
> > + * writeback ones dropbehind so that writeback completion drops them, as for
> > + * RWF_DONTCACHE writes. Only filesystems that support those can do that.
> > + */
> > +static void fadvise_mark_dropbehind(struct address_space *mapping,
> > +		pgoff_t start, pgoff_t end, xa_mark_t tag)
> > +{
> > +	loff_t isize = i_size_read(mapping->host);
> > +	struct folio_batch fbatch;
> > +	pgoff_t index = start;
> > +	unsigned int i;
> > +
> > +	folio_batch_init(&fbatch);
> > +	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
> > +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
> > +			struct folio *folio = fbatch.folios[i];
> > +
> > +			/* Don't mark the EOF folio, appenders write it again */
> > +			if (folio->index < start ||
> > +			    folio_next_index(folio) - 1 > end ||
> > +			    folio_next_pos(folio) > isize)
> > +				continue;
> > +			if (folio_test_dropbehind(folio) ||
> > +			    !folio_trylock(folio))
> > +				continue;
> > +			if (folio->mapping == mapping && !folio_mapped(folio) &&
> > +			    (folio_test_dirty(folio) ||
> > +			     folio_test_writeback(folio)))
> > +				folio_mark_dropbehind(folio);
> > +			folio_unlock(folio);
> > +		}
> > +		folio_batch_release(&fbatch);
> > +		cond_resched();
> > +	}
> > +}
> > +
> >  int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
> >  {
> >  	struct inode *inode;
> > @@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
> >  	pgoff_t start_index;
> >  	pgoff_t end_index;
> >  	unsigned long nrpages;
> > +	bool dropbehind;
> >  
> >  	inode = file_inode(file);
> >  	if (S_ISFIFO(inode->i_mode))
> > @@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
> >  		spin_unlock(&file->f_lock);
> >  		break;
> >  	case POSIX_FADV_DONTNEED:
> > -		filemap_flush_range(mapping, offset, endbyte);
> > -
> >  		/*
> >  		 * First and last FULL page! Partial pages are deliberately
> >  		 * preserved on the expectation that it is better to preserve
> > @@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
> >  			 * file cache which is not what was asked.
> >  			 */
> >  			if (end_index == 0)
> > -				break;
> > -
> > -			end_index--;
> > +				start_index = 1;
> > +			else
> > +				end_index--;
> >  		}
> >  
> > +		dropbehind = end_index >= start_index &&
> > +			     S_ISREG(inode->i_mode) &&
> > +			     (file->f_op->fop_flags & FOP_DONTCACHE);
> > +		if (dropbehind)
> > +			fadvise_mark_dropbehind(mapping, start_index, end_index,
> > +						PAGECACHE_TAG_DIRTY);
> 
> Why do you mark dirty folios as dropbehind here? Isn't that unnecessarily
> expensive? We could just filemap_flush_range(), then mark dropbehind folios
> under writeback and then invalidate whatever is already clean and that
> should be good enough, shouldn't it?

It was for overwrites: BIO_COMPLETE_IN_TASK is set from PG_dropbehind
when the bio is built, so overwrites marked only after the flush
complete in interrupt context and aren't dropped. It wasn't measurably
slower (median DONTNEED 1.9 ms vs 1.8 ms without), but as dirty folios
can't be marked safely as you said above, I will drop this in the next
revision . New files, the case that hit us, are still dropped, as XFS
and ext4 complete them from their workqueues.


> 
> > +
> > +		filemap_flush_range(mapping, offset, endbyte);
> > +
> >  		if (end_index >= start_index) {
> >  			unsigned long nr_failed = 0;
> >  
> > +			if (dropbehind)
> > +				fadvise_mark_dropbehind(mapping, start_index,
> > +						end_index, PAGECACHE_TAG_WRITEBACK);
> > +
> 
> ...
> 
> > +/*
> > + * Mark a locked page cache folio dropbehind, and account it in
> > + * WB_DONTCACHE_DIRTY if it is dirty.
> > + */
> > +void folio_mark_dropbehind(struct folio *folio)
> > +{
> > +	struct address_space *mapping = folio->mapping;
> > +	struct inode *inode = mapping->host;
> > +	struct wb_lock_cookie cookie = {};
> > +	struct bdi_writeback *wb;
> > +
> > +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> > +
> > +	if (folio_test_dropbehind(folio))
> > +		return;
> > +
> > +	wb = unlocked_inode_to_wb_begin(inode, &cookie);
> > +	folio_set_dropbehind(folio);
> > +	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
> > +		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
> > +	unlocked_inode_to_wb_end(inode, &cookie);
> > +}
> 
> So as you glossed over in the changelog, this can race with
> folio_account_dirtied() which isn't necessarily called under the folio
> lock. Both places will see dirty & dropbehind set and increase
> WB_DONTCACHE_DIRTY. You need to hold xa_lock for &mapping->i_pages to make
> this safe, which luckily shouldn't be that hard to do...
> 

It looks like xa_lock alone isn't enough for a dirty folio, as
filemap_dirty_folio(), block_dirty_folio() and mark_buffer_dirty()
set PG_dirty before taking it. So the next revision will mark folio
under xa_lock only if it is clean, and never touches the counter. The
lookup clear in this revision patch 2 also has the same problem,
so next revision applies the same rule there.
> 								Honza
> -- 
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
> 
