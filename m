Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336368;
	b=pzL7RbmGMRQ850/Xf7vSub6ulmtSOhQYFqXHOYz7RooawwiJ7J+7w51U76SmBRc1mDHc
	 NdS/cm6xPRKcXUm416x3OSqzFi8Pw1tbYVgJK6VsImOkKOc2i83oYXO6NmYeH8V5YT4ms
	 dOUy4YvQWVpJP4lWqIMYBNMaVX6Ym71K2yAw6UTMDs0KTe65G1f6MH9xX0eXRmGJPxpNc
	 aSn2SN5UaPMWaKGwau1o0yS3A5L3xZRlQ6DWhlqBdiTaTu4soK044SFJ65FfMyVKz9AFR
	 Ta3QLhqEhx6d3ncZodea/46m40d3XEDWe+ziwgpsJ/4MSCeVcTXiS15OFFCugzpPdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336368;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=nbYFpcBgeVHLMmtt6kjlKBDhiHNFygr2crI1O1kqdbA=;
	b=mrVQsh6lWDq9GLSVWssS0xM5vESPifPUZMXzA9nYRhnAFr4b4pubywRzCUkGLCGtDjax
	 jZuJfPfcJi/31+ilRO/kHdZGcdqorlEUSkGhlM8ZGNDLLnS7oAQPHmxoUP852UJfNHUMz
	 Ze1ySxgX8djyeD+2zMTzqUsFrmSP8rMPo+3qcELj/6C839uzw/IcFT5MkuX035XCv5IfQ
	 d+gaxrng1yZWlJZCaQNmkqP2e0FKx+5rbuNa/s2Q66GUG0azMgODSC/3yHfjEl2XhA9VV
	 HikTfXWBYYAT0MyiQK0FGzwvjxM88uFRXDyKv9X6ojrn9cFRYTNQ3JWdMQEnCt1YKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J00SFlUm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wr0FeHfH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mtijuzws;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ioOzxHzF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B16B606A321;
	Tue, 15 Dec 2026 12:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B16B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J00SFlUm;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wr0FeHfH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mtijuzws;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ioOzxHzF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D6133222ED;
	Tue, 15 Dec 2026 12:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797336366; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbYFpcBgeVHLMmtt6kjlKBDhiHNFygr2crI1O1kqdbA=;
	b=J00SFlUmY0tItr08MGFZwJlVqAwdhfbp0jB/EnAwCRcn8gB4hjofEFRLaSkrsdqGvwgInH
	x8CuE+0sB+p7z2j79dBD1zQba6wLBL/u9OJyoX0Nw9xU+RtNNG03LFOAR5jfMpqbH7C5ts
	25NJOO5s/tb6LLCfwfF5A2woE740w7M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797336366;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbYFpcBgeVHLMmtt6kjlKBDhiHNFygr2crI1O1kqdbA=;
	b=Wr0FeHfHYiSoRMLjCjVE/eanCnHSyvMr1HOd4OIWcRpNKaW3lo0u4FRqjgvrNCbQ+0rUYG
	0gHw3L5dj5cf1OCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=mtijuzws;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ioOzxHzF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797336364; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbYFpcBgeVHLMmtt6kjlKBDhiHNFygr2crI1O1kqdbA=;
	b=mtijuzws9ZCu9CaPUnIAePzPtoiIvtiiDttaSTJt7mNqvvenWQ8s3163SHv2dtZjgPydAc
	hU1FCB0Xv9k4R6ZtZX5ILAkSKf65YZfPaHgmLYeDVFv6vEa7x5tyNMXeeF7D4iiOUacNK8
	ltrZV7EDqC+ziv1PKHwhvPpHHhgWYh0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797336364;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbYFpcBgeVHLMmtt6kjlKBDhiHNFygr2crI1O1kqdbA=;
	b=ioOzxHzFtks8Jfflftjg+gzORVXPv6lQqdA0/FboyQQYQBjE05jgCktxbPzYy4YskiVJpU
	4Y+VMZxIidyvIUBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 99D9813408;
	Tue, 15 Dec 2026 12:06:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id S3aMICwtIWv3SAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 12:06:04 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 329F011E99D; Tue, 15 Dec 2026 13:06:00 +0100 (CET)
