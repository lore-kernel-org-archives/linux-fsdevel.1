Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292762;
	b=poLk459S6DVkAexFHVwluEuLFJMpjuiSRpB8yiCvGpgYeQ5+aAyWOYye/JrolnKQtNXQ
	 EADlCi+iKiVXegELuKRg59ccudeiNzNFkypQwLwBcWPMJoaj3OFZxgyfctXmiozvoLEzK
	 5pOPJfNvS0JrvLoPp6N0zYZKuZpCHKHdBhl/RKkK3U7zR7RZRBCWaVAToRh3akDmR+2a+
	 u4RHhzAQIe7pV+0u6veukrES7LPdi6e3LEsQ0yKAPqEzNWj4pSz7PdBFFj3f18VNH5oyF
	 Z6rbN3BW04x3P548cCIfnun81iivkRQrP10OuKWs6sO4ilHn1Z8XV6417RvgLPq99pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292762;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=igfopmQBydaMYjs9ha15NxuF+fks9q12HAdumBr57zs=;
	b=OzsYlM2eI/Z3TfZz2htXHqMIusJILw6/yvJ7AFBR5tJS5vfDo1c+C2fhbGtB3Mg6RcW5
	 4xYV/OIeeM+j9N6po9BwJw5m9CCuhEF11+KP0ZCj89hLFdv7Vb3oglIZmYFoL3y5pykDd
	 0DaRo3RB8hTvF/k5vyhrlmsTeDkePfLQdN5xt6ECAettHdsLhK0fTFq1BhxrZRRAuJEdb
	 RdP/CESKDMLgrKegQ+aO2DZUQtSob2sL82xyOWOYwNroMvRcF9vZPILWFgCIEsxZLAtyh
	 FD2nXvW1JrvHrSYa9blN9NxiMGj7u8tCoMz/WwF3ejW41HIH8hY8Tv7NbaeZhMH76aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cke7Seot;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Dsqppq4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DyhXZtT8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wI7oFZWu;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AF9606A322;
	Thu,  3 Dec 2026 10:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cke7Seot;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Dsqppq4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DyhXZtT8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wI7oFZWu
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B869A1FFF4;
	Thu,  3 Dec 2026 10:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796292760; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=igfopmQBydaMYjs9ha15NxuF+fks9q12HAdumBr57zs=;
	b=cke7SeotjXT5fxLpjqhZr4cryMWHk26P0y9WvrnVxj/y+K0aBEUzwVrDaMr6E6At7qDJyZ
	1aXG+peZlLQVjESeZCtuQtOvVcM+HTCOpqwKP+WD/l7Gf5FH40Lm6uthIeATbxr2k2MXrt
	RP9wKrxa1iHmHQLbGzaUrCHRkdxsUVw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796292760;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=igfopmQBydaMYjs9ha15NxuF+fks9q12HAdumBr57zs=;
	b=5Dsqppq4lO6sflUed7uR14QYY+yQo+g72gMqJCqR+UtURzsU2MwkmW7tkJKn3a3btB9UdC
	NOpw/GspTj4KhiBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796292759; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=igfopmQBydaMYjs9ha15NxuF+fks9q12HAdumBr57zs=;
	b=DyhXZtT8+KbB0Qoa6ziAWnJtag/+Zwes1TD4FGlw4ng9pe5uSnjzRwHmydOUjNW5TX+912
	YPycxfMH5Z3eUBQYkx0daOEtFdnb9An7XpYiF6zZYPkSngNw74HqyHnhPwl9Py1/jOPF8F
	pNsntu44IaGbOBu9HKTV4Y5xcPX/rVk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796292759;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=igfopmQBydaMYjs9ha15NxuF+fks9q12HAdumBr57zs=;
	b=wI7oFZWuFmmbsjtVUJYU5oaEyDQ/VQYeF8s05lpILZWSuoEf4X3o2SJ8vJmXoOMmbIJ1LZ
	LWu8zLlgqC+p/DCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6B5911348F;
	Thu,  3 Dec 2026 10:12:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /DpmEJdAEWt8DwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 10:12:39 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EDBC78D7E7; Thu, 03 Dec 2026 11:12:38 +0100 (CET)
