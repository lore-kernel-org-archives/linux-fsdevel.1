Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044096;
	b=FpSFYUjjyeAKrxdPO0g41EaKuJzGIjQti3ywKxTpbzo1HSJPID+3gJdhNIfy76J9Y+qQ
	 2KY0z0H0wy/Gvc/RH31VLhl0O5Yl/rIK62HSiv4I64avn/ah7bomYte1m7w0DbRDOnx0G
	 VH/67Dg9wmf5XMIk3Hv1t5N0EFLVzN5tYGWDSqWWOkE98E5QK2rEx2cXet+zVwpnBlS8W
	 cack71Z88WpkiWRuwwoOccQ+0uYnaNJFxY+K2yPs4VDybK5wcY1o4tXdvk8TY1aps3L2Y
	 OkFrRDEqX3Scv2UXyE5ILVOr/9drIhTrMrMum5dxlLp6Bl5U77Hd7cxDRwKefv3EOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044096;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=MR7AhTDUP1G84kZaQHehIdJUQub+Zi3Trs3a7pLDeww=;
	b=4GUxSD00AkuSyli8IFIDCykeLxWFDeT2mcikm8pPxM7BFlBAweIehhb4+/Ocfqm0qMDd
	 ZlM52yjoQTHdkWx3+TeutK3SgEhLZLqosELdu2CvfFh1jeb57gAMDGoQGccSoWigO6OdR
	 yk5Zm5vbNYTwpwpndgn9EMHe68shsxc5N+scVy8XPvjLDPMTqVWQWW7SYSCjnNNaEaecC
	 oseA+Y+MPLnNOt+SDxP+bl7cYOSX+koA70Zcq+3sXYIO9AhTUyCNpq4WQ0NBIj7h1yx9Z
	 EV4YkKbbr06XOxhXaOFKzJ+tbm/ZYE1MeRddWYX0XZIB3vKPrznydBtWn4MLhs13PHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MfsM7yGk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4ehNhAz7;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MfsM7yGk;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4ehNhAz7;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706C5606A327;
	Mon, 30 Nov 2026 13:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MfsM7yGk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4ehNhAz7;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MfsM7yGk;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4ehNhAz7
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5EA6221F67;
	Mon, 30 Nov 2026 13:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796044093; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MR7AhTDUP1G84kZaQHehIdJUQub+Zi3Trs3a7pLDeww=;
	b=MfsM7yGkQq5HvNWzMVCaRXKkBLaL7hwARK7qbyT6sTeg+CziHv0TokhCv0dCphg9a55euk
	gpNPY/o7NVab3O7YpL4yjL3NFjrPInTnnHJCmJ/s5vwonF2JnK1psDRQdVJXH0TPPczmx0
	nEyvOsV3Bqc4h/gsb60N1tQZ5wSJvTs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796044093;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MR7AhTDUP1G84kZaQHehIdJUQub+Zi3Trs3a7pLDeww=;
	b=4ehNhAz76DNxEzAXE3BxRN6hIBwW22EhlXub064UhOYIKh46hXPDrCJ7z6A9GN7u1Md++2
	ZstrGhQcARIVTVDg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=MfsM7yGk;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=4ehNhAz7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796044093; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MR7AhTDUP1G84kZaQHehIdJUQub+Zi3Trs3a7pLDeww=;
	b=MfsM7yGkQq5HvNWzMVCaRXKkBLaL7hwARK7qbyT6sTeg+CziHv0TokhCv0dCphg9a55euk
	gpNPY/o7NVab3O7YpL4yjL3NFjrPInTnnHJCmJ/s5vwonF2JnK1psDRQdVJXH0TPPczmx0
	nEyvOsV3Bqc4h/gsb60N1tQZ5wSJvTs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796044093;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MR7AhTDUP1G84kZaQHehIdJUQub+Zi3Trs3a7pLDeww=;
	b=4ehNhAz76DNxEzAXE3BxRN6hIBwW22EhlXub064UhOYIKh46hXPDrCJ7z6A9GN7u1Md++2
	ZstrGhQcARIVTVDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2C5F113326;
	Mon, 30 Nov 2026 13:08:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9+ZhAj11DWvZPAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:08:13 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9688551366; Mon, 30 Nov 2026 14:08:03 +0100 (CET)
Date: Mon, 30 Nov 2026 14:08:03 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH] nsfs: fix the ns_id_req kernel-doc prose
Message-ID: <p72kirzp5bxxsnag4iwyj2ur5yf3xplhe5kzfxjc2cgli6qslf@pstra2x64gjh>
References: <20261128140636.41-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261128140636.41-1-ndokutovich@gmail.com>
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
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.cz:email,suse.cz:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 5EA6221F67

On Sat 28-11-26 17:06:35, Nikolai Dokutovich wrote:
> The paragraphs describing struct ns_id_req were copied from struct
> mnt_id_req: they mention statns(2), which does not exist, and a @param
> member that struct ns_id_req does not have, and they describe the
> listns(2) cursor as a mount ID although listns() lists namespace IDs.
> 
> The member descriptions were fixed earlier; describe the cursor that
> actually exists.
> 
> Fixes: 76b6f5dfb3fd ("nstree: add listns()")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/uapi/linux/nsfs.h | 13 +++++--------
>  1 file changed, 5 insertions(+), 8 deletions(-)
> 
> diff --git a/include/uapi/linux/nsfs.h b/include/uapi/linux/nsfs.h
> index e5909266ec3f..0e7013d20d1f 100644
> --- a/include/uapi/linux/nsfs.h
> +++ b/include/uapi/linux/nsfs.h
> @@ -97,16 +97,13 @@ enum ns_type {
>   * struct ns_id_req - namespace ID request structure
>   * @size: size of this structure
>   * @spare: reserved for future use
> - * @ns_id: last namespace ID
> - * @ns_type: bit mask of namespace types to include
> + * @ns_id: last listed namespace ID (or 0 to start at the beginning)
> + * @ns_type: bit mask of enum ns_type values to include (or 0 for all)
>   * @spare2: reserved for future use
> - * @user_ns_id: filter on this user namespace ID (or 0)
> + * @user_ns_id: owning user namespace ID to filter on (or 0 for all, or
> + *              LISTNS_CURRENT_USER for the caller's user namespace)
>   *
> - * Structure for passing namespace ID and miscellaneous parameters to
> - * statns(2) and listns(2).
> - *
> - * For statns(2) @param represents the request mask.
> - * For listns(2) @param represents the last listed mount id (or zero).
> + * Structure for passing parameters to listns(2).
>   */
>  struct ns_id_req {
>  	__u32 size;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
