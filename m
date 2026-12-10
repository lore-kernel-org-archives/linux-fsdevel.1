Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922812;
	b=nPjxvdz2IKVdOuz3CNezc5wyy4TiEs/mTcioPC6TLZ4RitV1Vj+WEuYk2gy0UqSgZcem
	 jkQM7TOflDSqFto4tabtqDprEZMEAnEF/Mfrrzlii95VsohlQd5M/Nl29BI/ieSb+nstL
	 zkJUgVq78kQVYmt8wJtn59f3Vvj5+z2qtEObNKeqUxPZTbWM+nWvWIIFAtZAYGrmppjvX
	 tqmJxRheMlIplvkqg9o9c1dyzHr5zxi3kiz14ZwJojsu8t78+TJ0OJtN4RoDd/YsY/5yw
	 08TLZcQkWHATlxWbBqduuxgGWjOW5AEZZI6NFbhV5dUn5JgA/sjp20YPpK0NMagUzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922812;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=TL6Ph8+VgRNTpOp1Dv2D7wP+SfaKPH8CNpTlsJcmoKM=;
	b=Umaj1705oL4C/Qc5zOK+KThSAo9t6+DOr6B9bgBuQQ2r5MWKTcehdqqTL3pZlFuOnUa5
	 ujB3j9mmKVKWmWlDomxFUVEpXjk9W1xIouCZ9dq+URZ1cBPftT9PVdXA1ysFrf1RVdHK3
	 UHWf4nfQtaLReCjSxPrxVoZaQSYRDjY9c/YKdVx9iqOm5FDmXuL/VNolwk1LXEh5Wcafs
	 YMVSnPMmV7m6PcSkTRa4O6IExaNluA6CsHBHQnY06QAunxgU38XI4tbjJbeBFxKB8NNu6
	 iHkj/Yi5uR08YAuPvO+H4EiBSaW18jVDgTL/ppNDVNIp77adbLpmH14hhMrOlthmnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o3uXoEpR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YLssUnu4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o3uXoEpR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YLssUnu4;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE066606A331;
	Thu, 10 Dec 2026 17:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE066606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o3uXoEpR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YLssUnu4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o3uXoEpR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YLssUnu4
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 69E4933966;
	Thu, 10 Dec 2026 17:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922808; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TL6Ph8+VgRNTpOp1Dv2D7wP+SfaKPH8CNpTlsJcmoKM=;
	b=o3uXoEpRuabvNvaXs6XbobdlsF2IDwFrUT79H/lxnKMf4Jef8V8CieCJxURb3lVa633X1e
	sO86Slo84q+VOh+XLF/9h5glIHH4qTinpJhzEwQQvYiBpBxsUv6XmXbMQ62vZV7MtzbjgJ
	8HPtmEoxim+IhOdXgZxSgrdTnDufgGw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922808;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TL6Ph8+VgRNTpOp1Dv2D7wP+SfaKPH8CNpTlsJcmoKM=;
	b=YLssUnu4tQawAaV3zWf+TzsO1gAxXMnFKNE/qB+0ovXOd8uAw0Fhqpq8Sn3G/oPNXOlXHQ
	Eyiie5yStCiCKEDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=o3uXoEpR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YLssUnu4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922808; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TL6Ph8+VgRNTpOp1Dv2D7wP+SfaKPH8CNpTlsJcmoKM=;
	b=o3uXoEpRuabvNvaXs6XbobdlsF2IDwFrUT79H/lxnKMf4Jef8V8CieCJxURb3lVa633X1e
	sO86Slo84q+VOh+XLF/9h5glIHH4qTinpJhzEwQQvYiBpBxsUv6XmXbMQ62vZV7MtzbjgJ
	8HPtmEoxim+IhOdXgZxSgrdTnDufgGw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922808;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TL6Ph8+VgRNTpOp1Dv2D7wP+SfaKPH8CNpTlsJcmoKM=;
	b=YLssUnu4tQawAaV3zWf+TzsO1gAxXMnFKNE/qB+0ovXOd8uAw0Fhqpq8Sn3G/oPNXOlXHQ
	Eyiie5yStCiCKEDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3D75B13527;
	Thu, 10 Dec 2026 17:13:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gPbMBrjdGmvgFgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 10 Dec 2026 17:13:28 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BC264CA11D; Thu, 10 Dec 2026 18:13:23 +0100 (CET)
Date: Thu, 10 Dec 2026 18:13:23 +0100
From: Jan Kara <jack@suse.cz>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Miklos Szeredi <mszeredi@redhat.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v2] fsnotify: use rcu_access_pointer() to test the mark
 connector pointers
