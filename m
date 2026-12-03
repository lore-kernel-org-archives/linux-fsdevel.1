Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292862;
	b=IwajDw3wt/1rTReTVXyxN7Ib51NqtPEVOx/tLDiUpRlpzQ54a5A9lBPRrkU6PwOM3YT0
	 zviwr36N87ZsDczoOT4SjC9ef5Tfflv2f5ga081F6WB9MkqGriCNIEN+qkCO+rWWRk6Ih
	 rkcvEG+t3BUaxftj+E3Fuu+vA5TQoGv0kFtYRPUMI9q4/91ob+5sGCCoFQsgOkvhgWrAH
	 M5/gWRma4LpvCBCOgr+SVpEaZx397SkQt1/srWDYmJPSAH9Sd3dO/X/hcMkg9FmXuSqeu
	 P6Nsm5UgNckzdzjWFBz5IXiTdMcafjHq/bLYbUtQRbbX0x6qLYqq6ZlefknqXgPjK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292862;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=699o3sMzgN2LB7TNhZkzVVadkVdweqgRxFbkdNr65P0=;
	b=An06qy9RJ7oIdHmmr01LYym8UuZYFDZyYq+ksF/I9AKVRsKhrxEkp2MxuyixKzGfhRxr
	 DmKr6gHgXNTuat/6PgW07B8RI7hmp1fIvdt9RnJ5JirD29UBFnGgO0VmlnTh+rNkkn7ac
	 o9I4I6E8SJWjmTbWi+wx4V7jLNTfhmTiH0kA6T9uqzM6V8J6khYgkuvoYEjcdyOcUlKc6
	 Eysi+zbdMnwzk70jhtHi3hlQaZh6gowyzMer7UFGMCDRZj0kE6Q4+4txyL+bvy63lr1cb
	 6XaLpe8Bw7tMPd8fM3ZghyBuhjCVxb2is/wfKHgPrQzqpTXHOb86yh+pDS3n6DZ6Z2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Z9lXwBYl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7Yw3KLNI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Q4PgnxLB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cyOHgg87;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9818B606A33D;
	Thu,  3 Dec 2026 10:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9818B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Z9lXwBYl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7Yw3KLNI;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Q4PgnxLB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cyOHgg87
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4D8FC3441A;
	Thu,  3 Dec 2026 10:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796292859; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=699o3sMzgN2LB7TNhZkzVVadkVdweqgRxFbkdNr65P0=;
	b=Z9lXwBYly/CmsXt7B6notH5jt5vaDVImQqehaoOhv7hCjrWakhnH0unQ4ssayn2vLxMHea
	IQz6aNflSEkoXmI16D2tZSubSe1DT1oxkXjMdvNnIRMZ9h9zoVL3tI4JKRuP3jiIXRcE86
	gGE/z3kacFvOOk/BbGEeWj9yMUWL5FA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796292859;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=699o3sMzgN2LB7TNhZkzVVadkVdweqgRxFbkdNr65P0=;
	b=7Yw3KLNI7GAV03X+JBUQm532phmLm/w1/FFbKIdAGvQah4/9m0+7etPP4LKUjlBkIiDe+e
	cT9wAoR8yLElDKBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Q4PgnxLB;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=cyOHgg87
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796292858; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=699o3sMzgN2LB7TNhZkzVVadkVdweqgRxFbkdNr65P0=;
	b=Q4PgnxLB37r6OGbBk4p8NOWdcAd2A2hhcFvwOJHeRY8o45i5J7hDA+E2PkMJFetirthMxz
	GttwaQTmyogRPdtHES1nnPva/sPFlW4F/m/Nk0C7/zHrWwU+4JxJkFAfF681mriPmpEujQ
	EY/0YM2C26tmx9OKCYcqvy4fWqvDi6I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796292858;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=699o3sMzgN2LB7TNhZkzVVadkVdweqgRxFbkdNr65P0=;
	b=cyOHgg87dNYXiRdxh3zX3d7QfIUdDQ9dk/+am0j6Tag+WVMmBEo2kJDRySYV/45aWm3qIa
	Q38snD5fvIgNnJDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 23BDE134F6;
	Thu,  3 Dec 2026 10:14:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hFKzAPpAEWsqEQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 10:14:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A8BE68D7E9; Thu, 03 Dec 2026 11:14:17 +0100 (CET)
Date: Thu, 3 Dec 2026 11:14:17 +0100
From: Jan Kara <jack@suse.cz>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+f2d61c1b2357c03fb539@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] fsnotify: use WRITE_ONCE() when clearing the object mask
 on detach
Message-ID: <m7ytjwzh4b67vdym3chslsx7evvkvkxv27hkti7s6j33jcev5n@o57pacwecsh7>
References: <20261202175745.4134238-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261202175745.4134238-1-zhangjiayi1014@gmail.com>
X-Rspamd-Queue-Id: 4D8FC3441A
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
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,vger.kernel.org,syzkaller.appspotmail.com,googlegroups.com];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[f2d61c1b2357c03fb539];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[appspotmail.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,syzkaller.appspot.com:url,suse.com:email,suse.cz:dkim]
X-Spam-Score: -11.51

