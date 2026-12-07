Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664367;
	b=avhlY+nD8b75oJZXHiFtgmZhbHNEuv+YJHRDxrV3sfVDDQs7oM7u/0VJ9u1sWxpwKf0X
	 uqRMsLEc7UG+gs977gFxo9XEGaqbNW19SXQL3uJPyYcpDQrAavJfm/fxYK4vrgpZjeMb4
	 ZFFnw0cfyoP//LuaQSqY2IN6iSvV8D8G3ear8ixOOND4lAUIyl+C+IfXU8ArT9pPMQXD4
	 xbk1NHouvOjSLSw3K+7cCDQUiPo+bfG5KrPnCzg926UcT1ZQgIHBYjrif3V5JZLWBQbPN
	 2/tziFdp2QzNi+UMu61DsCOPML6RhNUNG6kq9zN2gJvP+QzKvRe89mkfCWIXcP0bHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664367;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=lqdX0pws3dFCJ1UbcJfgW2YJstC+O08iX/eLtzhBxAE=;
	b=nEM6BsXGIfIwBJTOIBGorYVGgjzBN20bXau/zHKlxicQoGESk9k9rOVYe7TFRJqchG7r
	 P/fEtz4dGmu7M48qAW1IC0HcUtzHXHN7IhVtJHxocFWhBxPtY8MVlMCV6Cjxe/BpCialp
	 w9tFfOFJVxREXTj3Xu9ZMi6WQffPyDGBLYgnB7Mc5cTbjCM+mJAnoGKLG35PytAMktpHC
	 j/IqEI1LcGG2zwynBo7rXgv0pBLJsUGMHWXxZ3OWfRUG+H4rE5lEbCAK2uRdBlpShCxDp
	 QHSJPuT0NKDSo+fA+yETL4oN14YxowEf9YTmOQTmbgB6+BR7TouSMFlbqfLGzD8OEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kEMALeHC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xw5nWL9k;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kEMALeHC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xw5nWL9k;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CED0606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 17:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CED0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kEMALeHC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xw5nWL9k;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kEMALeHC;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xw5nWL9k
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 55B431FCED;
	Mon,  7 Dec 2026 17:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796664364; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lqdX0pws3dFCJ1UbcJfgW2YJstC+O08iX/eLtzhBxAE=;
	b=kEMALeHCl1iymacZ/r7aXZqfL12U1vN+czD8Jzm8YNcNkgPwVBcnyOVn4YmNqxOUh2Jhmw
	xKpgZx1xPpVyozOvbZ/qsiyRWr3M6HbeCMfl1W1gkV4OQuIE8olzEa6gJjUT2/BUucf6Dy
	jaK05Xsg7HixXPQFDSijJLcduw/Vp6w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796664364;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lqdX0pws3dFCJ1UbcJfgW2YJstC+O08iX/eLtzhBxAE=;
	b=Xw5nWL9koBz8GBLbDiTLx4O4PehZjbP9PBqWPx6Meqc3gPJupoU7dCB3Lp10CyDTS3PKdn
	BUhhDXdFw19zJYDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796664364; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lqdX0pws3dFCJ1UbcJfgW2YJstC+O08iX/eLtzhBxAE=;
	b=kEMALeHCl1iymacZ/r7aXZqfL12U1vN+czD8Jzm8YNcNkgPwVBcnyOVn4YmNqxOUh2Jhmw
	xKpgZx1xPpVyozOvbZ/qsiyRWr3M6HbeCMfl1W1gkV4OQuIE8olzEa6gJjUT2/BUucf6Dy
	jaK05Xsg7HixXPQFDSijJLcduw/Vp6w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796664364;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lqdX0pws3dFCJ1UbcJfgW2YJstC+O08iX/eLtzhBxAE=;
	b=Xw5nWL9koBz8GBLbDiTLx4O4PehZjbP9PBqWPx6Meqc3gPJupoU7dCB3Lp10CyDTS3PKdn
	BUhhDXdFw19zJYDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 358551352B;
	Mon,  7 Dec 2026 17:26:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id z2EWByzsFmthIAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 17:26:04 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8C358B043F; Mon, 07 Dec 2026 18:26:03 +0100 (CET)
Date: Mon, 7 Dec 2026 18:26:03 +0100
From: Jan Kara <jack@suse.cz>
To: Xavier Xia <xavier.qyxia@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fs: mpage: account cgroup ownership after the folio is
 added to the bio
Message-ID: <7hky4pvqa2iajrnm4c7a66incitfthay4v6j4bz7mpt7jzgbpe@lju3zwqygrmj>
References: <20261204144441.864090-1-xavier.qyxia@gmail.com>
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
In-Reply-To: <20261204144441.864090-1-xavier.qyxia@gmail.com>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.com:email]
X-Spam-Score: -11.30
X-Spam-Level: 
X-Spam-Flag: NO

On Fri 04-12-26 22:44:40, Xavier Xia wrote:
> mpage_write_folio() accounts the folio before trying to add it to the
> bio.  When bio_add_folio() fails, the bio is submitted and the folio is
> retried from alloc_new, which accounts the same folio again.  A folio
> that needs several attempts is therefore counted several times in the
> round's cgroup ownership arbitration.
> 
> Account the folio after bio_add_folio() succeeded.  Failed attempts no
> longer contribute, successful ones contribute exactly once, and the
> bio submission order is unchanged.
> 
> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/mpage.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/mpage.c b/fs/mpage.c
> index f02d8ebd72af..acf18cb8f342 100644
> --- a/fs/mpage.c
> +++ b/fs/mpage.c
> @@ -607,12 +607,12 @@ static int mpage_write_folio(struct writeback_control *wbc, struct folio *folio,
>  	 * the confused fail path above (OOM) will be very confused when
>  	 * it finds all bh marked clean (i.e. it will not write anything)
>  	 */
> -	wbc_account_cgroup_owner(wbc, folio, folio_size(folio));
>  	length = first_unmapped << blkbits;
>  	if (!bio_add_folio(bio, folio, length, 0)) {
>  		bio = mpage_bio_submit_write(bio);
>  		goto alloc_new;
>  	}
> +	wbc_account_cgroup_owner(wbc, folio, folio_size(folio));
>  
>  	clean_buffers(folio, first_unmapped);
>  
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
