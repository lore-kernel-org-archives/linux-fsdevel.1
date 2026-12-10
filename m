Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922258;
	b=uSEq47IqX+gBXXTOe40cPeIDSwv7RBqfQh2B4uf1EZziW8ZR9zVS7yJdBMzCnICwO8Td
	 0CmhuGhHih2ULIeNXMf56E8x6j6p5gczqcGmqrX7UCwt4leYXA5Ro1WBWipSu2/u7G097
	 wPwA0wgVC53AhlX8f7oL0e965bJZFiXEelCKOG208uxWep9mVvKo4QEPJzxZs1oj8WN7d
	 q9qpLFnT22wSPWDq6afGTLcohhzws9DRdZ2qvccQEIgjMFP1OVblou28SPAtTDLso0Hhq
	 LBz13CIqbQcGEnvsy7Gbz2Znf0imv3+Z4RM0R5E0GfBTX8wYU5/Hg2gEBH7cORs6LbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922258;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=7iY3DxT0OGkc5wTkSWQHLm1rZxfENUnl0SNqmwMNfk0=;
	b=nzfFVWRi69/jkX0ezy5G/Zkr83yOpu7yoww8BU3GT7bJ0MWD9V//HlUFCgMoIi3ehW8b
	 lvbbfta+3UXGjhDqomty2ofTO6H6SIjruUth/NQ7gkMEupy7Qr+PeOP5fAE/QgjaFizkq
	 1v9mYIXYc5LZasl8qEK3rmFZeC1/BBJKMqtTYAu6X2H/LQE93pykAlVY/8nDLcXjYULqg
	 2Pqjz51iBvGB6NwBNg14JulmDJhsK8+z7kOEGARYXOve0P5SL0RBJp7zkLyKRvvY794C5
	 BcXNkv0+z9D/jOnij3AvVIRQYMlmdewlBSK18lM9TNtD08sztvMuyy7QNkMWDcTvmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XfU3Elin;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eZMbXc0W;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ftbkfsxe;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3ZyZScfz;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C03606A327;
	Thu, 10 Dec 2026 17:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C03606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XfU3Elin;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eZMbXc0W;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ftbkfsxe;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3ZyZScfz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7FFA333704;
	Thu, 10 Dec 2026 17:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922254; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7iY3DxT0OGkc5wTkSWQHLm1rZxfENUnl0SNqmwMNfk0=;
	b=XfU3Elinv4zNKRfxopU21I81HWi31XlImxhdJvydhm1hjnx7vI/b/SPifLpfUBtLCdg+/u
	83WDOAP4jUePoDUKl8V+RTcGTQKq2ZPaKVOhCCXSb0b15eID/cAsIe+Ta/I+AJg/JYhuoC
	N/nSmQuVl8Cebg1k3mpZHzLJGG6rPqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922254;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7iY3DxT0OGkc5wTkSWQHLm1rZxfENUnl0SNqmwMNfk0=;
	b=eZMbXc0WvVOfsm2TH2Xw+CXBHWj+urrU0tSc0q7LILMd/rjWn2JH+JPDU90ZTGLoXJW3k3
	kk7eTxnEKBvktnBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ftbkfsxe;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=3ZyZScfz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922253; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7iY3DxT0OGkc5wTkSWQHLm1rZxfENUnl0SNqmwMNfk0=;
	b=ftbkfsxeZOshpFamhbPWmy+f98uCNBAyqP5aSdzEsyvzNj8IvLkN1O5HUIHqJByv0Lxl4J
	rG8tqh/sydyE/fpx8qIGg+iVoFJye6fF5+eglm7d9teVivonxZqrd9A2SSOiKZRmYxq2X5
	ETXCKL9c2L4dUMmgSxQ4bvr//UJcEv8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922253;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7iY3DxT0OGkc5wTkSWQHLm1rZxfENUnl0SNqmwMNfk0=;
	b=3ZyZScfzO+Pbp+vxrNUfdMgnh/VXJVZFW/sK0Xj5Fqfi6qI+RocY/1RLytz8rQyZRHcIqY
	+czPbeC3BrzxshAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 58C2213527;
	Thu, 10 Dec 2026 17:04:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id E7o8DY3bGmsrDgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 10 Dec 2026 17:04:13 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DCDA8CA116; Thu, 10 Dec 2026 18:04:12 +0100 (CET)
Date: Thu, 10 Dec 2026 18:04:12 +0100
From: Jan Kara <jack@suse.cz>
To: Bhaskar Chowdhury <unixbhaskar@gmail.com>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs: Kconfig : help sections added for various
 variable
Message-ID: <pci7r4ve3lpo7ux6gviphptwjq6nujika2s26klxuh7jolvrah@4atb7di7jjah>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 7FFA333704
X-Spam-Flag: NO

On Mon 07-12-26 18:26:29, Bhaskar Chowdhury wrote:
> This is an actual human being with flesh and blood. Mistakes are all mine.

:)

> Anyway, saw that Kconfig missing the help sections of these
> variables,hence added.

Well, but these config options are never visible to the user (they are not
directly configurable, they are only selected by other options). So what is
the help text for?

								Honza

> 
> Bhaskar Chowdhury (3):
>   Added FS_IOMAP help section
>   Added FS_STACK help section
>   Added BUFFER_HEAD help section
> 
>  fs/Kconfig | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> --
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
