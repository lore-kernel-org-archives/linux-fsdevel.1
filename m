Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665067;
	b=2oXKLqxjHKTE4DXyPl99TdYBzp9/HGftOSDuM8hGzoEKTvW0BYvgqxzh3fNd0/03sGvQ
	 W6mq9W8Oue+vMlWk5HJs9FdpbHZoUAXiYAhJbWGs8wS2F+afl3qGsuT6W30t8QfdfZ7OI
	 pmGEcmlofVAX6HhvnwJd/PCB45UAGb3PDIlOor+nDxuw+jk9QTF26zWle/TlMYHXDtYDH
	 GZeDPtrGPLMNZaf99yjc17PZNKbvQTAEoG29z5o5Ok7SCEOrMktzmIrpgHUAxbf7NIG37
	 gtVbqcRsvhrsVQZbBgnAf91V2LOW9HhmPJjrNKPLZzHSeCYAAjkMihRtmzaHrUwqQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665067;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=NwkMd3QiCx5obIMhXtJPGCza0c/zvkG+i8yzvpxE76g=;
	b=4mzhrN99y4N1tATfDxyTHoRVuuURMjQ80HaTFgsZaEIDGHmmx0dM7hGBRLDlbAigOS5X
	 KUOXgaofBilThkHzJvUYVWlTgUOVhftGBvrZaJ8cIqbgAniRC+c7vEthhYNTOAG1NDNyy
	 TK8Dsj2oOXPbBN4vgq6BpGnDN6orpVf5/xWuY1sqDodopFNAEk8Gd7ijzWZU5a0c5ciGx
	 1W3vjslVOxAo3GusyRcFMMXBotw43H7dy7EcV5pEcnqEWMYZ9PCdMhfRm0EEJDsnn7JBl
	 cSDlnCNKZIadggwFVFeWPbeHFSHwYm0gBnU3CTUp0X9knMWgO+y/QmZYn2A4FWH3l+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jGpD7GI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kNux+kJ0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jGpD7GI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kNux+kJ0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804E2606A31D;
	Mon,  7 Dec 2026 17:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jGpD7GI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kNux+kJ0;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jGpD7GI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kNux+kJ0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B3F021FCF4;
	Mon,  7 Dec 2026 17:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796665064; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwkMd3QiCx5obIMhXtJPGCza0c/zvkG+i8yzvpxE76g=;
	b=0jGpD7GI/+L5DnbX7DxdUsb0TDcChY5ev6oCuAgoHTyyK/4ZtycI4VHL4RJu2KmjSkpzkX
	jW8H7B+OZoKazKCycLrSc/J+2R4Htf45N8EAJUcY6LLcDTW7vAHBX7FAI7JS0T7NB+EGev
	mkAAIP3hwDwKFxDHRlQEoIkIuqNliK4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796665064;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwkMd3QiCx5obIMhXtJPGCza0c/zvkG+i8yzvpxE76g=;
	b=kNux+kJ0g4zMCs7yv+5UiWHW1WeU1zLO4sOUtav/V4ApE3j7xFMfpzi167t6zxir6vRUPL
	/7tV4rNcJTHvAjAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796665064; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwkMd3QiCx5obIMhXtJPGCza0c/zvkG+i8yzvpxE76g=;
	b=0jGpD7GI/+L5DnbX7DxdUsb0TDcChY5ev6oCuAgoHTyyK/4ZtycI4VHL4RJu2KmjSkpzkX
	jW8H7B+OZoKazKCycLrSc/J+2R4Htf45N8EAJUcY6LLcDTW7vAHBX7FAI7JS0T7NB+EGev
	mkAAIP3hwDwKFxDHRlQEoIkIuqNliK4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796665064;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NwkMd3QiCx5obIMhXtJPGCza0c/zvkG+i8yzvpxE76g=;
	b=kNux+kJ0g4zMCs7yv+5UiWHW1WeU1zLO4sOUtav/V4ApE3j7xFMfpzi167t6zxir6vRUPL
	/7tV4rNcJTHvAjAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 85A53134C6;
	Mon,  7 Dec 2026 17:37:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Bn71BOjuFmuRLAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 17:37:44 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id B89A0B044B; Mon, 07 Dec 2026 18:37:35 +0100 (CET)
Date: Mon, 7 Dec 2026 18:37:35 +0100
From: Jan Kara <jack@suse.cz>
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
Message-ID: <dxrypi6sfjh5mxmuq2mvtroezrddnlfce67niokjnbyb2xj2v4@qpapu5ddlw2a>
References: <20261206214429.50817-1-mjguzik@gmail.com>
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
In-Reply-To: <20261206214429.50817-1-mjguzik@gmail.com>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sun 06-12-26 22:44:28, Mateusz Guzik wrote:
> Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
> Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/filesystems.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/filesystems.c b/fs/filesystems.c
> index a09f4fd95ac0..319fd02e1667 100644
> --- a/fs/filesystems.c
> +++ b/fs/filesystems.c
> @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
>  
>  	lockdep_assert_held_write(&file_systems_lock);
>  	file_systems_gen++;
> -	old = rcu_replace_pointer(file_systems_string, NULL,
> +	old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
>  			   lockdep_is_held(&file_systems_lock));
>  	if (old)
>  		kfree_rcu(old, rcu);
> @@ -283,7 +283,8 @@ static __cold noinline int regen_filesystems_string(void)
>  	new->string[newlen] = '\0';
>  
>  	spin_lock(&file_systems_lock);
> -	old = file_systems_string;
> +	old = rcu_dereference_protected(file_systems_string,
> +					lockdep_is_held(&file_systems_lock));
>  
>  	/*
>  	 * Did someone beat us to it?
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
