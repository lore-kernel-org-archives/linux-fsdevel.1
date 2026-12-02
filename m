Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213901;
	b=H+nhx1wGJyHjAI0dvkjpztsJfrqx2NnQJ3gqWpOQC2BQAz4IRPuzXJNw3oxsjbXb8663
	 7H7pOcUR9za4D9XrdO2VhQ43jokVg7eVOuqVjC3CVN4ebJDChiEAeJYaeYKdMXff8ALgP
	 fBpTqEuA88H4ZrHdCVuNQ7PRFdpvpn8gWRjLODszGZ0wcoo5LrvUxLwEP836XcgzYKOf8
	 IVhRkdF1BH9txgXhnMI7bvGQsrOkZzPn2SXPlM4prgPSJxgVdRJN4ayW/nnYzFXo9gsh0
	 onTNlE9xXO+7y1EZ7IETcI4n+UU9F51aOsbvXbwExrL2ZSyCdsfCiymR4JEtEOf7pxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213901;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=++8RBlYoUGgRiZLgiT0pwBYL0NHWCSJxvA5hJ+aW2a0=;
	b=VmePUn65I1dnWJS0xctl8+MEyqprcKT6su/8ZN5ougEDOHdXfN6nncq4JcTWmru0yVn4
	 /iUVh+dzvCPZPlEnGjGXaYI7jIL131drvt0v6X6ajFasrvXo9qi79Sgukj9gxQIZvqZ4Z
	 r4jDX6P7872qqQLkY1hlYZ0fpVkYcSH9/Q2wvZlkSW7mykWoBKL9EWG1ZTUluYSIYcPfF
	 m3Xo3YMqTZ0ziDMIoFzKXq+7WfDYex3aVDYhTXtI41a/GTAQn2NtKZwKedkP/PvHyx1kK
	 3NiE5vxAQZp5BRnRpxDofybmtlIpm6vzW9TN6ksQNNTIHu7m8xQI0bmy7Z6oBCCAI7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aU1E9LS5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Whg34qVw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aU1E9LS5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Whg34qVw;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365C9606A335;
	Wed,  2 Dec 2026 12:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365C9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aU1E9LS5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Whg34qVw;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aU1E9LS5;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Whg34qVw
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 033822212F;
	Wed,  2 Dec 2026 12:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=++8RBlYoUGgRiZLgiT0pwBYL0NHWCSJxvA5hJ+aW2a0=;
	b=aU1E9LS5Lsmf2LeSOpnM5CLjm+6ogfL79eJs+RPx6UcGebZxNosCyxv5GIp1E9rZOv0Mjk
	3dvAQshFAagmsXeDI5P2DaVSjc4J+KHYyZlqpXtk07eUvD934cjIuLUukRRw98qZZMMDdO
	ifmI70gU3305bu+BTJ/4BxDW6taue0k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213899;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=++8RBlYoUGgRiZLgiT0pwBYL0NHWCSJxvA5hJ+aW2a0=;
	b=Whg34qVwULtlaxlJSVY/JPj1W1hmNiIIOlfNffUeUbr2PkDseMBswNZ/dw/miAEU7rPyyG
	dzS02enZ/8Jh2LCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=aU1E9LS5;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Whg34qVw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=++8RBlYoUGgRiZLgiT0pwBYL0NHWCSJxvA5hJ+aW2a0=;
	b=aU1E9LS5Lsmf2LeSOpnM5CLjm+6ogfL79eJs+RPx6UcGebZxNosCyxv5GIp1E9rZOv0Mjk
	3dvAQshFAagmsXeDI5P2DaVSjc4J+KHYyZlqpXtk07eUvD934cjIuLUukRRw98qZZMMDdO
	ifmI70gU3305bu+BTJ/4BxDW6taue0k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213899;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=++8RBlYoUGgRiZLgiT0pwBYL0NHWCSJxvA5hJ+aW2a0=;
	b=Whg34qVwULtlaxlJSVY/JPj1W1hmNiIIOlfNffUeUbr2PkDseMBswNZ/dw/miAEU7rPyyG
	dzS02enZ/8Jh2LCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CED4D1348F;
	Wed,  2 Dec 2026 12:18:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id IimSKooMEGvuWgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 12:18:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5A77E8D37B; Wed, 02 Dec 2026 13:18:18 +0100 (CET)
Date: Wed, 2 Dec 2026 13:18:18 +0100
From: Jan Kara <jack@suse.cz>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Eric Sandeen <sandeen@redhat.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: parse umask, mode and dmode as octal again
Message-ID: <hwr44oqdt2v45occbf4sypx5srux3lr3gyvmzpnv5pwl3nuads@zsg2rjkjum6r>
References: <20261202002227.71885-1-evanfengff@gmail.com>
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
In-Reply-To: <20261202002227.71885-1-evanfengff@gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 033822212F

On Tue 01-12-26 16:22:27, Yifan Feng wrote:
> Before the conversion to the new mount API these three options were
> parsed with match_octal().  Now they are fsparam_u32, which takes a
> number without a leading zero as decimal.  So mode=644,dmode=755 gives
> files the permissions 0204 and directories 0363.
> 
> udf_show_options() prints the values in octal without a leading zero,
> so they are also read back as other values.  mount(8) passes the
> options of /proc/mounts again when it is given the mount point only,
> and every such remount changes the permissions:
> 
>   # mount -o umask=022 /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,relatime,umask=22,iocharset=utf8
>   # mount -o remount,noatime /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,noatime,umask=26,iocharset=utf8
> 
> Use fsparam_u32oct for the three options.
> 
> Fixes: c4e89cc674ac ("udf: convert to new mount API")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Thanks! I've added the patch to my tree.

								Honza

> ---
> Tested in QEMU with mount(8) from util-linux 2.38.1. umask=8 and mode=0x1a4 are rejected again, as before the conversion. The checkpatch warnings are the existing style of the table.
> Found and written with the help of an AI coding assistant.
> 
>  fs/udf/super.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/udf/super.c b/fs/udf/super.c
> index a81a8509524a..5a07271b9745 100644
> --- a/fs/udf/super.c
> +++ b/fs/udf/super.c
> @@ -502,7 +502,7 @@ static const struct fs_parameter_spec udf_param_spec[] = {
>  	fsparam_flag	("longad",		Opt_longad),
>  	fsparam_string	("gid",			Opt_gid),
>  	fsparam_string	("uid",			Opt_uid),
> -	fsparam_u32	("umask",		Opt_umask),
> +	fsparam_u32oct	("umask",		Opt_umask),
>  	fsparam_u32	("session",		Opt_session),
>  	fsparam_u32	("lastblock",		Opt_lastblock),
>  	fsparam_u32	("anchor",		Opt_anchor),
> @@ -512,8 +512,8 @@ static const struct fs_parameter_spec udf_param_spec[] = {
>  	fsparam_u32	("rootdir",		Opt_rootdir),
>  	fsparam_flag	("utf8",		Opt_utf8),
>  	fsparam_string	("iocharset",		Opt_iocharset),
> -	fsparam_u32	("mode",		Opt_fmode),
> -	fsparam_u32	("dmode",		Opt_dmode),
> +	fsparam_u32oct	("mode",		Opt_fmode),
> +	fsparam_u32oct	("dmode",		Opt_dmode),
>  	{}
>   };
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> -- 
> 2.39.3 (Apple Git-146)
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
