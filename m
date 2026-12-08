Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740558;
	b=Q7It/fFPS2FvxC9Rq6X3DKkK2fFr4RJ9GltMDSU4UW5RjGrO7K+WCYejJW16oAjx8Q2E
	 5CdZK7jji7n0i+zNs1BEozByDB7v33auA2CTXwiKR8mgrCWiozkes2zGWRQat0UNPFHhb
	 InMegInuXATi6V0jqbmU2WaqDsveVahSaS7nocVVUZlBbIU4Jvp/ee/qVkGiG2EPZcK4h
	 0Cx161PaD1ziVlDbspuPES9bzxoz2UB1qiUbqtyLL3MRBSyo9DVp1qlycGmUZEZuPHKo7
	 q/cfuapHhbrdhpzGEZJSpGPaIVQB9NLsAibVNjZkvh9dKvvoL4sl29O406nU6OZKBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740558;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=LzQ0X8gz2nRJWHjeG54oOgzG1YInfrGw/bKCkw9dvjFGaYmbw/y3MtJcHRNF9Dn/Df3g
	 3f63+ODyXa27AKiuXieZrE7i25s9DYQLMWOj1Nz6ZbylN+/8bHJ++GmV2h1BX+ri39Iso
	 yJ6NbDR8nusRjDiut+ObC1KRyknMXPgW95hBKhS3I/pCm7bnane5b52K1sjXyBZ0YIVjs
	 EYzZ7jJu1ifh149aCDyOZHwcYTV/mzW0s75YM638XqGkG7HSUoydYTyNXuwbIVU2cf9kG
	 t6siNZPrVfRAT+P6iAhvMg/QmRYpeol2HY8FDK02ISPETbnncsNAg6PuC7ui/wrLvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt7ppJE8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/fSmiaIC";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DBibBBSY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F5606A32D;
	Tue,  8 Dec 2026 14:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt7ppJE8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/fSmiaIC;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DBibBBSY
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 139022248E;
	Tue,  8 Dec 2026 14:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740556; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=Gt7ppJE8Xw3bgBfY2kjwd/fqX9VorwqZFuVw7a2D5ntHIK9x92kcqGkmn4iutfukbpSvbT
	tL/BzXgjNsFrJQ3UxnSuekGu4CYv+/4NXvLAW7iDp4GpyJucjz/4oc1n5qkSRug09lA4Kc
	0M1KpcTM4dJHfOglcOdEFtUWL33/Z9c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740556;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=/fSmiaIClvhTl6np4Z4HHm/CRQ8UwRRmHA2ymhGyguNg4a/Rd0q7R1H8c/naHWLNSp70ct
	BOFhm6DtxkkQuWBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=DBibBBSY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740555; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=hlWuXWw+Z3X7eRSy0CFrWFheZQPKzaC4Zx2eeJ19Wwn4Mk5x1kpFQaNDjQtvZ4C6waWFrM
	EedtnpDgwzmwXo/IlBCLuoEJ76oqjxuX0NVj1d55fDX5AcpmHz74VZYC/tWvX19QiHrHEw
	i5tXH9KEaQ2o1yOpgu1m6+HEUAbcm98=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740555;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=DBibBBSY6ZvDCbuSUNfB9Cm6LBanib4IDZnf+tC50lud//fCYGHXIsEard4waovp7mUd+b
	UbOrsIzOVRCkVGAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DC5C3134C6;
	Tue,  8 Dec 2026 14:35:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OKueLcoVGGtdKwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 08 Dec 2026 14:35:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6D2E1C9E1E; Tue, 08 Dec 2026 15:35:54 +0100 (CET)
Date: Tue, 8 Dec 2026 15:35:54 +0100
From: Jan Kara <jack@suse.cz>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit truncation of
 balanced_dirty_ratelimit
Message-ID: <tzy6bzuqdqrlfri7zl5lpfw23angd2tdofujkqmma5b4gerpga@5cik7qzwb5rn>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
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
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-Rspamd-Queue-Id: 139022248E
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
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[qq.com];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[qq.com];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,qq.com:email,suse.com:email]
X-Spam-Score: -13.01

On Sun 06-12-26 19:38:00, Jingyi Sun wrote:
> In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
> div_u64() and then clamped to write_bw:
> 
> 	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> 					   dirty_rate | 1);
> 	if (unlikely(balanced_dirty_ratelimit > write_bw))
> 		balanced_dirty_ratelimit = write_bw;
> 
> Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
> the 64-bit quotient is silently truncated to 32 bits before the comparison
> against write_bw.
> 
> When write bandwidth is moderately high and dirty_rate is small during an
> estimation interval (e.g. dirty_rate == 0, making the divisor 1),
> (u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
> with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
> If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
> and stores an erroneously small value (or zero) in
> wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15): with
> write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
> dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
> clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
> wrapped to 32704 instead of 200000.
> 
> Clamp the u64 quotient against write_bw with min_t(u64, ...) before
> assigning it to balanced_dirty_ratelimit.
> 
> Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

The patch looks good and thanks Andrew for the improvements! Feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/page-writeback.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..e43418af3c49 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
>  	 * the dirty count meet the setpoint, but also where the slope of
>  	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
>  	 */
> -	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> -					   dirty_rate | 1);
>  	/*
>  	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
>  	 */
> -	if (unlikely(balanced_dirty_ratelimit > write_bw))
> -		balanced_dirty_ratelimit = write_bw;
> +	balanced_dirty_ratelimit = min_t(u64,
> +					 div_u64((u64)task_ratelimit * write_bw,
> +						 dirty_rate | 1),
> +					 write_bw);
>  
>  	/*
>  	 * We could safely do this and return immediately:
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
