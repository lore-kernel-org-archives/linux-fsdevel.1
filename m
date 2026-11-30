Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043876;
	b=mZ5F/KPD80aN4lbhL+sm6y9qLM05TOxPwxIbkuA0wkm+uMlwk3cOdt/9rMn2K5ED2Lsh
	 s6Jb5BUGKJqLeV+U8xpQHVOGS/HPUHPHqOc1OeHQKUsxzdkXinPjW9iRhWrpEYIcS1PHF
	 5pRYNLpC5dwRbhTEs5eAwec3s43H861+v2iTdOOpmzNPvDacqduJTPoHgDQO7RnJ4ApZB
	 dWdLQmqy+XUaRVK4dR63Fut/OJFpLuZrYL9UMsK6vA7IeD70w60PI6Z/FZ72yXRLlzNzR
	 E0AuvOvZ2n69PcrVca/jVXJcGM28otrsnF+FoTQV2nH1vjc524yxNXEsesT5cS2k/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043876;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=0CTwDL92CZrHYE3x/rpEJfew28P+yxbgrJucTcv3CNI=;
	b=iyec6ql+EFg3z/i+X5IBAa0rZHm1dzxEBZ7Va1CwLmZfMoHIwFnjGCKYFXNkEdCTKzub
	 K1JWghoLwka3e3ePQyL8ju1ghwfnoxsmj8+2tLtBm4WNID3ibLJOoPc0VjBnjGb3Bmo1L
	 G6JRlVB1Xo/7k8MgvUBYbFW4rUgfds3zSjwQcER33yPFkmJBsMKilAobfrh7Z0cXT4/wZ
	 msC5QyMtMcQc3dmSijiCsWEBj8XUfzfXlR/S+seD0OX8bka7dInnekV7UifhyVPsz4PBR
	 ns8rjhdcILYiJg2Hv6N4l6lKRFDhSktKLBj7Sy650mqd41d5wgLYMwdW0gezRPGFE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PutVLLKy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmOD54rE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PutVLLKy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmOD54rE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BE606A320;
	Mon, 30 Nov 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PutVLLKy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmOD54rE;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PutVLLKy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmOD54rE
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0C3CE1F78E;
	Mon, 30 Nov 2026 13:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796043874; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0CTwDL92CZrHYE3x/rpEJfew28P+yxbgrJucTcv3CNI=;
	b=PutVLLKyJMfd7HaBL2Z4EQ21ZC5lDJ+ZNu5MkT8sXcGoU3EDKN0JbI0uUiq9YAvkCfD35N
	QC8EXrL6Yb7yI9mVovgRmUqThwx2a6LvcV7I2FqdjpJ5Gt+cB1FfizQxpPKwgKV+pHSQuK
	pjQ14G4MvKpRMVLxzzHqI0h8lmscKBs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796043874;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0CTwDL92CZrHYE3x/rpEJfew28P+yxbgrJucTcv3CNI=;
	b=LmOD54rEA4drKO9KOSe5zeSMUsaCDQTmQG/fdZDg9zDOUFDTYMGYiE6XGBRY2aALLzGEv9
	05OTAj608d2iqJDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796043874; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0CTwDL92CZrHYE3x/rpEJfew28P+yxbgrJucTcv3CNI=;
	b=PutVLLKyJMfd7HaBL2Z4EQ21ZC5lDJ+ZNu5MkT8sXcGoU3EDKN0JbI0uUiq9YAvkCfD35N
	QC8EXrL6Yb7yI9mVovgRmUqThwx2a6LvcV7I2FqdjpJ5Gt+cB1FfizQxpPKwgKV+pHSQuK
	pjQ14G4MvKpRMVLxzzHqI0h8lmscKBs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796043874;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0CTwDL92CZrHYE3x/rpEJfew28P+yxbgrJucTcv3CNI=;
	b=LmOD54rEA4drKO9KOSe5zeSMUsaCDQTmQG/fdZDg9zDOUFDTYMGYiE6XGBRY2aALLzGEv9
	05OTAj608d2iqJDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E7BF13326;
	Mon, 30 Nov 2026 13:04:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PkHYFmF0DWsPOQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:04:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A112A51364; Mon, 30 Nov 2026 14:04:32 +0100 (CET)
Date: Mon, 30 Nov 2026 14:04:32 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] nstree: reject a non-zero spare2 in the listns()
 request
Message-ID: <mmyuy4iex3dclthazjkgfrsyodo6qai2gmac6a6323xsnk7wzr@ot23bi3f2dy5>
References: <20261128140623.19-1-ndokutovich@gmail.com>
 <20261128140623.19-2-ndokutovich@gmail.com>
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
In-Reply-To: <20261128140623.19-2-ndokutovich@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.com:email]
X-Spam-Score: -12.80

On Sat 28-11-26 17:06:22, Nikolai Dokutovich wrote:
> struct ns_id_req documents @spare2 as reserved, and copy_ns_id_req()
> already rejects a non-zero @spare.  Reject a non-zero @spare2 the same
> way so that both reserved fields are validated consistently and the
> field can be given a meaning later without having to keep accepting
> callers that filled it with arbitrary bits.
> 
> This makes kernels that already have listns() reject a value they used
> to accept; no valid caller has a reason to set the field.
> 
> Fixes: 76b6f5dfb3fd ("nstree: add listns()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  kernel/nstree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/nstree.c b/kernel/nstree.c
> index 44e07d0fa8e5..ba5743dd4f17 100644
> --- a/kernel/nstree.c
> +++ b/kernel/nstree.c
> @@ -437,7 +437,7 @@ static int copy_ns_id_req(const struct ns_id_req __user *req,
>  	ret = copy_struct_from_user(kreq, sizeof(*kreq), req, usize);
>  	if (ret)
>  		return ret;
> -	if (kreq->spare != 0)
> +	if (kreq->spare != 0 || kreq->spare2 != 0)
>  		return -EINVAL;
>  	if (kreq->ns_type & ~NS_ALL)
>  		return -EOPNOTSUPP;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
