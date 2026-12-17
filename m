Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526623;
	b=a8LZ8O7nDfn0qAGU+GeNgeEbBNSg04iprBxDE3LphCXi0lKCwSInOAMWFfPniJqgB7Iw
	 g9o0N2ry2pnZR7u4n2e6Vdujr+1JIlRhCnt5P81rVZq93pbs2Rx6QuE8nzj47OnFM2OQh
	 ePxZlthISV6YFXS8STsLV1iq9/p7tMzbkf3wiMYFmPxfX/5GmYcf8FSKUJBPX6CTdjsHD
	 HojhSC6nYYL4b4dtAEPmiOOeTwRHSQVaeNTUJgKz2ybX2Upao3MT62bv6eREFcia/Pj1k
	 dmKnmAsM0JimeD0VcJUwXOzcwpE8Oe8OUfDYCOSJze7W7FzB0SDjMuaUbeY736WdbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526623;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=caVFxt99LdfUO+HMTZMifOL3L8f/8/pudg3Ki/Okw1E=;
	b=uiS2kzXS2zOOzW4gGntaMFR9rp2RF1G4mjW6e/LFsmWi7E9UcylCZT3Pdm9xUUmrURJd
	 QhFLBRoAWo5bFSNK4gp1tHM1JuMlo6BiE/n9NDm1hj/x/3kNPkI+SRPKQE1nQQy9oQ5Bu
	 PSLcbwmD4pLaaHL2QxXT/Lt6WipVqeSTj2btZ+mvfOFe5/3eA/HnQPhjONsE4fuqBp7X+
	 r1dqrJtfUXRVGs77rjmA/5vD8oKxBtU/9VgBI+Hm97woaQjE9gHFp0exRFvxGe19jBlUI
	 fHGRvXsq+JXIk/bhWq5Q02tgrO+Kjz88hy/PXFNz/PhWBCgzEyfcUBX+wBAfW5eUKVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rqKfjNul;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIOvt6lH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rqKfjNul;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIOvt6lH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1949606A331
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1949606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rqKfjNul;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIOvt6lH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rqKfjNul;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HIOvt6lH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 618751F457;
	Thu, 17 Dec 2026 16:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797526611; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=caVFxt99LdfUO+HMTZMifOL3L8f/8/pudg3Ki/Okw1E=;
	b=rqKfjNul8c4gtgGvDmvegHdBUGtyQPtdtnaa+Mtx69HlCmCHE4+17pKSSY8njaGE9ZGafE
	PiivrfB+9CAEiSBdd9cRkCGb9lDuXz9iSbocTnERsFAJrI1XlvJ1UZdxR2WluVUWF4zUGz
	IhtoHteJMGLTdtwOq9KTT/cjL4jxnMA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797526611;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=caVFxt99LdfUO+HMTZMifOL3L8f/8/pudg3Ki/Okw1E=;
	b=HIOvt6lHXW5wOgbcLcaJ4swmwOBYMEcdy4BcbBCKC+inKUZVlvSUEks/pj9M6XzkpI8OzO
	7RLyr7VdvlBA1gCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rqKfjNul;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=HIOvt6lH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797526611; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=caVFxt99LdfUO+HMTZMifOL3L8f/8/pudg3Ki/Okw1E=;
	b=rqKfjNul8c4gtgGvDmvegHdBUGtyQPtdtnaa+Mtx69HlCmCHE4+17pKSSY8njaGE9ZGafE
	PiivrfB+9CAEiSBdd9cRkCGb9lDuXz9iSbocTnERsFAJrI1XlvJ1UZdxR2WluVUWF4zUGz
	IhtoHteJMGLTdtwOq9KTT/cjL4jxnMA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797526611;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=caVFxt99LdfUO+HMTZMifOL3L8f/8/pudg3Ki/Okw1E=;
	b=HIOvt6lHXW5wOgbcLcaJ4swmwOBYMEcdy4BcbBCKC+inKUZVlvSUEks/pj9M6XzkpI8OzO
	7RLyr7VdvlBA1gCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4A42C1348F;
	Thu, 17 Dec 2026 16:56:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id D5CPD1MUJGvMMQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 16:56:51 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DD6EE1909B0; Thu, 17 Dec 2026 17:56:50 +0100 (CET)
