Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252814;
	b=JVbNlay6k6VrR19yd1ZUHHeBZ1/KGz1qCgNAmrcNOTVJLBoQLcsJulSicyXZS5FXaPZK
	 ZPhBzD409+4KI0g0S5ZrJhsbj1in8LxFZFC1+av+1H1LsxVr+IcYCa/Ffvv0ZdIqr/LCr
	 owMwiFC5zaj6bFpHfsqto3cienNMSdgCissyCqbYgb6rjpUAPyU0DhndE3jsHBe/joiJA
	 0C6y+tDHwC+Pl14ionrvplaQEJqsCJigkGnBFRlsDF7WExMrEmc+QUIsXBv5RJMYevDpS
	 +mQDgoHsCiyr+xkbn+SbSNpnMmb3iGClF4UuUcD4OH3r/8S7SowJsr/CWXBjQjHhc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252814;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=S6/ezTaXyK1xtmv1BEzRbiu9mcl5wuwK1y8RsMJVrzIEbhHkEZS/K0ukIgFgss2R1VHp
	 HjO+6IOsfatbhuzrRWaxzz5SAdOOp0buGKlduyEsXubff5NVTDK6OtpSf+nXW1kHnFHHc
	 DSQ5IjrU3J2CjS0/j+DLBC4/5RP62CGVQjIZ7PF0B8GCqx7zS7eW6t93ydiw1V4ZT/mh0
	 2Ol3bPDH5FGwOrrvUbnLfMvqJhN4Gf5ug9WswAlvcPjaXP6RpvFuk0GPtyscOT5vIa8i7
	 9YoFW0QFM1R9YZkNxn/TlH40yeBwwno4kQ0JAwxHsYHTawEsvr0XPD/RYN1ZCgx/ZDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32F1606A31D;
	Mon, 14 Dec 2026 12:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BCD691F78A;
	Mon, 14 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797252811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=DSr4JE7SmOKTRLzTJcwb02Zy3rUeum2GWZW/aTjthh3IpSOBXGhwo37Ymg5jysWUMHEd01
	5WVQ0idYeJsCmCcvlk6JM8pg94r/TiSLCtHRyaeYrG1kjfCSsLjhG48bmca3A/BilXTqNH
	RDIxrOFTunw/BNMfWvs7ig7vMUNbh+o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797252811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=rnYWcbAolvYve1JpgeUcHwBa/84tdVTaV8bvo+GesOcAHXDGlfhr55CRoPojQQp+4KftcI
	P/11XBP3odbnxmCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=rnYWcbAo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797252811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=DSr4JE7SmOKTRLzTJcwb02Zy3rUeum2GWZW/aTjthh3IpSOBXGhwo37Ymg5jysWUMHEd01
	5WVQ0idYeJsCmCcvlk6JM8pg94r/TiSLCtHRyaeYrG1kjfCSsLjhG48bmca3A/BilXTqNH
	RDIxrOFTunw/BNMfWvs7ig7vMUNbh+o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797252811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=rnYWcbAolvYve1JpgeUcHwBa/84tdVTaV8bvo+GesOcAHXDGlfhr55CRoPojQQp+4KftcI
	P/11XBP3odbnxmCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8CC5613353;
	Mon, 14 Dec 2026 12:53:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id patHGcvmH2tuVwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 12:53:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 133AFFEF06; Mon, 14 Dec 2026 13:53:31 +0100 (CET)
Date: Mon, 14 Dec 2026 13:53:31 +0100
From: Jan Kara <jack@suse.cz>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit overflow in
 node_dirty_limit()
Message-ID: <q2x2m4rzlchayhfbxhhuixg6yipjsylj6kfooxcs2qerqhgewv@znc5ymc2yov5>
References: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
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
In-Reply-To: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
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
	FREEMAIL_TO(0.00)[qq.com];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FREEMAIL_ENVRCPT(0.00)[qq.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,qq.com:email];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: BCD691F78A
X-Spam-Flag: NO

On Mon 14-12-26 18:14:26, Jingyi Sun wrote:
> In node_dirty_limit(), when vm_dirty_bytes is set, the expression
> DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) * node_memory /
> global_dirtyable_memory() multiplies two page counts in unsigned long
> arithmetic before dividing.
> 
> On 32-bit systems (including single-node UMA machines, since
> node_dirty_ok() is called from get_page_from_freelist()), even modest
> configurations overflow 32-bit unsigned long. For example, with
> 200,000 dirtyable pages (~800 MiB) and vm.dirty_bytes = 100 MiB
> (25,600 pages), 25,600 * 200,000 wraps modulo 2^32 and yields 4,125
> pages (~16 MiB) instead of 25,600 pages (and can collapse to 0 when
> the product is near a multiple of 2^32).
> 
> Use mul_u64_u64_div_u64() to avoid intermediate multiplication
> overflow on both 32-bit and 64-bit architectures.
> 
> Fixes: a756cf590853 ("mm: try to distribute dirty pages fairly across zones")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

OK, as I've checked the cost of this should be acceptable if the product is
< 2^64 so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/page-writeback.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..e2ee17f18f81 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -441,8 +441,8 @@ static unsigned long node_dirty_limit(struct pglist_data *pgdat)
>  	unsigned long dirty;
>  
>  	if (vm_dirty_bytes)
> -		dirty = DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) *
> -			node_memory / global_dirtyable_memory();
> +		dirty = mul_u64_u64_div_u64(DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE),
> +					    node_memory, global_dirtyable_memory());
>  	else
>  		dirty = vm_dirty_ratio * node_memory / 100;
>  
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
