Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223108;
	b=P5C4AASPMa59crP82DpRbFYfihcfdTzLlUy1MYgWmn2Qs9sHfJOf8IhzW1aQGdYpVH6o
	 JbpJ47Bk0AyEoYhMP6mmp1/OGexAU6AMJVxziuhYkSlNF+kcTkXDkMxqag26EoUKARvZq
	 X7imuqQLWt+GOPDy9KFG5xxX6/TIoORvmHQ1I2PU/tohsy3sugxRepAIKKXu8bt8A3sK7
	 Ti7Zpbt4JAWqK61lxUKT2DVpHRKbp8m1Zx6KabZklYl+yAEQAHRrdrrB8AlFYtDlybqSH
	 weAXoDB257dQ53HD81SPpsUmgcw4NRnyTDMHMOY9765xzenijPhlYe7eVX/5iLV40ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223108;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=ppw/cfQSEAEjImmSmgwiaoLXO7/Aq6uidI6V5sa7cNQbD32ppj4GVariVplFWW7yg1GL
	 lKLVWYoiHd2UIrYp9UMtP046vHYo6M6od6+yxogC8qz27gET31eGUoKwO4itesfly2+PM
	 X8qiM0qvI2o3PCmjmTX/I6XsRc1eT0DYiTIQcMeseHyJTek0Lpsyq7LboompeRgpgtf1w
	 MhU17vswsixgMu0hkJuIC0DmaKANkB3SEs5hCeFT/epeux9XfKywMvOJS3Kqckm2Qk3iE
	 Kj4Ycw764O7+NDJ4cxicq84vjN9RdbxAwObDcw7H1ON+1LY4ajuuMEr1E8buXDZpCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Q/taoxMz";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Q/taoxMz";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B15D606A32D;
	Wed,  2 Dec 2026 14:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B15D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q/taoxMz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q/taoxMz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6BCD622721;
	Wed,  2 Dec 2026 14:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796223105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=jgcjtk2syjrAhKFlHpjwcL9bSF4wac03XvRHMcRFG1xFffukOq8Nn5zr45s2YV9xgxb1cS
	jo2Um3LsfnMLB/NqV+7y37mtoHxmbmXP5bqbfz3oBFCkxsgzfr0byzvG0lxsKEtmxjS5jN
	qa3ugWRjE6AgDyEeQN/etqZQHwLJWu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796223105;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=Q/taoxMzOyDge+m/l01/HyEO+C1tlCqtD01s5FKEpHr/qs+vWktDl+It+dDYepQIcAEa9Q
	0hGXd2SOuQeMB+Bg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="Q/taoxMz"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796223105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=jgcjtk2syjrAhKFlHpjwcL9bSF4wac03XvRHMcRFG1xFffukOq8Nn5zr45s2YV9xgxb1cS
	jo2Um3LsfnMLB/NqV+7y37mtoHxmbmXP5bqbfz3oBFCkxsgzfr0byzvG0lxsKEtmxjS5jN
	qa3ugWRjE6AgDyEeQN/etqZQHwLJWu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796223105;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=Q/taoxMzOyDge+m/l01/HyEO+C1tlCqtD01s5FKEpHr/qs+vWktDl+It+dDYepQIcAEa9Q
	0hGXd2SOuQeMB+Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3D28913505;
	Wed,  2 Dec 2026 14:51:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Yy5dBoEwEGsQeQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:51:45 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C041B8D3CF; Wed, 02 Dec 2026 15:51:44 +0100 (CET)
Date: Wed, 2 Dec 2026 15:51:44 +0100
From: Jan Kara <jack@suse.cz>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
	jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, 
	tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
	joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, 
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
Message-ID: <frt76bduwtbjgtqc42erujy7jpll3lvfzd3bypfcnlsgvsr24p@sjvvcz2exys7>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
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
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
X-Rspamd-Queue-Id: 6BCD622721
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[35];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[linux-foundation.org,infradead.org,suse.cz,kernel.org,kernel.dk,lst.de,cmpxchg.org,columbia.edu,gmail.com,didiglobal.com,nvidia.com,linutronix.de,suse.com,sk.com,gourry.net,intel.com,linux.alibaba.com,goodmis.org,kvack.org,vger.kernel.org,lists.linux.dev,surriel.com,linux.dev,meta.com];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	R_RATELIMIT(0.00)[to_ip_from(RLzpx5pxryempfw56thk9gumsg)];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Score: -11.51

On Wed 02-12-26 06:24:38, Usama Arif wrote:
> Forced-threaded interrupt handlers pass the in_task() check in
> folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
> and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
> overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
> complete dropbehind writeback in task context"), and folios marked
> dropbehind after their writeback was submitted still can.
> 
> Skip the drop when interrupts are disabled. The folio stays cached, as
> it does when the completion runs in hardirq context.
> 
> Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Ah, this checking for proper context is so subtle it makes me wanna cry.
Anyway the fix looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/filemap.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index a49cca600f8c3e..6674c4ef8fe036 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1663,9 +1663,10 @@ void folio_end_dropbehind(struct folio *folio)
>  	 * but can happen if normal writeback just happens to find dirty folios
>  	 * that were created as part of uncached writeback, and that writeback
>  	 * would otherwise not need non-IRQ handling. Just skip the
> -	 * invalidation in that case.
> +	 * invalidation in that case, and also when interrupts are disabled,
> +	 * as they are in forced-threaded interrupt handlers.
>  	 */
> -	if (in_task() && folio_trylock(folio)) {
> +	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
>  		filemap_end_dropbehind(folio);
>  		folio_unlock(folio);
>  	}
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
