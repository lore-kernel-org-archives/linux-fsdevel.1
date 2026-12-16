Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431643;
	b=fO/IN0pzDrKVw7pT80ecY6HzEM3AGW/00GgoAFbQG9ZgIWkibpRLhhMQAyooCFtJ958K
	 XbBpKjtRebwuiu6+3N/8JsRn0cc/8WxE64FqLjXBl+o5XfVQ6C7uioJgJeW01dwA+0pIS
	 JEpR5eZA2hw4NLn83x/KWbeMmuYJysCl/DJA5bnx6MYBDbXdcA3ilMGzejax+MxlNEcrn
	 86qhlYSNetyz2phWQ1O2pF3EWZ7RDEwswCY8Efi/Iqw1gKHb+M2GHj92HtDMmdJPXpuB9
	 Ui14+6ffLJCtLa/QTPlRWjJEin9GKdCA+wTP6fQoVAAFV7rksNI9Mvm5fLDiWF84Yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431643;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=Y2NL0Fx1q5GoD3A1Ek5MK0A10DmDk26DL4X/3tTHgxs=;
	b=a9KhWQDCWQFqzS3uLIOaAnktlUfI/fGR8WgCNN0f6T84oAtQclOVJ7uNdC0VWkQw0UfL
	 +ZzouaKO6VTzZ7895xs04u6SaxIDk4DbFRNhuWaOi+p7k4sxn/s6kLXJeroXYo7S052nF
	 GZUthrUlUBGz7ymmQoXZesQ0JrIS2p3BniLzI/SOH9ihTj2KfaDQAa8SjTwyQT26ZQpJP
	 SWXXwgXEQn5Sgyez0WPno9zRxewbASg4q46PZDt9tvaEZOITTtfnlDgRzNE6eKDfij7H8
	 dVu3eY0lgYAOd8ND9Pd4f0H1tGxzOu810VDlmd0oQzEO48Qg6tB3ykZ6bmCz1CucdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FAOq82iT;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TFo9OnwT;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FAOq82iT;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TFo9OnwT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC89606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 14:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FAOq82iT;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TFo9OnwT;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FAOq82iT;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TFo9OnwT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2C13C22049;
	Wed, 16 Dec 2026 14:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797431640; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y2NL0Fx1q5GoD3A1Ek5MK0A10DmDk26DL4X/3tTHgxs=;
	b=FAOq82iTxM10Hp5wQkTpzB0t75atPDHbVHufhwhabkjIIaDzyRFusy0QocR86r+nFQoHkP
	OqvakmJDZqD6BLMB23J6WVPT3GIZE0XlG3Beub7mpmHkDkAk9RPMArQax7/jkDLjk3i6Ug
	/73kPM5WPSHZDgG4c9xXIr2sgln5UB8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797431640;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y2NL0Fx1q5GoD3A1Ek5MK0A10DmDk26DL4X/3tTHgxs=;
	b=TFo9OnwTap34uLr95HbUwcDz9wVtZY+RVugbyjlLjj9wE1k4uTfTY7xknsysguAHwj5Rvv
	7TonIFNFtteurvBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=FAOq82iT;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=TFo9OnwT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797431640; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y2NL0Fx1q5GoD3A1Ek5MK0A10DmDk26DL4X/3tTHgxs=;
	b=FAOq82iTxM10Hp5wQkTpzB0t75atPDHbVHufhwhabkjIIaDzyRFusy0QocR86r+nFQoHkP
	OqvakmJDZqD6BLMB23J6WVPT3GIZE0XlG3Beub7mpmHkDkAk9RPMArQax7/jkDLjk3i6Ug
	/73kPM5WPSHZDgG4c9xXIr2sgln5UB8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797431640;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Y2NL0Fx1q5GoD3A1Ek5MK0A10DmDk26DL4X/3tTHgxs=;
	b=TFo9OnwTap34uLr95HbUwcDz9wVtZY+RVugbyjlLjj9wE1k4uTfTY7xknsysguAHwj5Rvv
	7TonIFNFtteurvBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EA16413505;
	Wed, 16 Dec 2026 14:33:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7UeVNlehImt9KgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:33:59 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8F7F713D9AE; Wed, 16 Dec 2026 15:33:55 +0100 (CET)
Date: Wed, 16 Dec 2026 15:33:55 +0100
From: Jan Kara <jack@suse.cz>
To: shaos <shawnq1@163.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [RFC PATCH v2 1/2] xattr: account for existing values on
 replacement
