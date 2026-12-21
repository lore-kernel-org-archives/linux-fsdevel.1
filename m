Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863282;
	b=4QKWRIdTYQrbT6GO4hLcePJL8rCftQ0LQWtnJKJ5HVmZ//uS8Ya2buU2M9htsLzKbPHF
	 1ujMOBchcdXhOW84//MEugY7MaGowx0vW81ejzD5/Onx27ia8dZIG5WWs98DaL78/1gM/
	 gXVb4Q0VjX5CsmQRjCYnB4nrpqPlt/410xUkOfqyqM9ukp5AA1Eli8zm2x0e5AMR6HuS+
	 o2Mdu/LbMKTeyAd1mritB0KPvfipVrvakii/CqkS4UglfuyjJVQnzYP6WZeNg5vFevaF5
	 VJqqLPruhKZKH1uLgwe2985/rrpSIt9Hxo5RSLDmhBlfvAQErFjF/l03KBqF6pG/SnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863282;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=JtrXteTgsY+DMCrzHsWzKAiGZUxk8ZNTXllOhVa7NAA=;
	b=q6yXJYHlFc8t+WlXx2UchAIt6hjDN5iDlLOCB+qGH42qB+9dD5owtoVmScA/BmgkVdCx
	 GkbwRu/Cs2fnOq2DH11v3t0KlfIQNn7hCLFA2fHWh7BAZx2zKMSWdkyeSZ+ImkSSj4k2N
	 xWZUExMCZ0n0r9mwsYoHV+0KIYTDLKHGoBCuh09uArnqNu7YRspjZOu2j0EKw2NsQtwwX
	 zA9gGdgm4AHRL3eJHP9WoZv4qr+lAYHYJFwkU3oyoqHQLXvmVvomEWpnv1uqpXnLEu76X
	 m10VNycB+0HEy/Utf8uDWvZYjZ2v0/V3cHM51mJuSZDiGx1cGIe5vsdYndjVI17U/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=B68Xm3iL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=isz1mslp;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FjlNuHYH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="MH0/E3xz";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3766F606A31A;
	Mon, 21 Dec 2026 14:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3766F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=B68Xm3iL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=isz1mslp;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FjlNuHYH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MH0/E3xz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E31E41FBAF;
	Mon, 21 Dec 2026 14:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797863280; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JtrXteTgsY+DMCrzHsWzKAiGZUxk8ZNTXllOhVa7NAA=;
	b=B68Xm3iLJiSvjBj9JWH5VNCLWBunjHzWXGIpBQbKM/crbnYsnOwdt09tBYHKwYxBJrZwar
	4atFfA8RLWc6hQEsanMlw8MzMRMzLtqo+ZKCgwzUZFM9Lc7c0APm5qn8IHNGRi3fS2hUPc
	KuZ013qzmFylzixj5CVJH9t7BzM94X4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797863280;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JtrXteTgsY+DMCrzHsWzKAiGZUxk8ZNTXllOhVa7NAA=;
	b=isz1mslptMC7lrP+P4zRC7VuFUX2yyynWQdn2hl2vaVtSB67wVrIirHItknVrx1XtYpdzV
	TkMe318P2IeLEQDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=FjlNuHYH;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="MH0/E3xz"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797863278; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JtrXteTgsY+DMCrzHsWzKAiGZUxk8ZNTXllOhVa7NAA=;
	b=FjlNuHYHAP3pZYmkczRNvzfRQPXjkA/z+LwEfLBFZzCfYjTwq/tsF02AXekmJN54nlGlAc
	NjHVdW2BInkZQg/Ms2UB0485Miyru8De6pYRjkQj5fgE9Z9aOYZLDwMLDXCuXSQ5pM1bmU
	zREwTCzZzItslwQSFv0wHzNZViBhSmM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797863278;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JtrXteTgsY+DMCrzHsWzKAiGZUxk8ZNTXllOhVa7NAA=;
	b=MH0/E3xzuCoZoOBR37gWP2Ls89ILq5Bsnwee1HNJI7RKMbE4tup6TlwrMy9NpWAwHmVZr+
	oQs3Y4zcSquebYDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D388A1339F;
	Mon, 21 Dec 2026 14:27:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id l5q5Mm43KWtVEwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:27:58 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8E2A1192620; Mon, 21 Dec 2026 15:27:58 +0100 (CET)
Date: Mon, 21 Dec 2026 15:27:58 +0100
From: Jan Kara <jack@suse.cz>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] writeback: limit dirtytime_expire_seconds to INT_MAX
 / HZ
Message-ID: <dycxciqwm5fusnnwv7qt3pemr7jopu7ntjccwzbnicv5t3dx4t@26zdh4lwczjz>
References: <20261219091721.1075000-1-flashhhhha@gmail.com>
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
In-Reply-To: <20261219091721.1075000-1-flashhhhha@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: E31E41FBAF
X-Spam-Flag: NO

On Sat 19-12-26 17:17:21, Yingjie Wang wrote:
> vm.dirtytime_expire_seconds accepts 0 to INT_MAX, but its users convert
> it to jiffies as dirtytime_expire_interval * HZ in unsigned int. Above
> UINT_MAX / HZ seconds the product wraps, and inodes with dirty
> timestamps are written back more often than the setting asks for.
> 
> Reject values above INT_MAX / HZ seconds (2147483 with HZ=1000, about
> 24.9 days), so that the conversion fits in an int. Writing a larger
> value now fails with -EINVAL.
> 
> Suggested-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> v2: limit the sysctl instead of changing the conversion, as Jan
> suggested. Dropped the Fixes and stable tags.
> v1: https://lore.kernel.org/all/20261218151451.838531-1-flashhhhha@gmail.com/
> 
> Tested on x86-64 (HZ=1000) in QEMU: 2147483 is accepted, larger values
> fail with -EINVAL and keep the old value, and 0, 1 and 30 behave as
> before. Also built fs/fs-writeback.o for i386 with W=1.
> 
>  fs/fs-writeback.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 122a02cc446d..f05ea4e025c5 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -2670,6 +2670,9 @@ static int dirtytime_interval_handler(const struct ctl_table *table, int write,
>  	return ret;
>  }
>  
> +/* dirtytime_expire_interval * HZ must fit in an int */
> +static const int dirtytime_expire_max = INT_MAX / HZ;
> +
>  static const struct ctl_table vm_fs_writeback_table[] = {
>  	{
>  		.procname	= "dirtytime_expire_seconds",
> @@ -2678,6 +2681,7 @@ static const struct ctl_table vm_fs_writeback_table[] = {
>  		.mode		= 0644,
>  		.proc_handler	= dirtytime_interval_handler,
>  		.extra1		= SYSCTL_ZERO,
> +		.extra2		= (void *)&dirtytime_expire_max,
>  	},
>  };
>  
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
