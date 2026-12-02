Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220999;
	b=kOsWHYm8QfO4IiBz5OR/uOhPIfth4u/gwb1s//TkceZJhOkDNpCu+m21u4NdBfuVymg2
	 jtRi0MbkCASNN+6oZsKzfLLa9fsJOH6rBEX9I4fgeccb63wRKouNIt5lTuAKfIdfRF/jz
	 p7bRHq0v+riX5SbL5mbJenTEZMM8DZFXmSpbXhiE8IEVTiaq9vTKH4wppnNnRxMKiQfnj
	 lF+XwTquaxtwQOj2zL6wtY/GkFP4jU3QxzVZUxWfJjVNZTbyhKWCjxq0JdQIYSq1qtOhg
	 /apxfgstrteBnwlTWIj3BmAVEIypHbtbGfRg1MCZPMDWiJ4tJWLmgcUtKyB7qs15O4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220999;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=lppfGvCGwR3WnaFuFiqJ6Ri1hMRkbSeKY65pL9suphc=;
	b=NapQXMS/yNcU6TFcffL3zgVN/1SxntheiERKBaK7HfZEIdMuqdJu4cEujcfUJqFtyAvg
	 ICD7rGQmjdedU6eKtNfU7lgETD9FPxybh3I/1Aw2gpz8CB6PjCFBt3xo9sGDrhorKZCHG
	 GOIsqU6XOcmGyglLqgp9V0QS723FAObbS5k4xMQVI4G+TNSVrYP/0cwDZyAynl7RpXF2/
	 G124UvK6/JInVKuKrQFvC0uMiM2mMbrchnOWfay7+hrZxwbDi9gRRgPDWQhPlfVJO1cNi
	 +CzIgOUaHLxvA1olij7vaP9o8J7syhU2QW5tu7XAqf2U7opp41n8W8gsJXJMwuPi3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="F6/fVbjH";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HscdHniH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=g06G6GS0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tGD0LEIM;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938D7606A31A;
	Wed,  2 Dec 2026 14:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=F6/fVbjH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HscdHniH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=g06G6GS0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tGD0LEIM
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5D72D22571;
	Wed,  2 Dec 2026 14:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796220990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lppfGvCGwR3WnaFuFiqJ6Ri1hMRkbSeKY65pL9suphc=;
	b=F6/fVbjHt8fojrfAUCGnl15+tamzHIFXJPculsV2mIz5pMA15u4POIrukVv0V1C9vixlFn
	OqSfNnnNeWBF21z6Ln76Hb1EvrrhyXmrHF85UHN7r+bpZC8I/YzZ6NQ7WJLBwSst2jT7nJ
	aN3i8HHNdOQTCOfA9/bru8GFzi1wt44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796220990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lppfGvCGwR3WnaFuFiqJ6Ri1hMRkbSeKY65pL9suphc=;
	b=HscdHniHymaWa8Ww4yfhdpk9HjC2xhuuq5tC4w8QoCqVvQKHH98rz8l/BJj4QcdxDCQD9G
	JG7ux+DqaiarMPCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=g06G6GS0;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=tGD0LEIM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796220989; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lppfGvCGwR3WnaFuFiqJ6Ri1hMRkbSeKY65pL9suphc=;
	b=g06G6GS0+/YKfp1ua0itVSQrGBIfUn2aozksmoyTuYi9LpIp7X7gDwjLebXU9qJmQ1iM+h
	Q25or3a+Em1zRLe3WAoZTCVDYApDYnp1rUHdJ8FGUTM2iTwD4a+eEsbuZpQve0utaIyYNA
	7zGoaLh1xkFMMBGHyiDX+5Jqx364vcM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796220989;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lppfGvCGwR3WnaFuFiqJ6Ri1hMRkbSeKY65pL9suphc=;
	b=tGD0LEIM9K0Rdy0Hs4LRUp8y93ND6bieSISiah9LpBKMzx+Y3TKoLouzz+0dknOSbDgAh0
	d93hc/xg/yoQ2gCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 34D301348F;
	Wed,  2 Dec 2026 14:16:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HPWTBD0oEGtyVAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:16:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 82C768D3B6; Wed, 02 Dec 2026 15:16:24 +0100 (CET)
Date: Wed, 2 Dec 2026 15:16:24 +0100
From: Jan Kara <jack@suse.cz>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: Re: [RFC PATCH v2 08/22] isofs: Use PAGE_SIZE_MAX for
 zisofs_sink_page
Message-ID: <fd6pkejw2f3zzbxtbwlcs6fw2rwwfw47hqbh2drlyrwo27vlr5@ov7dcryb2xer>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
 <20261202031533.1665444-9-ericcurtin17@gmail.com>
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
In-Reply-To: <20261202031533.1665444-9-ericcurtin17@gmail.com>
X-Rspamd-Queue-Id: 5D72D22571
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:dkim,suse.cz:email,docker.com:email]
X-Spam-Score: -13.01

On Wed 02-12-26 03:15:11, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
> 
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot size the static zisofs_sink_page[] array.
> 
> Size the array with PAGE_SIZE_MAX so that it can absorb a full page for
> any supported page size.
> 
> No functional change for compile-time page sizes.
> 
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>

Looks ok. Feel free to add:

Acked-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/isofs/compress.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/isofs/compress.c b/fs/isofs/compress.c
> index 2d23abaeb874..66cc6e36526c 100644
> --- a/fs/isofs/compress.c
> +++ b/fs/isofs/compress.c
> @@ -23,7 +23,7 @@
>  #include "zisofs.h"
>  
>  /* This should probably be global. */
> -static char zisofs_sink_page[PAGE_SIZE];
> +static char zisofs_sink_page[PAGE_SIZE_MAX];
>  
>  /*
>   * This contains the zlib memory allocation and the mutex for the
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
