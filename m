Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641897;
	b=ZmkM3T+sNZx1/4p9Eu2q1vCx0qp+kmu8DeVJb2dG+3qeBlOQEBDgFTHZfWwNBSedOB4w
	 dqJJxYBnSK+vxYk4Mg8OpswkxoxY9aLJ6FB5LkWa3KW/lMOdCuyOSF6wmkSk3Iu6JqQlL
	 LAVU97FK7lJ6V/rtPpgWzyJc7Yok0r2dqkJT26dZkD5WAjyAoBITLX0tYOM7WQzv5tP/7
	 CWZJBG3jedHJLx3xjS/Sp6N3zrAYVZEZVPEywIRuXWR8JV3kwwP9eKSPM6yI/D+hWiO/8
	 hcK49b2PN5QIuO9FVu0l6+Xa6Oa8LwWJwx9HayNtwCrjxYaP+A2PehMmbQygXzFF+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641897;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=nbt2nBj+vuAoloLHn+9p+shXsaJG1TjAG0yNoTWn2lQ=;
	b=PUrKBWrdVv9dupbJ3SG3Xc6JJ0TzgOyKTUnU1zSc7YquLSVw0gn56Ci5u1RTBet+X5t0
	 E32ZJGPtDJQOKZzOu7q2dLg0zTF0HCJWFBNWZqtoTeGDxooX5gCpgIoLO/FUQeJd3Cs+a
	 IkT/yDfsGD8MpgC7SJZ90zYj+QK/GeigtR/cQqlTFbHjH/ExCbfs0p+zGMR0IjVLdp1d7
	 Q2Syc7nDPS/ahsAuTWyUYOtr2UNX58nDdp5IrhZqiFluLVBRI5xj+6RIeJj9bZH49WgxN
	 9FNJJV7vqGAd5dBK0Xi04KuY2I1BzU5xW0dI7vA7V7qsBsRRV2uGF9V2pOCJxg2GqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c1MJK2p+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CfjN9TQ+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c1MJK2p+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CfjN9TQ+;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8CE606A31D;
	Mon,  7 Dec 2026 11:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c1MJK2p+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CfjN9TQ+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=c1MJK2p+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CfjN9TQ+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 26DE93EEC0;
	Mon,  7 Dec 2026 11:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641895; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbt2nBj+vuAoloLHn+9p+shXsaJG1TjAG0yNoTWn2lQ=;
	b=c1MJK2p+WI5QymtdqKPjb94vnNDkaYcArUkgTcepDUVussfYr0gnyqpCbCD9hQ+y3Ha+/Q
	4HdVUVRFTx9l1bFA4TzJKbljc42F0qYghbKTnEup/PZ8vSP/McBCazUSBLs48C985WMNCN
	yVsFd65wzvkpfC8JdzaUR7EzYqugGsU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641895;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbt2nBj+vuAoloLHn+9p+shXsaJG1TjAG0yNoTWn2lQ=;
	b=CfjN9TQ+YbB+PJsmzk1Ef8/HvLk8tkfrPwOfl/eg5cDNOb4MNaF5s4yM7Tbg5IB/ChHMKs
	dFRm2eYDOqWtHDCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796641895; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbt2nBj+vuAoloLHn+9p+shXsaJG1TjAG0yNoTWn2lQ=;
	b=c1MJK2p+WI5QymtdqKPjb94vnNDkaYcArUkgTcepDUVussfYr0gnyqpCbCD9hQ+y3Ha+/Q
	4HdVUVRFTx9l1bFA4TzJKbljc42F0qYghbKTnEup/PZ8vSP/McBCazUSBLs48C985WMNCN
	yVsFd65wzvkpfC8JdzaUR7EzYqugGsU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796641895;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nbt2nBj+vuAoloLHn+9p+shXsaJG1TjAG0yNoTWn2lQ=;
	b=CfjN9TQ+YbB+PJsmzk1Ef8/HvLk8tkfrPwOfl/eg5cDNOb4MNaF5s4yM7Tbg5IB/ChHMKs
	dFRm2eYDOqWtHDCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F124E1352B;
	Mon,  7 Dec 2026 11:11:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fEyjMmaUFmtcHgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 11:11:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 82769B0374; Mon, 07 Dec 2026 12:11:34 +0100 (CET)
Date: Mon, 7 Dec 2026 12:11:34 +0100
From: Jan Kara <jack@suse.cz>
To: Timofei Novikov <tictacnumt@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] udf: Fix endless loop in udf_readdir() on iterator error
Message-ID: <rp6gga7zec5f6jjyepteozz5ux3jcbnchc5kdbtbhvq7eedx2g@btfuscfe6oom>
References: <20261203142201.321453-1-tictacnumt@gmail.com>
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
In-Reply-To: <20261203142201.321453-1-tictacnumt@gmail.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[4]
X-Spam-Score: -12.80

On Thu 03-12-26 17:22:01, Timofei Novikov wrote:
> udf_fiiter_advance() advances iter.pos to the next entry before loading
> it. If loading or verification then fails, udf_readdir() returns the
> error but leaves ctx->pos at the last successfully processed entry,
> because the post-loop position update only runs when ret == 0.
> 
> This would be harmless if the error reached userspace, but getdents64()
> treats an already produced partial result as success: when
> buf.prev_reclen is non-zero, it overwrites the error with the number of
> bytes copied and stores ctx->pos as the next f_pos. Userspace therefore
> calls getdents64() again from the same position, reads the same entries,
> and hits the same error forever.
> 
> Update ctx->pos on error as well, but only if iteration has already
> reached emit_pos. During a rescan after lseek or a directory change, an
> error before the requested position must not move f_pos backwards.
> 
> Fixes: 7cd7a36ab44d ("udf: Convert udf_readdir() to new directory iteration")
> Signed-off-by: Timofei Novikov <tictacnumt@gmail.com>

Thanks for the fix but this problem should be already fixed by 08b2c5a097da
("udf: fix udf_readdir() to not loop on corrupted entry") sitting in my
tree.

								Honza

> 
> diff --git a/fs/udf/dir.c b/fs/udf/dir.c
> index 425e3c162935..2cbdc0f03953 100644
> --- a/fs/udf/dir.c
> +++ b/fs/udf/dir.c
> @@ -115,7 +115,7 @@ static int udf_readdir(struct file *file, struct dir_context *ctx)
>  			goto out_iter;
>  	}
>  
> -	if (!ret) {
> +	if (!ret || iter.pos >= emit_pos) {
>  		ctx->pos = (iter.pos >> 2) + 1;
>  		pos_valid = true;
>  	}
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