On Wed 02-12-26 17:57:45, Jiayi Zhang wrote:
> fsnotify_detach_connector_from_object() clears the fsnotify mask of the
> inode, mount, superblock or mount namespace with a plain store. The
> mask is read without locks: __fsnotify_parent() and fsnotify() read it
> with READ_ONCE(), and __fsnotify_recalc_mask() writes it with
> WRITE_ONCE() for that reason. KCSAN reports the plain store:
> 
>   BUG: KCSAN: data-race in __fsnotify_parent / fsnotify_detach_connector_from_object
> 
>   write to 0xffff888101690808 of 4 bytes by task 3372 on cpu 1:
>    fsnotify_detach_connector_from_object+0x1e3/0x370 fs/notify/mark.c:409
>    fsnotify_put_mark+0x1d8/0x590 fs/notify/mark.c:476
>    __do_sys_inotify_rm_watch fs/notify/inotify/inotify_user.c:796 [inline]
> 
>   read (marked) to 0xffff888101690808 of 4 bytes by task 3017 on cpu 0:
>    fsnotify_object_watched fs/notify/fsnotify.c:152 [inline]
>    __fsnotify_parent+0xfd/0x3a0 fs/notify/fsnotify.c:202
> 
> The race has no functional effect: the store writes a constant zero to
> an aligned u32, and a reader that still sees the old mask goes on to
> look up the marks as before. Commit 35ceae44742e ("fsnotify: Avoid
> data race between fsnotify_recalc_mask() and fsnotify_object_watched()")
> marked the readers and the store in __fsnotify_recalc_mask() but not
> these four stores. Use WRITE_ONCE() for them too. KCSAN reports the plain store only with
> CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=n, as on syzbot.
> 
> Fixes: 35ceae44742e ("fsnotify: Avoid data race between fsnotify_recalc_mask() and fsnotify_object_watched()")
> Reported-by: syzbot+f2d61c1b2357c03fb539@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f2d61c1b2357c03fb539
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

There are many more place where mask modifications are problematic
(actually not only theoretically with KCSAN but even practically). This
needs more thought and planning than this band aid.

								Honza

> ---
> The syzbot report is in syzbot's moderation queue and was not sent to
> the lists; the Closes: link shows it.
> 
> The syzbot reproducer only mounts an image; the race comes from
> inotify users running on the syzbot machines. Tested in QEMU instead
> with a small program that runs open() and inotify_add_watch()/
> inotify_rm_watch() on one file in parallel threads, with KCSAN on and
> unrelated races filtered: without the patch 1 of 5 instances reported
> this race first; with the patch none of 10 did. Both runs also report
> other races in fsnotify (for example fsnotify_free_mark() against
> fsnotify_handle_inode_event(), and the plain read of the connector
> pointer in fsnotify()), which this patch does not address.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  fs/notify/mark.c |    8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/notify/mark.c b/fs/notify/mark.c
> index cb07f42..d24941b 100644
> --- a/fs/notify/mark.c
> +++ b/fs/notify/mark.c
> @@ -406,18 +406,18 @@ static void *fsnotify_detach_connector_from_object(
>  
>  	if (conn->type == FSNOTIFY_OBJ_TYPE_INODE) {
>  		inode = fsnotify_conn_inode(conn);
> -		inode->i_fsnotify_mask = 0;
> +		WRITE_ONCE(inode->i_fsnotify_mask, 0);
>  		fsnotify_untrack_connector(conn);
>  
>  		/* Unpin inode when detaching from connector */
>  		if (!(conn->flags & FSNOTIFY_CONN_FLAG_HAS_IREF))
>  			inode = NULL;
>  	} else if (conn->type == FSNOTIFY_OBJ_TYPE_VFSMOUNT) {
> -		fsnotify_conn_mount(conn)->mnt_fsnotify_mask = 0;
> +		WRITE_ONCE(fsnotify_conn_mount(conn)->mnt_fsnotify_mask, 0);
>  	} else if (conn->type == FSNOTIFY_OBJ_TYPE_SB) {
> -		fsnotify_conn_sb(conn)->s_fsnotify_mask = 0;
> +		WRITE_ONCE(fsnotify_conn_sb(conn)->s_fsnotify_mask, 0);
>  	} else if (conn->type == FSNOTIFY_OBJ_TYPE_MNTNS) {
> -		fsnotify_conn_mntns(conn)->n_fsnotify_mask = 0;
> +		WRITE_ONCE(fsnotify_conn_mntns(conn)->n_fsnotify_mask, 0);
>  	}
>  
>  	rcu_assign_pointer(*connp, NULL);
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