Date: Thu, 3 Dec 2026 11:12:38 +0100
From: Jan Kara <jack@suse.cz>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Miklos Szeredi <mszeredi@redhat.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] fsnotify: use rcu_access_pointer() to test the mark
 connector pointers
Message-ID: <rasi4n5rjmaixs5othhcalsw3mpr7lhtcizwqqcxsq5jnippeq@sf63yihjfuwh>
References: <20261202181338.4162502-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261202181338.4162502-1-zhangjiayi1014@gmail.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,syzkaller.appspot.com:url,appspotmail.com:email]
X-Spam-Score: -11.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed 02-12-26 18:13:38, Jiayi Zhang wrote:
> fsnotify() skips objects without marks by testing sb_marks,
> mnt_fsnotify_marks, i_fsnotify_marks and n_fsnotify_marks for NULL
> before it takes SRCU, and fsnotify_mnt() and mnt_notify_add() do the
> same for n_fsnotify_marks. These are __rcu pointers that
> fsnotify_detach_connector_from_object() clears with
> rcu_assign_pointer() when the last mark goes away, but the tests read
> them with plain loads. KCSAN reports:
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
> without dereferencing it, for these tests.
> 
> Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
> Reported-by: syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

I've removed this from my tree again because of 0-day testing failure. The
patch is OK in principle but it requires some massaging around
mnt_notify_add() so that it compiles properly. I don't want to pull
fsnotify internals to all fs/mount.h users so I'd probably make
mnt_notify_add() just a thin inline wrapper calling __mnt_notify_add() if
we need to check the marks and put __mnt_notify_add() out of line into
fs/namespace.c.

								Honza

> ---
> The syzbot report is in syzbot's moderation queue and was not sent to
> the lists; the Closes: link shows it. kernel/auditsc.c has the same
> plain test of i_fsnotify_marks in two places; that change is sent to
> the audit maintainers separately.
> 
> syzbot has no reproducer. Tested in QEMU (2 CPUs, the syzbot config,
> kernel 8d7fe9885c62) with a test program in which threads open() and
> close() one file while other threads add and remove an inotify watch
> on it, with KCSAN switched on at run time and a report filter for the
> functions on both sides. Without the patch all 5 instances reported a
> race under this title within about 90 seconds, 4 of them this pair
> (fsnotify.c:542 against mark.c:423). The same title also covers the
> i_fsnotify_mask stores in fsnotify_detach_connector_from_object(),
> which "fsnotify: use WRITE_ONCE() when clearing the object mask on
> detach" (sent the same day) fixes; with this patch alone the instances
> stopped at that pair after 98 to 159 seconds. With both patches none
> of 5 instances reported anything in 10 minutes each.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  fs/mount.h           |    4 ++--
>  fs/notify/fsnotify.c |   12 ++++++------
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/mount.h b/fs/mount.h
> index 4d23cad..b4a019f 100644
> --- a/fs/mount.h
> +++ b/fs/mount.h
> @@ -244,8 +244,8 @@ static inline void mnt_notify_add(struct mount *m)
>  	if (!list_empty(&m->to_notify))
>  		return;
>  	/* Optimize the case where there are no watches */
> -	if ((m->mnt_ns && m->mnt_ns->n_fsnotify_marks) ||
> -	    (m->prev_ns && m->prev_ns->n_fsnotify_marks))
> +	if ((m->mnt_ns && rcu_access_pointer(m->mnt_ns->n_fsnotify_marks)) ||
> +	    (m->prev_ns && rcu_access_pointer(m->prev_ns->n_fsnotify_marks)))
>  		list_add_tail(&m->to_notify, &notify_list);
>  	else
>  		m->prev_ns = m->mnt_ns;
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
