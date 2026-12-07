Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659801;
	b=Z2KIwro2NQD4S9mRFFxCd6Su/TRLlDnfZsrjjBDaREsfZTfmzYyoodx3+YTsRzqr6NaM
	 xqwh9hqKLDfF8Qdf+MGfM8kNzvz4fNwxP0Ij+ijVi0+ml0pdLV58avIVMGke/HdHttA27
	 Al1UtlQpwocdX/2+daJrrirYTkgYadtNcE9KMO/nKM1FvrmbPoQgzeMSIRQ2esM80I5h/
	 ca2naejlqtqurCbfXxOJc1IeMZywJA51ZFd9WiERVr6TLSj9y7RI8Ej9LHwAD+WlawwpT
	 uusIW9irfZw8t25zHezgZ18m4qHxDdF1+jGxOilQFdUkbL1QkZVrJlRw4SRwNrNREbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659801;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=+ln8o4vEKoQZeSPSc25o5j2ldLEHY1woQM7J63RbaMM=;
	b=rfSl5lsMWq0iUSI/OHLLNfgbPFwp6prBPhMMdaeGjeO+MgpGoWHICsK7RdolQ3a7ikmk
	 9sfu4Sr2V3OB/j5cLMpR47r/meOjT/N1hws8regE7AMl2LvmZZE1lSuYhxVCbw7PHbzco
	 5bXGJjsfJl/stklKMUJl0aEzRD1dgFjdn6OzifQOHPeuUVP0OB0E0y+aDelwHGr3SpAmp
	 bIaqJ/LstJ/fSuo5e3h5QuOq4LfRjmGM+r8uHhStB3DfIC/kxgj/sYJAWHTJCGHFptTX9
	 bpf/M2eTmi94Q+kCYmSsnGYvQjAM1RsVQ1vDS8d9G/gcWZOU6WDepj5ZOnYCaMJseHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tvPQq7pd;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g5AiaXxV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JjVqkrTJ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o4Eks6YA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B784606A337;
	Mon,  7 Dec 2026 16:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B784606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tvPQq7pd;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g5AiaXxV;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=JjVqkrTJ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=o4Eks6YA
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2ADFC34E5A;
	Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796659799; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ln8o4vEKoQZeSPSc25o5j2ldLEHY1woQM7J63RbaMM=;
	b=tvPQq7pdUDFIn53bAMu4yAnoqSo6TSPzkstz7ilbmerU1VrVEXqBLFt02FPYO5/+P2k7jY
	6TqnVkAka4LZDyi4Wm4ohNtmOK+Mwp9M23BSJ8ENG1K8rEWOswjsNYhSo0fwHndIe3ZPwB
	4b8gNrYWBLTwlibpzycu0ZdSeVSVzNA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796659799;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ln8o4vEKoQZeSPSc25o5j2ldLEHY1woQM7J63RbaMM=;
	b=g5AiaXxV8vU1Yzm+AAz8E/1jLAFpKkVD2kGx1WlO5u4aX5Yy/fzDHNzFS47IDKOPKTgugH
	3cFIrdEc/AVqobCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796659798; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ln8o4vEKoQZeSPSc25o5j2ldLEHY1woQM7J63RbaMM=;
	b=JjVqkrTJiZhSFOvIAOjG1R3LdOq2uCyF0FtrC6Lil1qmZV2kHR4zQ/+wc/W6lGwZkdSj+S
	OF2ozEftGeH9cOrNkyVUmNyQ6bhmJgJvAO8ma9qucVQJkQko8n83uK9HJ8Iq1ksHr7n1Vs
	c3pilVFnXwXLk7QrswgWuSIdf+FRe3I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796659798;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ln8o4vEKoQZeSPSc25o5j2ldLEHY1woQM7J63RbaMM=;
	b=o4Eks6YA85O8J7Ii4Ku7fIVbawVYXZXhMKMvsCaZQ8FuRXwRU8RbmXLHwXvXyaKDixOzgX
	4mnJLBRxCU6u2HDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B9196134C6;
	Mon,  7 Dec 2026 16:09:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Nim2JFXaFmt/UAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 16:09:57 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 403A2B0412; Mon, 07 Dec 2026 17:09:42 +0100 (CET)
Date: Mon, 7 Dec 2026 17:09:42 +0100
From: Jan Kara <jack@suse.cz>
To: listout@listout.xyz
Cc: jack@suse.cz, amir73il@gmail.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzbot+21acc08140e9f736ec77@syzkaller.appspotmail.com, 
	Brahmajit Das <bdas@suse.de>
Subject: Re: [PATCH] inotify: avoid transient zero mask when updating an
 existing watch