Date: Thu, 17 Dec 2026 17:56:50 +0100
From: Jan Kara <jack@suse.cz>
To: weidongw@illinois.edu
Cc: Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] isofs: Unmap the zisofs output page with the address
 from kmap
Message-ID: <doxgjtd3llyyombheqdnhpapinama4szvya25etw6dpyasxlqs@u7n3ex2e4gk5>
References: <20261216-kbug-l2571-v1-1-b206517e3085@illinois.edu>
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
In-Reply-To: <20261216-kbug-l2571-v1-1-b206517e3085@illinois.edu>
X-Rspamd-Queue-Id: 618751F457
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.cz:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Wed 16-12-26 18:53:42, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> zisofs_uncompress_block() keeps the kmap_local_folio() address only in
> stream.next_out, which zlib advances. Once a page is full, next_out
> points past the mapped page and is passed to kunmap_local(). On a
> 32-bit HIGHMEM kernel, kunmap_local() then warns and the mapping is not
> released, so reading a zisofs file gives:
> 
>   WARNING: mm/highmem.c:623 at kunmap_local_indexed+0x124/0x160, CPU#0: init/1
>   Call Trace:
>    zisofs_read_folio+0x984/0xaf4
>    read_pages+0x154/0x1e8
>    page_cache_ra_unbounded+0xff/0x19c
>    [...]
>   DEBUG_LOCKS_WARN_ON(current->kmap_ctrl.idx)
>   WARNING: include/linux/highmem-internal.h:17 at do_int80_syscall_32+0x2d8/0x448, CPU#0: init/1
> 
> A full sink page is also passed to kunmap_local(), though it
> was never mapped.
> 
> Remember the mapped address in a local variable and unmap that. It is
> NULL for the sink page, so that case needs no special check.
> 
> Found by a static analysis tool.
> 
> Fixes: 5bb6ce3aeb02 ("fs/isofs: replace kmap() with kmap_local_page()")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Thanks, I've added the patch to my tree.

								Honza

> ---
> Boot-tested on i386 (HIGHMEM4G) in QEMU: reading a zisofs file gives the two warnings above without the patch and none with it; the file contents are identical.
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): fs/isofs/compress.o; no
>   new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  fs/isofs/compress.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/isofs/compress.c b/fs/isofs/compress.c
> index 2d23abaeb874..ecd6ddc168ca 100644
> --- a/fs/isofs/compress.c
> +++ b/fs/isofs/compress.c
> @@ -47,6 +47,7 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
>  	unsigned int bufshift = ISOFS_BUFFER_BITS(inode);
>  	unsigned int bufmask = bufsize - 1;
>  	int i, block_size = block_end - block_start;
> +	void *kaddr = NULL;
>  	z_stream stream = { .total_out = 0,
>  			    .avail_in = 0,
>  			    .avail_out = 0, };
> @@ -124,7 +125,8 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
>  
>  		if (!stream.avail_out) {
>  			if (folio) {
> -				stream.next_out = kmap_local_folio(folio, poffset);
> +				kaddr = kmap_local_folio(folio, poffset);
> +				stream.next_out = kaddr;
>  				stream.avail_out = folio_size(folio) - poffset;
>  				poffset = 0;
>  			} else {
> @@ -179,9 +181,9 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
>  				flush_dcache_folio(folio);
>  				folio_mark_uptodate(folio);
>  			}
> -			if (stream.next_out != (unsigned char *)zisofs_sink_page) {
> -				kunmap_local(stream.next_out);
> -				stream.next_out = NULL;
> +			if (kaddr) {
> +				kunmap_local(kaddr);
> +				kaddr = NULL;
>  			}
>  			curpage++;
>  		}
> @@ -190,8 +192,8 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
>  	}
>  inflate_out:
>  	zlib_inflateEnd(&stream);
> -	if (stream.next_out && stream.next_out != (unsigned char *)zisofs_sink_page)
> -		kunmap_local(stream.next_out);
> +	if (kaddr)
> +		kunmap_local(kaddr);
>  
>  z_eio:
>  	mutex_unlock(&zisofs_zlib_lock);
> 
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261216-kbug-l2571-56415547e7f6
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
