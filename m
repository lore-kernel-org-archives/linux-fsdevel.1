Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046414;
	b=eVWk737iaB5NL599OWhCXr4QdUu9GxV22D7tviFrSj9cAiKzdPcfmM2ZL+Axnu78SHeK
	 0a5msvUW9nx2zG8NCiNMXbBsPXF9+vrGdR+7hEhiju0nZ9l8JbhpadOOiZtMoL97fN8xA
	 MCSXcOjIiPX1/U/9swrMlbyk4TqmKUSnZUokbTz/rNUA9VvUOLlS+JjOLYnZjBu0ZKEE4
	 kT0mztZEz5jkYwJuPvq8hhLsHddj6i7HL9PGV0OcCjgveNnCWKaC3xQ8ItnVGr7oJkAiw
	 JXcw1vOMkZ4ImtfLoEXhZBMjjKGP2WsLbkIZ0hYZEJjPLkvRxPRcNLT8yuQBi5V8Paw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046414;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=L7GbHH0ElVK5YTad4XzBSjuqbtE2zLFMU1HnJjJQUufuepmiWnuL7cc3VX81aVTzvp+U
	 Dr+m2yTrJpMG0CpoF942UW3s5hX8U5d6pHgvJFhkE5z8mXAr06N4Dp0XKVYxINbEZqqTo
	 A1PNshEWISis4KDf8Qs6JchvUiLSzgGr93egqmvJ4w1K2jRpB8CTqtXwmJIavsrOjFG7z
	 GrkIOwtSFwYuLvoYSmRjVdAvhJ6C4JL2rlhkFUel7xd01sGnItXc2NvE7tA2F6lL0KBTe
	 SqJu+pOaWSq8VI5bO/LgtXaPjfCwrjinfoep1VeePOt83M3fjvQW/R3lQeXqyNqSjbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zNuFmdcF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuvIp8ye;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QQNFBqHI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFA3606A337;
	Mon, 30 Nov 2026 13:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFA3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zNuFmdcF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuvIp8ye;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QQNFBqHI
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7496E1F786;
	Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046411; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=zNuFmdcFBpkFi5JqvmqgiZBqgeaVMs75wcnHBiUzr7gvJVuLX7wKKI4QdQSjVN8rUlKSFn
	ZA8ZTwxJkHA4h8Lhg5P0Zsh400CgwL/nIr5MhGSidJC6UpI2AtazzzpTXIq5jFYO5vRK9I
	cjYByHf7a0ENd0uh7Bf/jvaK6qWTr7A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046411;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=KuvIp8yeqnsuTwrDJm6md5N/qxMy1ExJRpiRe+Sc6NnjhyydI2RopWMmBeIo1P7J7l/7+F
	X6KIT6CdsASc9kDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=QQNFBqHI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046410; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=r6F0wEfua35x1oOxJzVKp+vH6O3ougXnpxlYiY/bruilJPiwNFkirYRBjxi1g497YpEwwO
	SGQW/ZCEN2KdzveOjgbLs1F3tldjvLMQblUlum22tDPLPXPmwqwVC5nSc0fT00QSTpl7RV
	dkH92oecKhGQa6e2RPwRWo/+JoXgfkM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046410;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=QQNFBqHIOc5rupN+DuupyT9UM7S5gOiT/ba4xWTyL5AkwkUVFWnvT6T6JBrdPyIyXwmB86
	p/dKWqNHRyGe8zAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3A0D313408;
	Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1MsIBkp+DWv/ZQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:46:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A88C651385; Mon, 30 Nov 2026 14:46:45 +0100 (CET)
Date: Mon, 30 Nov 2026 14:46:45 +0100
From: Jan Kara <jack@suse.cz>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
	Ying Huang <huang.ying.caritas@gmail.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
	Christian Brauner <brauner@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	John Garry <john.garry@linux.dev>, Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/filemap: update the folio order range atomically
Message-ID: <w6wjmsp36ouwkvre6ma52zsoe6f2vbli72ib6v7iqruwyfx3mv@wwcvaky6o45n>
References: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
 <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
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
In-Reply-To: <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
X-Rspamd-Queue-Id: 7496E1F786
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[19];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[infradead.org,suse.cz,linux-foundation.org,gmail.com,huawei.com,suse.de,kernel.org,linux.dev,linux.ibm.com,mit.edu,vger.kernel.org,kvack.org];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.51

On Sun 29-11-26 10:05:10, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mapping_set_folio_order_range() updates mapping->flags with a plain load
> and store, assuming that nobody can modify the flags concurrently.
> However, set_blocksize() and ext4_change_inode_journal_flag() call it on
> active inodes, and none of their locks protects from concurrent
> mm_take_all_locks():
> 
>     set_blocksize()               mm_take_all_locks()
>     ===============               ===================
>     load mapping->flags
>                                   test_and_set_bit(AS_MM_ALL_LOCKS)
>                                   down_write(i_mmap_rwsem)
>     store mapping->flags
>                                   mm_drop_all_locks()
>                                     bit is clear, no up_write()
> 
> Consequently, we can lose concurrent setting/clearing of AS_MM_ALL_LOCKS,
> resulting in i_mmap_rwsem staying write-locked forever or being released
> by another task.
> 
> Let's fix it by updating the order bits atomically, and document what
> callers on an active inode still have to ensure.
> 
> This has medium urgency, as an unsuspecting admin can trigger it,
> leaving i_mmap_rwsem locked forever.
> 
> Fixes: 3c20917120ce ("block/bdev: enable large folio support for large logical block sizes")
> Fixes: 58fd191f99f3 ("ext4: make data=journal support large block size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Yeah, I wanted to do this for a while but didn't get to it. Feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/pagemap.h | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a373670..0363ce1b1e5ab 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -411,8 +411,8 @@ static inline size_t mapping_max_folio_size_supported(void)
>   * something the core cannot know).
>   * Do not tune it based on, eg, i_size.
>   *
> - * Context: This should not be called while the inode is active as it
> - * is non-atomic.
> + * Context: Safe to be called while the inode is active. However, the page
> + * cache must be empty and must be kept empty while setting the order range.
>   */
>  static inline void mapping_set_folio_order_range(struct address_space *mapping,
>  						 unsigned int min,
> @@ -430,8 +430,8 @@ static inline void mapping_set_folio_order_range(struct address_space *mapping,
>  	if (max < min)
>  		max = min;
>  
> -	mapping->flags = (mapping->flags & ~AS_FOLIO_ORDER_MASK) |
> -		(min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX);
> +	set_mask_bits(&mapping->flags, AS_FOLIO_ORDER_MASK,
> +		      (min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX));
>  }
>  
>  static inline void mapping_set_folio_min_order(struct address_space *mapping,
> @@ -448,8 +448,7 @@ static inline void mapping_set_folio_min_order(struct address_space *mapping,
>   * indicate that the VFS can use large folios to cache the contents of
>   * the file.
>   *
> - * Context: This should not be called while the inode is active as it
> - * is non-atomic.
> + * Context: See mapping_set_folio_order_range().
>   */
>  static inline void mapping_set_large_folios(struct address_space *mapping)
>  {
> 
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