Message-ID: <qdaahsxg2fe6i6pyk4fnrl2ug7e75ff3wfvrrzgm7hzzf5cp3v@utvfa7zx6nhw>
References: <6b123d7d.af49525d.22c80d.01e2.GAE@google.com>
 <20261204071839.1136609-1-listout@listout.xyz>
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
In-Reply-To: <20261204071839.1136609-1-listout@listout.xyz>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[21acc08140e9f736ec77];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,vger.kernel.org,syzkaller.appspotmail.com,suse.de];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,syzkaller.appspot.com:url,appspotmail.com:email,suse.de:email,imap1.dmz-prg2.suse.org:helo,listout.xyz:email]
X-Spam-Score: -11.30

On Fri 04-12-26 12:48:39, listout@listout.xyz wrote:
> From: Brahmajit Das <bdas@suse.de>
> 
> inotify_update_existing_watch() updates fsn_mark->mask under
> fsn_mark->lock in two steps when replacing the mask:
> 
> 	fsn_mark->mask = 0;
> 	fsn_mark->mask |= inotify_arg_to_mask(inode, arg);
> 
> send_to_group() reads mark->mask locklessly under fsnotify_mark_srcu,
> so a concurrent event can see the intermediate zero mask. The event is
> then dropped even if the watch reports it in both the old and new
> state. KCSAN reports this as a data race.
> 
> Build the new mask and flags in local variables and publish each with a
> single WRITE_ONCE(). Annotate the lockless read in send_to_group() with
> READ_ONCE().
> 
> There is no reproducer. The change was build-tested with KCSAN enabled
> but not runtime-tested.
> 
> This patch was developed with help from an AI coding assistant.
> 
> Reported-by: syzbot+21acc08140e9f736ec77@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=21acc08140e9f736ec77
> Signed-off-by: Brahmajit Das <bdas@suse.de>

I already have a similar fix somewhere in my overfilled inbox. The problem
is this isn't a whole story. Other fsnotify backends have similar potential
problem so we need to put more thought into how to make mask handling safe
overall instead of just papering over the issues locally.

								Honza

> ---
>  fs/notify/fsnotify.c             |  2 +-
>  fs/notify/inotify/inotify_user.c | 23 +++++++++++++++++------
>  2 files changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
> index 8657bb94dfa8..449d8bca27ee 100644
> --- a/fs/notify/fsnotify.c
> +++ b/fs/notify/fsnotify.c
> @@ -358,7 +358,7 @@ static int send_to_group(__u32 mask, const void *data, int data_type,
>  	/* Are any of the group marks interested in this event? */
>  	fsnotify_foreach_iter_mark_type(iter_info, mark, type) {
>  		group = mark->group;
> -		marks_mask |= mark->mask;
> +		marks_mask |= READ_ONCE(mark->mask);
>  		marks_ignore_mask |=
>  			fsnotify_effective_ignore_mask(mark, is_dir, type);
>  	}
> diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
> index 5f19c24ec187..aa0fde88013e 100644
> --- a/fs/notify/inotify/inotify_user.c
> +++ b/fs/notify/inotify/inotify_user.c
> @@ -541,6 +541,8 @@ static int inotify_update_existing_watch(struct fsnotify_group *group,
>  	struct inotify_inode_mark *i_mark;
>  	int replace = !(arg & IN_MASK_ADD);
>  	int create = (arg & IN_MASK_CREATE);
> +	unsigned int flags;
> +	__u32 mask;
>  	int ret;
>  
>  	fsn_mark = fsnotify_find_inode_mark(inode, group);
> @@ -554,12 +556,21 @@ static int inotify_update_existing_watch(struct fsnotify_group *group,
>  	i_mark = container_of(fsn_mark, struct inotify_inode_mark, fsn_mark);
>  
>  	spin_lock(&fsn_mark->lock);
> -	if (replace) {
> -		fsn_mark->mask = 0;
> -		fsn_mark->flags &= ~INOTIFY_MARK_FLAGS;
> -	}
> -	fsn_mark->mask |= inotify_arg_to_mask(inode, arg);
> -	fsn_mark->flags |= inotify_arg_to_flags(arg);
> +	/*
> +	 * Event delivery reads the mark mask locklessly under SRCU, so build
> +	 * the new values locally and publish each with a single store.
> +	 * Otherwise a concurrent reader could see a transient zero mask and
> +	 * drop an event the watch was meant to report in both its old and
> +	 * new state.
> +	 */
> +	mask = replace ? 0 : fsn_mark->mask;
> +	flags = fsn_mark->flags;
> +	if (replace)
> +		flags &= ~INOTIFY_MARK_FLAGS;
> +	mask |= inotify_arg_to_mask(inode, arg);
> +	flags |= inotify_arg_to_flags(arg);
> +	WRITE_ONCE(fsn_mark->mask, mask);
> +	WRITE_ONCE(fsn_mark->flags, flags);
>  	spin_unlock(&fsn_mark->lock);
>  
>  	fsnotify_recalc_mask(fsn_mark->connector);
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
