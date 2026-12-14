Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258580;
	b=Ptv4bQh51G3Tt+MoivQH0AclM9JvoNQgvr1OqsjWiwy10p4IvioTXSuKhG2veN/T+lc4
	 AsZYy1Kem+qP6A02OV74KgXftxUqyeblS1ICCVdsRJddr6Tw9BgY9tK3KKOAL0TCjfqXj
	 RkMi7aCgsUmoYi/YkHlb6Tl4/8oJC/RkoSRLHp6ClVZ9Ubo3HxfbPAK9x3a62ZU9vS7J8
	 ew0yT4GSF1MUa8LLGAti/vPwSDh/kM9au5Kx9tqnXpuagajoOQLKk2p0x1aW4OEl6wvOK
	 KL2AnyqiGLpD7WNp/6zDu0blbXO/PgOsHCTmNzyJIjeIrV3fucOkCCirrWSyp1NCLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258580;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=zpmx7aYizT0M6G3FvrOpNgFl0pPekOduKQKH8wC0g0s=;
	b=m+FNwDH83PBhqNaNSqWO4/M0UlDI+a4ykhNIm9CZadNGQ3elAyOcqg6z5+u1hOIPiE4w
	 gSaW5qoC+q5929M4xb5U0CMs6z7AdpntWTcxbbSaaCpwYOLvrjS2px+wGlkbgfKQ28HVx
	 2DKWUtOxITp7uAeAjPKoQAE8mgrLcwbHKgif9T3ar+n7oCT3VSfxrHrPgLWB1q12VOQVf
	 IlUTwAZ2EbRQHBwPmGv3D6M3PDdZiOsPAn35vZmQCKV+Da0tH5mTIH17Jq0gY2oUcUm9+
	 X+gWviYHAeyb3NppvFGMu2xly0AR6ZIFZoK30nzSU1JRZmg65ZYq8qrQ2L7eZ0YZ72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=N3mN27SJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oBOXpWaZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IjSHgEE3;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iW2WwaUv;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2148606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=N3mN27SJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oBOXpWaZ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IjSHgEE3;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iW2WwaUv
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E6A921F74D;
	Mon, 14 Dec 2026 14:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797258572; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zpmx7aYizT0M6G3FvrOpNgFl0pPekOduKQKH8wC0g0s=;
	b=N3mN27SJX+ti4VX7gVip4VE/9VgvHWGFS7Y6zDoTRWcm+bADgO5M19qF+3UmHK2E7BnUXO
	Db06jVSZyMf62ErTV5YMAokI3z4GkIvuiiOXmWn6cmVnJGJBp0s9V4iHK9qIZbUitQNV+d
	kIWQaGatslt7CVA47C5TiKzb2Pt27Rs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797258572;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zpmx7aYizT0M6G3FvrOpNgFl0pPekOduKQKH8wC0g0s=;
	b=oBOXpWaZcwFDvCIVkMzSIqrkhiiXdsto8dcmG/A9ZDpgZ0arqiwnKITBHoYcGsOpvjRgsH
	ZZtyzUqK4fDSL7Bw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IjSHgEE3;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=iW2WwaUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797258570; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zpmx7aYizT0M6G3FvrOpNgFl0pPekOduKQKH8wC0g0s=;
	b=IjSHgEE3gPGMXYl+JyhbWupn19xlgCk6STSnRPdi31HMaM53DZ1iPa+XSSibDUGfMumgIU
	oZMjYePCMCIiRPVJwLbITT55C0BjRk5ncSSN5zmKf16he+ftuQXsLGUuWObsfDx+3arGEt
	foOy2LGBdQI/rEpahZGqB2Fbno9Q2OM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797258570;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zpmx7aYizT0M6G3FvrOpNgFl0pPekOduKQKH8wC0g0s=;
	b=iW2WwaUvYOJaU1fQi37F2eXGcVwSm4j0A+fux3HIcNCQmOwR49tmo9bzm59k2GFHSa7vGG
	udxatw3dx0iRoiAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC07B1344F;
	Mon, 14 Dec 2026 14:29:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AGfYJ0r9H2vLOwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 14:29:30 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4A38D11E706; Mon, 14 Dec 2026 15:29:26 +0100 (CET)
Date: Mon, 14 Dec 2026 15:29:26 +0100
From: Jan Kara <jack@suse.cz>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Benjamin LaHaise <bcrl@kvack.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-aio@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] aio: overlap the grace periods of the kioctx refcounts
Message-ID: <hogvgg77nwwfiayobq6keyt7hqfkofj5a53ztap7acmg4hazqc@vv6e4yritdlp>
References: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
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
In-Reply-To: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,linux.dev:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: E6A921F74D
X-Spam-Flag: NO

On Mon 14-12-26 05:54:54, Qiliang Yuan wrote:
> io_destroy() and exit_aio() tear a kioctx down through two percpu
> refcounts. kill_ioctx() kills ctx->users; once that drops to zero,
> free_ioctx_users() cancels the remaining requests and kills ctx->reqs,
> whose release wakes the waiter. LVM tools set up and destroy a libaio
> context in every command.
> 
> Killing a percpu_ref waits for an RCU grace period before the release
> callback can run, and ctx->reqs is only killed from the release of
> ctx->users. io_destroy() and the exit of a process with a live context
> thus wait for two grace periods back to back.
> 
> Kill ctx->reqs in kill_ioctx() right before ctx->users so that both
> switches to atomic mode share one grace period. ctx->reqs is only
> taken with percpu_ref_get(), which works on a killed ref, and
> free_ioctx_users() still drops its initial reference, so ctx->reqs
> cannot be released before ctx->users drops to zero and the remaining
> requests are cancelled.
> 
> On a 32-vCPU VM, booting each kernel three times alternately, median
> of the per-boot medians (30 calls per boot, 21 for the LVM commands),
> range of the per-boot medians in parentheses:
> 
>   operation             before (ms)          after (ms)           change
>   io_destroy()          11.58 (11.43-11.67)  5.78 (5.77-5.82)     -50%
>   fork() + exit_aio()   12.60 (12.38-12.79)  6.90 (6.82-9.78)     -45%
>   lvcreate              77.95 (74.58-78.23)  65.98 (63.83-68.85)  -15%
>   lvremove              55.59 (55.56-57.18)  47.42 (44.34-48.62)  -15%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/aio.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/aio.c b/fs/aio.c
> index 8cf02878a3cce..90de03393c0d9 100644
> --- a/fs/aio.c
> +++ b/fs/aio.c
> @@ -724,7 +724,6 @@ static void free_ioctx_users(struct percpu_ref *ref)
>  
>  	spin_unlock_irq(&ctx->ctx_lock);
>  
> -	percpu_ref_kill(&ctx->reqs);
>  	percpu_ref_put(&ctx->reqs);
>  }
>  
> @@ -940,6 +939,12 @@ static int kill_ioctx(struct mm_struct *mm, struct kioctx *ctx,
>  		vm_munmap(ctx->mmap_base, ctx->mmap_size);
>  
>  	ctx->rq_wait = wait;
> +	/*
> +	 * Kill both refs now so that their grace periods overlap.
> +	 * free_ioctx_users() drops the initial ctx->reqs reference, so
> +	 * ctx->reqs cannot be released before ctx->users.
> +	 */
> +	percpu_ref_kill(&ctx->reqs);
>  	percpu_ref_kill(&ctx->users);
>  	return 0;
>  }
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261214-feat-aio-kill-reqs-early-eb8b275acb5f
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