Message-ID: <u53qdgxysm5nj6oidiizt44w6jjkh5yzqzwcdznke2rrueklvi@i3jocvzmidqn>
References: <20261204055335.1900438-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261204055335.1900438-1-zhangjiayi1014@gmail.com>
X-Rspamd-Queue-Id: 69E4933966
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[10];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[f968afcac117a84b7f14];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,kernel.org,zeniv.linux.org.uk,redhat.com,vger.kernel.org,syzkaller.appspotmail.com,googlegroups.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim]
X-Spam-Level: 
X-Spam-Score: -11.51

On Fri 04-12-26 05:53:35, Jiayi Zhang wrote:
> fsnotify() skips objects without marks by testing sb_marks,
> mnt_fsnotify_marks, i_fsnotify_marks and n_fsnotify_marks for NULL
> before it takes SRCU, and fsnotify_mnt() and mnt_notify_add() do the
> same for n_fsnotify_marks. These are __rcu pointers that
> fsnotify_detach_connector_from_object() clears with
> rcu_assign_pointer() when the last mark goes away, but the tests read
> them with plain loads. KCSAN reports (found by syzbot):
> 
>   BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object
> 
>   write (marked) to 0xffff88810024bbb8 of 8 bytes by task 4110 on cpu 1:
>    fsnotify_detach_connector_from_object+0x319/0x370 fs/notify/mark.c:423
>    fsnotify_put_mark+0x1d8/0x590 fs/notify/mark.c:476
>    __do_sys_inotify_rm_watch fs/notify/inotify/inotify_user.c:796 [inline]
>    ...
> 
>   read to 0xffff88810024bbb8 of 8 bytes by task 11515 on cpu 0:
>    fsnotify+0x339/0x18b0 fs/notify/fsnotify.c:542
>    __fsnotify_parent+0x2f8/0x3a0 fs/notify/fsnotify.c:241
>    fsnotify_parent include/linux/fsnotify.h:96 [inline]
>    ...
> 
> The race has no functional effect: the tests only compare the pointers
> with NULL to skip the SRCU section, and a stale value only means one
> event is or is not delivered to a mark that is being added or removed
> at that moment. The plain loads still let the compiler tear or reload
> them, and KCSAN reports them.
> 
> Use rcu_access_pointer(), the accessor for testing an __rcu pointer
> without dereferencing it, for these tests. struct
> fsnotify_mark_connector is an incomplete type in most users of
> fs/mount.h, and rcu_access_pointer() expands to typeof(*p), which
> GCC 8 rejects for an incomplete type. So keep mnt_notify_add() as a
> thin inline wrapper there and move the test of the marks into
> __mnt_notify_add() in fs/namespace.c.
> 
> Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
> Link: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

I've added the patch to my tree.

								Honza

