Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258842;
	b=wlWayJellDrdJ+iqnK+qrM3Y3NEisQBjkdOccO/ah3M+DC9MTOQjijvXaoYmbuRocbx3
	 /CPOhXr6COk3z3THxR4nrCnSHOt9I/N32yUGRt0LE8+rZduHeX9Pj+T1G2MsbIJoPH1CQ
	 tjs9ZxD1IQEqRd6lDz4+MQJXfaoVWfXbeP47lQkxtOznZAgoOJ13+4s/RsDh3b+pF+o/W
	 YvXGQ+NKElQ9W7osQiDd99SCLPE2Twbfu5D6waD6LfSjvNaEEKJemiKputDcYmlv0r/KF
	 U2VEK25QiOQCy8tPlP1QuRybNdKMS/bd1rl2nUN8XNRCoID191nwGU/ngEvgQolxi6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258842;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=SsNguqjPufB68vWUda9WeAAOz6sIkft8KkO6+9dECxs=;
	b=42f77GZ75ekYFXLL5Ff2LhdeLPPqM6mfcphr4xepX/WeFCx5y4P8X0c3oN/9IPskRXi7
	 XPEoUXMe8D0Cp7N0sL3k/qFk+edRPynYIMitmlY4GNrRwC1hQrUe9D2oqcQ8IYFd52RLf
	 rUkuELY/nbVLnvuDNcsR/ORjy3uYzFvzF57ujUqYMUbW33GE+OZ8ZGWshOyTmp3SCFrQ+
	 JpCvFXqqvXUYh+OM8lwBxjjk4ov6xESPRquj9yFOgW7R3qY8OqSwvoEvhO7jtlhXpNEN8
	 r8FfY5rzLgc7R5afhzlGJSoG2u35SxMkYbW9EFY7rSCOu8VMuuwCseYxhpA9zAGEJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZgSAyYBf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FiHwy8Zo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZgSAyYBf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FiHwy8Zo;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDEB606A31D;
	Mon, 14 Dec 2026 14:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZgSAyYBf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FiHwy8Zo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZgSAyYBf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FiHwy8Zo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8DFE71F74D;
	Mon, 14 Dec 2026 14:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797258839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SsNguqjPufB68vWUda9WeAAOz6sIkft8KkO6+9dECxs=;
	b=ZgSAyYBfMhH8yMkygHVRUysHPa3BV/v5IOAhZEgwmqgoC+ipuwm+pyzlAnqA70hh3ofZZf
	lnQJ9mqV7cE/OwAwTVwZtxpamgIFni3INoR38A+mOWJKfVA1Fn4Z/aDB8X6SSFEg7i6x8F
	gdknq24B4wlLXyE6woFDkYk9ytfkfDw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797258839;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SsNguqjPufB68vWUda9WeAAOz6sIkft8KkO6+9dECxs=;
	b=FiHwy8ZoX3hQXzds7BobswOaaBriJ/1FDAK+btEC6V3J/R4pEgBeBAeCe504FVg7r23sQG
	7S8eMbddIYhBJCBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ZgSAyYBf;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=FiHwy8Zo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797258839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SsNguqjPufB68vWUda9WeAAOz6sIkft8KkO6+9dECxs=;
	b=ZgSAyYBfMhH8yMkygHVRUysHPa3BV/v5IOAhZEgwmqgoC+ipuwm+pyzlAnqA70hh3ofZZf
	lnQJ9mqV7cE/OwAwTVwZtxpamgIFni3INoR38A+mOWJKfVA1Fn4Z/aDB8X6SSFEg7i6x8F
	gdknq24B4wlLXyE6woFDkYk9ytfkfDw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797258839;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SsNguqjPufB68vWUda9WeAAOz6sIkft8KkO6+9dECxs=;
	b=FiHwy8ZoX3hQXzds7BobswOaaBriJ/1FDAK+btEC6V3J/R4pEgBeBAeCe504FVg7r23sQG
	7S8eMbddIYhBJCBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6D9161344F;
	Mon, 14 Dec 2026 14:33:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /9fpFFf+H2v6QAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 14:33:59 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0963411E70D; Mon, 14 Dec 2026 15:33:55 +0100 (CET)
