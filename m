Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659617;
	b=vk8q/uZopZ9J//9lUwKJLnRVYdYNWh0P67KdjNBOmHG881KTgWqWa3b4HXswrsN57rAq
	 hzkZI+NYvR4Y0GCErP9ICXr/TvmGdKP/4/phT8yDlfqEvoH/XIh1typqD4vqdDaCrXRbj
	 ybk5EMkDjQKW3HRcvoHjkpjEAhqvzd/iZaQ+49TKVg62trFDyqOTZ9JBMQ/nV+eIK8hqk
	 MGZ4oMeBOn9HkvYF7FP9bPAZdZvgQQV8rngnUiA87ZCEaTRat3wFSK5BLeLNYPph4idJw
	 dJXn7WBLduey5/WLEbLqFMD6xdDEKMxQoJu8La0PgoaLrGSlNKvCZHbH3iWd8sI9tNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659617;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=9zC7UGwCO00j8Ge4lBSCCD5KlvirNEfLtGLPcqCKKSQ=;
	b=296enBBUm9YOQuYXIdKoJP8eNdQCkMGCQoIYSQXU4jZyPqwmGoSLwgPQeduhfLcTvVsw
	 EKe4cmB3nDvy2/ZqouelpmOIfWb7JPmK3j0REH7fx75U0n6gL8gibXEkXESBAoqelp9n7
	 XtofhDUrWteWJIY63HKdbZPhi0gmgBssa/9nVYUbs5x34gOqttEfVzGF0S5n1RNaZpUH5
	 N+xeL6pkqcdpBePcGtbeGlAGcSAxWPoX3MYxVONHu3icPf/CUjA9TxL/p9ozlG6BvJQm1
	 ZbxPx2ODZqFWQxcfdBGNM4DzZunVCcQ1cBPb2xI+zX75U28b5Usl76zmSU1Ke99xMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bJCqffqE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GqfM5uUx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="VKu4lq/B";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9Tr8twY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5906606A31D;
	Mon,  7 Dec 2026 16:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5906606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bJCqffqE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GqfM5uUx;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VKu4lq/B;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9Tr8twY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 49D761F45B;
	Mon,  7 Dec 2026 16:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796659614; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9zC7UGwCO00j8Ge4lBSCCD5KlvirNEfLtGLPcqCKKSQ=;
	b=bJCqffqExkHev+iwgRQwLjEaRtxCwlXj1foEwMnUCbtjXxlSrAIMILdHOtc0HAbAILpIhZ
	3TfbTw3ff7ykSUUkJFbns4Hgh6KusmAhqiwNpuKVPN7yjVnWnpkeneaYMk33aEXbuApjEu
	xwKGTjXgm30SqDGc0rPErbR3+haK3q4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796659614;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9zC7UGwCO00j8Ge4lBSCCD5KlvirNEfLtGLPcqCKKSQ=;
	b=GqfM5uUxx7Mr1PW5nEWng7XpL6mwzwAXQIH8ZOQ/hTJyQ/a8oZ06S0TbCNjc/twY1UDrEi
	6TmnLjCqNC/XLcCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796659613; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9zC7UGwCO00j8Ge4lBSCCD5KlvirNEfLtGLPcqCKKSQ=;
	b=VKu4lq/BXMTm0tgS2k9c4k/U29QNrp0+CTH4RLGL9RA73/TZZCjbln+6fL5LVv8ODLbzZD
	Hn3LYDjhrJS9ey5s0KBxXDqr8tKpmQIK/ZeqIw7jcV0bPK0L15BPblljkZEL6CplPOvB/0
	iR+Rn89vE2fxoUshSxN6Xc61/LcvRpQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796659613;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9zC7UGwCO00j8Ge4lBSCCD5KlvirNEfLtGLPcqCKKSQ=;
	b=t9Tr8twYJMuX8tXKilTubVfcAni9p74xJm2dfI2zPKhjx2JHSuIeoYkPvrPIPslUJFiKXu
	oQULWjIPQU5sFnBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1D1DB134C6;
	Mon,  7 Dec 2026 16:06:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hZ1gOpzZFmtSTQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 16:06:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9E61BB0410; Mon, 07 Dec 2026 17:06:52 +0100 (CET)
Date: Mon, 7 Dec 2026 17:06:52 +0100
From: Jan Kara <jack@suse.cz>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Miklos Szeredi <mszeredi@redhat.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v2] fsnotify: use rcu_access_pointer() to test the mark
 connector pointers
Message-ID: <hzfay3csh6ozmlgmiybgdqud6statzvl7ndhw2d7lc7hhekcdr@djsjnyv22wbl>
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
	TAGGED_RCPT(0.00)[f968afcac117a84b7f14];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,kernel.org,zeniv.linux.org.uk,redhat.com,vger.kernel.org,syzkaller.appspotmail.com,googlegroups.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,syzkaller.appspot.com:url,suse.cz:email]
X-Spam-Score: -11.30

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

Thanks. The fix looks good to me now. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Christian, will you take it through your tree? I can take it through mine
as well but I don't want to sneak in the mount.h change behind your back
;).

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