> ---
> v2:
> - Move the test of the marks out of mnt_notify_add() in fs/mount.h into
>   __mnt_notify_add() in fs/namespace.c, as Jan suggested, so fs/mount.h
>   needs no fsnotify internals. v1 failed to build with GCC 8 in every
>   file that includes fs/mount.h without the definition of the connector
>   (reported by the kernel test robot:
>   https://lore.kernel.org/oe-kbuild-all/20261203083353.XuNYnFsf-lkp@intel.com/).
> - Replace Reported-by:/Closes: with Link:. The syzbot title also covers
>   the i_fsnotify_mask stores in fsnotify_detach_connector_from_object()
>   (see below), which this patch does not change, so it should not close
>   the syzbot bug.
> v1:https://lore.kernel.org/all/20261202181338.4162502-1-zhangjiayi1014@gmail.com/
> 
> Build test of v2: x86_64 defconfig with AUTOFS_FS, FANOTIFY and
> AUDITSYSCALL, GCC 8.5.0, make W=1 fs/ kernel/auditsc.o: no errors and
> no warnings in the changed files. With v1 the same build fails in 19
> files (fs/autofs/*, fs/stat.c, fs/pidfs.c, ...) with the error the
> robot reported.
> 
> The syzbot report is in syzbot's moderation queue and was not sent to
> the lists; the Link: shows it. kernel/auditsc.c has the same
> plain test of i_fsnotify_marks in two places; that change is sent to
> the audit maintainers separately and is unchanged (auditsc.c includes
> linux/fsnotify_backend.h).
> 
> This conflicts with patch 5 of Amir's series "Partition the fanotify
> watchers by type" (v3), which moves the n_fsnotify_marks test out of
> fsnotify() into fsnotify_mnt(). If that series goes in first, I will
> rebase on top of it.
> 
> syzbot has no reproducer. v1 was tested in QEMU (2 CPUs, the syzbot
> config, kernel 8d7fe9885c62) with a test program in which threads
> open() and close() one file while other threads add and remove an
> inotify watch on it, with KCSAN switched on at run time and a report
> filter for the functions on both sides. Without the patch all 5
> instances reported a race under this title within about 90 seconds,
> 4 of them this pair (fsnotify.c:542 against mark.c:423). The same
> title also covers the i_fsnotify_mask stores in
> fsnotify_detach_connector_from_object(), which this patch does not
> change; with this patch alone the instances stopped at that pair
> after 98 to 159 seconds. The runtime test was not
> repeated for v2: the change is in mnt_notify_add(), which the test
> program does not call.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  fs/mount.h           |    9 +++------
>  fs/namespace.c       |   10 ++++++++++
>  fs/notify/fsnotify.c |   12 ++++++------
>  3 files changed, 19 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/mount.h b/fs/mount.h
> index 4d23cad..5259a4b 100644
> --- a/fs/mount.h
> +++ b/fs/mount.h
> @@ -238,17 +238,14 @@ static inline struct mnt_namespace *to_mnt_ns(struct ns_common *ns)
>  }
>  
>  #ifdef CONFIG_FSNOTIFY
> +void __mnt_notify_add(struct mount *m);
> +
>  static inline void mnt_notify_add(struct mount *m)
>  {
>  	/* queued already under this namespace_sem hold */
>  	if (!list_empty(&m->to_notify))
>  		return;
> -	/* Optimize the case where there are no watches */
> -	if ((m->mnt_ns && m->mnt_ns->n_fsnotify_marks) ||
> -	    (m->prev_ns && m->prev_ns->n_fsnotify_marks))
> -		list_add_tail(&m->to_notify, &notify_list);
> -	else
> -		m->prev_ns = m->mnt_ns;
> +	__mnt_notify_add(m);
>  }
>  #else
>  static inline void mnt_notify_add(struct mount *m)
> diff --git a/fs/namespace.c b/fs/namespace.c
> index aecd05a..f01d9d8 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -1716,6 +1716,16 @@ int may_umount(struct vfsmount *mnt)
>  EXPORT_SYMBOL(may_umount);
>  
>  #ifdef CONFIG_FSNOTIFY
> +void __mnt_notify_add(struct mount *m)
> +{
> +	/* Optimize the case where there are no watches */
> +	if ((m->mnt_ns && rcu_access_pointer(m->mnt_ns->n_fsnotify_marks)) ||
> +	    (m->prev_ns && rcu_access_pointer(m->prev_ns->n_fsnotify_marks)))
> +		list_add_tail(&m->to_notify, &notify_list);
> +	else
> +		m->prev_ns = m->mnt_ns;
> +}
> +
>  static void mnt_notify(struct mount *p)
>  {
>  	if (!p->prev_ns && p->mnt_ns) {
> diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
> index 8657bb9..a496220 100644
> --- a/fs/notify/fsnotify.c
> +++ b/fs/notify/fsnotify.c
> @@ -537,11 +537,11 @@ int fsnotify(__u32 mask, const void *data, int data_type, struct inode *dir,
>  	 * SRCU because we have no references to any objects and do not
>  	 * need SRCU to keep them "alive".
>  	 */
> -	if ((!sbinfo || !sbinfo->sb_marks) &&
> -	    (!mnt || !mnt->mnt_fsnotify_marks) &&
> -	    (!inode || !inode->i_fsnotify_marks) &&
> -	    (!inode2 || !inode2->i_fsnotify_marks) &&
> -	    (!mnt_data || !mnt_data->ns->n_fsnotify_marks))
> +	if ((!sbinfo || !rcu_access_pointer(sbinfo->sb_marks)) &&
> +	    (!mnt || !rcu_access_pointer(mnt->mnt_fsnotify_marks)) &&
> +	    (!inode || !rcu_access_pointer(inode->i_fsnotify_marks)) &&
> +	    (!inode2 || !rcu_access_pointer(inode2->i_fsnotify_marks)) &&
> +	    (!mnt_data || !rcu_access_pointer(mnt_data->ns->n_fsnotify_marks)))
>  		return 0;
>  
>  	if (sb)
> @@ -710,7 +710,7 @@ void fsnotify_mnt(__u32 mask, struct mnt_namespace *ns, struct vfsmount *mnt)
>  	 * This is an optimization as well as making sure fsnotify_init() has
>  	 * been called.
>  	 */
> -	if (!ns->n_fsnotify_marks)
> +	if (!rcu_access_pointer(ns->n_fsnotify_marks))
>  		return;
>  
>  	fsnotify(mask, &data, FSNOTIFY_EVENT_MNT, NULL, NULL, NULL, 0);
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