Date: Mon, 14 Dec 2026 15:33:55 +0100
From: Jan Kara <jack@suse.cz>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, jack@suse.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yangerkun@huawei.com, chengzhihao1@huawei.com, 
	wozizhi@huawei.com
Subject: Re: [PATCH] udf: Fix buffer head leak when LVID is corrupted
Message-ID: <p6q2kc2tpjg4rwbhvv2maidwfcflf76yuussvdhetaekb4uw6l@k3beubqutdu2>
References: <20261214030651.477986-1-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261214030651.477986-1-wozizhi@huaweicloud.com>
X-Rspamd-Queue-Id: 8DFE71F74D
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
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DBL_BLOCKED_OPENRESOLVER(0.00)[huawei.com:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Mon 14-12-26 11:06:51, Zizhi Wo wrote:
> From: Zizhi Wo <wozizhi@huawei.com>
> 
> udf_load_logicalvolint() leaks the buffer head reference obtained from
> udf_read_tagged() when udf_lvid_valid() rejects the LVID. The buffer is
> neither stored in s_lvid_bh nor released, so the reference is lost when
> the function returns or moves on to the next indirection.
> 
> Release the buffer head on the corrupted LVID path. nextIntegrityExt
> has to be copied before the release because it lives in the buffer data.
> 
> Fixes: c8f1140cb82d ("udf: Avoid invalid LVID used on mount")
> Signed-off-by: Zizhi Wo <wozizhi@huawei.com>

Thanks. I've added the patch to my tree.

								Honza

> ---
>  fs/udf/super.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/udf/super.c b/fs/udf/super.c
> index a81a8509524a..b41642936c73 100644
> --- a/fs/udf/super.c
> +++ b/fs/udf/super.c
> @@ -1721,10 +1721,11 @@ static void udf_load_logicalvolint(struct super_block *sb, struct kernel_extent_
>  {
>  	struct buffer_head *bh, *final_bh;
>  	uint16_t ident;
>  	struct udf_sb_info *sbi = UDF_SB(sb);
>  	struct logicalVolIntegrityDesc *lvid;
> +	struct extent_ad next;
>  	int indirections = 0;
>  
>  	while (++indirections <= UDF_MAX_LVID_NESTING) {
>  		final_bh = NULL;
>  		while (loc.extLength > 0 &&
> @@ -1744,24 +1745,30 @@ static void udf_load_logicalvolint(struct super_block *sb, struct kernel_extent_
>  
>  		if (!final_bh)
>  			return;
>  
>  		lvid = (struct logicalVolIntegrityDesc *)final_bh->b_data;
> +		/*
> +		 * lvid points into final_bh's data and the buffer can be
> +		 * released below, so copy nextIntegrityExt first.
> +		 */
> +		next = lvid->nextIntegrityExt;
>  		if (udf_lvid_valid(sb, lvid)) {
>  			brelse(sbi->s_lvid_bh);
>  			sbi->s_lvid_bh = final_bh;
>  		} else {
>  			udf_warn(sb, "Corrupted LVID (parts=%u, impuselen=%u), "
>  				 "ignoring.\n",
>  				 le32_to_cpu(lvid->numOfPartitions),
>  				 le32_to_cpu(lvid->lengthOfImpUse));
> +			brelse(final_bh);
>  		}
>  
> -		if (lvid->nextIntegrityExt.extLength == 0)
> +		if (next.extLength == 0)
>  			return;
>  
> -		loc = leea_to_cpu(lvid->nextIntegrityExt);
> +		loc = leea_to_cpu(next);
>  	}
>  
>  	udf_warn(sb, "Too many LVID indirections (max %u), ignoring.\n",
>  		UDF_MAX_LVID_NESTING);
>  	brelse(sbi->s_lvid_bh);
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