Date: Tue, 15 Dec 2026 13:06:00 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org, 
	Lennart Poettering <lennart@poettering.net>, stable@vger.kernel.org
Subject: Re: [PATCH RFC v5 1/9] xattr: retry inserting simple xattrs while
 the hashtable is resized
Message-ID: <k2q4g6aaxduzk4nepipjtfdnufy6k72atquev622ign7qebrah@qxcxrdi4ozco>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
 <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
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
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,suse.com:email];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D6133222ED
X-Spam-Flag: NO

On Mon 07-12-26 15:36:54, Christian Brauner wrote:
> Setting user.* xattrs on sockets fails with EBUSY when enough processes
> do it at the same time. With 16 processes each setting and removing an
> xattr on its own socket for 10 seconds fsetxattr() failed in 11 of them:
> 
>   task 14 iteration 101445: fsetxattr: Device or resource busy
>   task 5 iteration 463913: fsetxattr: Device or resource busy
> 
> Since commit 1e7cd8a53b72 ("simpe_xattr: use per-sb cache") all simple
> xattrs of a superblock live in a single hashtable. For sockfs that's one
> table for all sockets on the system. rhashtable_insert_fast() fails with
> -EBUSY if it races with a resize of the table. When the table it inserts
> into is above 100% load it wants to grow it. But if a concurrent removal
> has brought the table back below 75% by then and another resize is
> still in progress it gives up. Before the switch to a shared table
> writers to a table were serialized so the number of elements couldn't
> change underneath an insertion. Now any user can make other users'
> setxattr() calls fail. Automatic shrinking makes it a lot more likely as
> constant insertions and removals keep the table resizing.
> 
> The failure is transient. Retry the insertion just like
> lib/test_rhashtable.c does. All callers can sleep as they allocate the
> xattr with GFP_KERNEL.
> 
> Fixes: 1e7cd8a53b72 ("simpe_xattr: use per-sb cache")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/xattr.c | 22 ++++++++++++++++++----
>  1 file changed, 18 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc..9e55a1a0bc8b 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1313,6 +1313,22 @@ static const struct rhashtable_params simple_xattr_params = {
>  	.automatic_shrinking = true,
>  };
>  
> +/*
> + * rhashtable_insert_fast() fails with -EBUSY if it races with a resize of
> + * the table. That's transient so just try again.
> + */
> +static int simple_xattr_insert(struct rhashtable *ht, struct simple_xattr *xattr)
> +{
> +	int err;
> +
> +	for (;;) {
> +		err = rhashtable_insert_fast(ht, &xattr->hash_node, simple_xattr_params);
> +		if (err != -EBUSY)
> +			return err;
> +		cond_resched();
> +	}
> +}
> +
>  /**
>   * simple_xattr_get - get an xattr object
>   * @cache: anchor for the hash table
> @@ -1485,9 +1501,7 @@ struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct l
>  		 * new value simply insert it.
>  		 */
>  		if (new_xattr) {
> -			err = rhashtable_insert_fast(ht,
> -						     &new_xattr->hash_node,
> -						     simple_xattr_params);
> +			err = simple_xattr_insert(ht, new_xattr);
>  			if (err)
>  				return ERR_PTR(err);
>  
> @@ -1673,7 +1687,7 @@ int simple_xattr_add(struct simple_xattr_cache *cache, struct list_head *xattrs,
>  		return PTR_ERR(ht);
>  
>  	new_xattr->parent = xattrs;
> -	err = rhashtable_insert_fast(ht, &new_xattr->hash_node, simple_xattr_params);
> +	err = simple_xattr_insert(ht, new_xattr);
>  	if (err)
>  		return err;
>  
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