Message-ID: <tw3u2lzqvfjupr37p56ljkyxej65codwsh7g2q54jrbjdztdvo@lskt6wvw7glj>
References: <20261214055753.835121-1-shawnq1@163.com>
 <20261214055753.835121-2-shawnq1@163.com>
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
In-Reply-To: <20261214055753.835121-2-shawnq1@163.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[163.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 2C13C22049
X-Spam-Flag: NO

On Mon 14-12-26 05:57:52, shaos wrote:
> From: Shawn Shao <shawnq1@163.com>
> 
> Replacing a user.* xattr in simple_xattr_set_limited() charges the full
> new value and an additional xattr before the old value is looked up.
> At either limit, this can return -ENOSPC even when the resulting xattr
> count and value size remain within the limits.
> 
> Look up the old value while the caller serializes updates. Charge a
> count only for a new xattr and charge only the size increase for a
> replacement. Release reservations if simple_xattr_set() fails, and
> account for size decreases after a successful replacement.
> 
> Fixes: 4fbe9e78bb41 ("xattr: move user limits for xattrs to generic infra")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Hum, and is this a practical problem for you? Because frankly the
complications you are adding in this patch are not nice and it doesn't look
like running at the brink of xattr limits is really sensible setup anyway.
And you can always just delete the xattr and create it again...

								Honza

> ---
> Changes in v2:
> - Split the sockfs selftest into a separate patch.
> 
> Tested: sockfs replacement reproducer on Linux 7.4-rc6 baseline and fixed
> kernels.
> 
>  fs/xattr.c | 66 +++++++++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 53 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0acea1ad77a94..c58ef4b207563 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1511,6 +1511,17 @@ static inline void simple_xattr_limits_dec(struct simple_xattr_limits *limits,
>  	atomic_dec(&limits->nr_xattrs);
>  }
>  
> +static inline int simple_xattr_limits_inc_size(struct simple_xattr_limits *limits,
> +					       size_t size)
> +{
> +	if (atomic_add_return(size, &limits->xattr_size) <=
> +	    SIMPLE_XATTR_MAX_SIZE)
> +		return 0;
> +
> +	atomic_sub(size, &limits->xattr_size);
> +	return -ENOSPC;
> +}
> +
>  static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
>  					  size_t size)
>  {
> @@ -1519,11 +1530,11 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
>  		return -ENOSPC;
>  	}
>  
> -	if (atomic_add_return(size, &limits->xattr_size) <= SIMPLE_XATTR_MAX_SIZE)
> -		return 0;
> -
> -	simple_xattr_limits_dec(limits, size);
> -	return -ENOSPC;
> +	if (simple_xattr_limits_inc_size(limits, size)) {
> +		atomic_dec(&limits->nr_xattrs);
> +		return -ENOSPC;
> +	}
> +	return 0;
>  }
>  
>  /**
> @@ -1537,8 +1548,9 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
>   * @flags: XATTR_CREATE, XATTR_REPLACE, or 0
>   *
>   * Like simple_xattr_set(), but enforces per-inode count and total value size
> - * limits for user.* xattrs. Uses speculative pre-increment of the atomic
> - * counters to avoid races without requiring external locks.
> + * limits for user.* xattrs. New attributes are charged before insertion;
> + * replacements reserve only any increase in value size. As with
> + * simple_xattr_set(), callers must serialize writes to @xattrs.
>   *
>   * Return: On success zero is returned. On failure a negative error code is
>   * returned.
> @@ -1549,22 +1561,50 @@ int simple_xattr_set_limited(struct simple_xattr_cache *cache, struct list_head
>  			     size_t size, int flags)
>  {
>  	struct simple_xattr *old_xattr;
> -	int ret;
> +	size_t reserved_size = 0;
> +	bool reserved_count = false;
> +	int old_size, ret;
>  
>  	if (value) {
> -		ret = simple_xattr_limits_inc(limits, size);
> -		if (ret)
> -			return ret;
> +		old_size = simple_xattr_get(cache, xattrs, name, NULL, 0);
> +		if (old_size >= 0) {
> +			if (flags & XATTR_CREATE)
> +				return -EEXIST;
> +
> +			if (size > old_size) {
> +				reserved_size = size - old_size;
> +				ret = simple_xattr_limits_inc_size(limits,
> +								   reserved_size);
> +				if (ret)
> +					return ret;
> +			}
> +		} else {
> +			if (old_size != -ENODATA)
> +				return old_size;
> +			if (flags & XATTR_REPLACE)
> +				return -ENODATA;
> +
> +			ret = simple_xattr_limits_inc(limits, size);
> +			if (ret)
> +				return ret;
> +			reserved_size = size;
> +			reserved_count = true;
> +		}
>  	}
>  
>  	old_xattr = simple_xattr_set(cache, xattrs, name, value, size, flags);
>  	if (IS_ERR(old_xattr)) {
> -		if (value)
> +		if (reserved_count)
>  			simple_xattr_limits_dec(limits, size);
> +		else if (reserved_size)
> +			atomic_sub(reserved_size, &limits->xattr_size);
>  		return PTR_ERR(old_xattr);
>  	}
>  	if (old_xattr) {
> -		simple_xattr_limits_dec(limits, old_xattr->size);
> +		if (!value)
> +			simple_xattr_limits_dec(limits, old_xattr->size);
> +		else if (size < old_xattr->size)
> +			atomic_sub(old_xattr->size - size, &limits->xattr_size);
>  		simple_xattr_free_rcu(old_xattr);
>  	}
>  	return 0;
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
