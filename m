Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996655;
	b=nkzSUJfOdB5rV4Wh608c1SxmtiR/ByAj4ut4s3Ahse6c07Cdc5Fo0J3xP/zde1uN5PgH
	 UGrLTGjzVTU46Va/cXCtyNG3wu8RqpWc3f6tVxQ34GuRzD9p5SeGmDkjeAudRwgpg1dXf
	 f/k6itG8h3frMRrkKPmRMGDXeYIKfAL2G1ShP929Ii2XFNERuLsKfw/DP7MDqUUvT40ba
	 cL47bKr8axv7/ai/+xn7wZ7cbTwSuxedmlgJlmZgRJ6+wnjdENCrPRYUiRMTbfq9Xk9es
	 XhZwveIfgws9HxFqmIaKjTyhSSYIQ3T+EyIZwcGQjDO5yXE8OyJhBdu2aaCzuboHHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996655;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=pMW8kJVUfqgF6aYRGWywhvOMebcf3WW8VmKqHHRwGUU=;
	b=22SVZXfg5s88BIjqhVroLFQ7j1/lpDRhnBLekfdUbZBbYqrYJEJUA8fMYazw2Vxemjud
	 bMnLTC3/wPm3fTmKXnWmVjlHhCN2uUM74czJThgQUpciz13T8OZtikFrcWn0jHBZZPZVS
	 lPIkLRo49Y+O47J+ZDSATu5XlfK1LRlsGcoGg/pF6XzNhLf/zKaRW5N5o8POG8mBtMTqK
	 YCX8C9Un6zLDM+KLqtWv2O1XlhD//xH+FnKeevx/2Je/hGtPZRY8+qXmHK29tdFF6uIwF
	 LLcrdYg8nbEpObaORff/IaxfnM+ReHzMIvYytxz9aLOJmM45vCDYiJ85Bw6IcbkTWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vweJWUmB;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZyuuW9xZ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TmN2k8bw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6Ojf9yXy;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D279A606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 13:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D279A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vweJWUmB;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZyuuW9xZ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TmN2k8bw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6Ojf9yXy
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E7E351F790;
	Fri, 11 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796996653; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMW8kJVUfqgF6aYRGWywhvOMebcf3WW8VmKqHHRwGUU=;
	b=vweJWUmBzYRO4Bi6ocjsUZ7zFM5CDy7yAncjmYjSICDz5aK23lwf4PAXZpnrLxmBRUBtnU
	NetpyN86z/oOZwwLIUNsFCrA6E3h1BKzbZsZOvv24pLwn95P2fLo0WpPPOwZvMM4cMKf5q
	7yVZa7uvu8bJkgGLGcrOGBHIRJkE7tU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796996653;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMW8kJVUfqgF6aYRGWywhvOMebcf3WW8VmKqHHRwGUU=;
	b=ZyuuW9xZzuhV9K/YlQzhMU4+2IxXp/CwnhG4juboZGcDHKJVKxKq1ixrO8DTUCdu08eUnG
	qwrNov/gx3655UDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796996652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMW8kJVUfqgF6aYRGWywhvOMebcf3WW8VmKqHHRwGUU=;
	b=TmN2k8bwuvywc81Vmxrkhuc+Ft4eJZWT0K5A33cdSKTSBPaZiBHSRrTit47GzouUk85/Mc
	BwZv0HvmgEizLKwPof8Dgz01qjm4M1UHfUdSs7SotDG4qd+X/DM11w5zpRo4Cmhv4mKUGL
	iv5/fHorI0EfqlrELEiQNqvGXohmdCQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796996652;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMW8kJVUfqgF6aYRGWywhvOMebcf3WW8VmKqHHRwGUU=;
	b=6Ojf9yXy1cNGCl4UHiqlbZChPMMnEdh3zuUaLv7iksIY2zasS2hQiSpp8Fv+99+1rkgSA+
	io/hyw9nKDZP/WCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B406E1344D;
	Fri, 11 Dec 2026 13:44:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4YjpIyz+G2vlVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 13:44:12 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 41F22CA1E8; Fri, 11 Dec 2026 14:44:08 +0100 (CET)
Date: Fri, 11 Dec 2026 14:44:08 +0100
From: Jan Kara <jack@suse.cz>
To: =?utf-8?B?6rmA7KKF7ZiB?= <malhyuk97@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, jack@suse.cz, amir73il@gmail.com
Subject: Re: fanotify: show_fdinfo() can self-deadlock on mark_mutex via
 iput() of an evictable mark's inode
Message-ID: <5kmp3powphhqt2cvxiiowlsy4z2q3p5u4qx44sdeek5cgc7oii@fsw4g6jsfliz>
References: <CADQRuqspXHYsz-O=7-7A9H-6MTFCFDJsKGFnzf6=tKykPHVHgg@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADQRuqspXHYsz-O=7-7A9H-6MTFCFDJsKGFnzf6=tKykPHVHgg@mail.gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,suse.cz,gmail.com];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Level: 

Hi!

On Thu 10-12-26 11:56:53, 김종혁 wrote:
> An unprivileged user can hang a task forever in fanotify's fdinfo code.
> On a kernel with CONFIG_BOOTPARAM_HUNG_TASK_PANIC=y this becomes a panic.
> 
> Repro (attached fanotify_fdinfo_deadlock.c, plain uid 1000, 2 CPUs):
> 
> gcc -O2 -static -pthread fanotify_fdinfo_deadlock.c -o exp_fdinfo_deadlock
> ./exp_fdinfo_deadlock 300
> 
> On v6.12.118 (kernelCTF LTS build, 2 vCPU) both threads stopped making
> progress about 1 second after start, and khungtaskd reported:
> 
> INFO: task exp_fdinfo_dead:214 blocked for more than 122 seconds.
> task:exp_fdinfo_dead state:D stack:0 pid:214 tgid:213 ppid:211
> Call Trace:
> __schedule+0x473/0x1480
> schedule+0x20/0x70
> schedule_preempt_disabled+0xe/0x20
> __mutex_lock.constprop.0+0x314/0x5d0
> fsnotify_destroy_marks+0x93/0x1a0
> __destroy_inode+0x77/0x180
> destroy_inode+0x2a/0x70
> fanotify_show_fdinfo+0x145/0x1d0
> seq_show+0x135/0x200
> seq_read_iter+0x120/0x480
> seq_read+0x12d/0x160
> vfs_read+0xeb/0x370
> ksys_read+0x6f/0xf0
> do_syscall_64+0x58/0x120
> Kernel panic - not syncing: hung_task: blocked tasks
> 
> What happens:
> 
> show_fdinfo() takes fsnotify_group_lock() (group->mark_mutex) and walks
> group->marks_list (fs/notify/fdinfo.c:33-39 in current master). For an
> inode mark, fanotify_fdinfo() does igrab() (fdinfo.c:111) and iput()
> (fdinfo.c:119) while still holding that mutex.

Thanks for the good report (I especially enjoy it is relatively concise but
contains all the necessary details). This indeed looks like a bug.

> If that iput() drops the last reference, we go iput_final() -> evict()
> -> destroy_inode() -> __destroy_inode() -> fsnotify_inode_delete() ->
> fsnotify_destroy_marks(), which calls fsnotify_destroy_mark(mark,
> mark->group) for the marks still attached. That takes
> fsnotify_group_lock() on the same group, so the reader blocks on a
> mutex it already owns.
> 
> Two things make the last iput land in the reader:
> 
> - FAN_MARK_EVICTABLE sets FSNOTIFY_MARK_FLAG_NO_IREF, so the connector
> does not pin the inode. There is no capability check for it, and an
> unprivileged group only needs FAN_REPORT_FID.
> - A pipe inode has i_nlink == 1, so dentry_unlink_inode() does not
> destroy the marks before iput, and pipefs evicts on the last iput.
> Pipes pass the FID checks (weak fsid is accepted for inode marks,
> exportfs_can_encode_fid(NULL) is true).
> 
> The repro has one thread reading /proc/self/fdinfo/<fanotify fd> in a
> loop and another doing pipe() + fanotify_mark(FAN_MARK_ADD |
> FAN_MARK_EVICTABLE, FAN_MODIFY, p[0]) + close() on both ends. When the
> closes happen between the reader's igrab() and iput(), the reader does
> the final iput and deadlocks. The marking thread then also blocks on
> the same mutex in fanotify_mark().

I think the real problem here is in dentry_unlink_inode(),
inode_notify_dead() in particular. Because when the pipe inode has no
dentry pointing to it (it is closed), there's no way to get to the inode
anymore. If there are any standard fsnotify marks (holding inode ref)
attached to such inode, the inode will be leaked until the marks are
removed. I think setting i_nlink to 0 for pipe inodes would make sense (and
would fix these issues) but in this moment I'm not 100% sure whether there
won't be some unexpected side effects. I'll have to investigate... If this
won't work for some reason, I'll have to think more but so far I'm
convinced the right fix is to make dentry_unlink_inode() drop fsnotify
marks on the last close of the pipe inode.

								Honza


> inotify is not affected since its marks always hold an iref. A regular
> tmpfs file is not affected because the unlink path destroys the marks
> first.
> 
> The code is the same in v6.12.118 and current master (torvalds HEAD
> 15e8f9651c20, 2026-12-10). git log of fs/notify/fdinfo.c since 2023
> only has the encode_fid/s_umount and i_ino changes. I could not find
> an existing report.
> 
> A possible fix is to not iput() under mark_mutex, for example by
> collecting the grabbed inodes and dropping them after
> fsnotify_group_unlock(), or by skipping igrab() for marks that do not
> hold an iref. I have not written a patch yet; I am happy to test one.

> 
> Reported-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
> 
> Thanks,
> JongHyuk Kim(MalHyuk)

> // fanotify fdinfo self-deadlock repro: iput() under group->mark_mutex on an evictable pipe mark
> #define _GNU_SOURCE
> #include <fcntl.h>
> #include <pthread.h>
> #include <sched.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/fanotify.h>
> #include <time.h>
> #include <unistd.h>
> 
> #ifndef FAN_MARK_EVICTABLE
> #define FAN_MARK_EVICTABLE 0x00000200
> #endif
> 
> static int fan;
> static volatile unsigned long nread, nmark, nerr;
> 
> static void pin(int cpu) {
> 	cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
> 	sched_setaffinity(0, sizeof(s), &s);
> }
> 
> static void *reader(void *a) {
> 	char path[64], buf[65536];
> 	pin(0);
> 	snprintf(path, sizeof(path), "/proc/self/fdinfo/%d", fan);
> 	int fd = open(path, O_RDONLY);
> 	if (fd < 0) { perror("fdinfo"); exit(1); }
> 	for (;;) {
> 		lseek(fd, 0, SEEK_SET);
> 		while (read(fd, buf, sizeof(buf)) > 0) ;
> 		nread++;
> 	}
> 	return a;
> }
> 
> static void *marker(void *a) {
> 	int p[2];
> 	pin(1);
> 	for (;;) {
> 		if (pipe(p)) { nerr++; continue; }
> 		if (fanotify_mark(fan, FAN_MARK_ADD | FAN_MARK_EVICTABLE, FAN_MODIFY, p[0], NULL))
> 			nerr++;
> 		close(p[0]);
> 		close(p[1]);
> 		nmark++;
> 	}
> 	return a;
> }
> 
> int main(int argc, char **argv) {
> 	int secs = argc > 1 ? atoi(argv[1]) : 120;
> 	pthread_t t1, t2;
> 	setvbuf(stdout, NULL, _IONBF, 0);
> 	fan = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);
> 	if (fan < 0) { perror("fanotify_init"); return 1; }
> 	int p[2];
> 	pipe(p);
> 	if (fanotify_mark(fan, FAN_MARK_ADD | FAN_MARK_EVICTABLE, FAN_MODIFY, p[0], NULL)) { perror("fanotify_mark"); return 1; }
> 	close(p[0]); close(p[1]);
> 	printf("uid=%d fan=%d mark ok\n", getuid(), fan);
> 	pthread_create(&t1, NULL, reader, NULL);
> 	pthread_create(&t2, NULL, marker, NULL);
> 	unsigned long lr = 0, lm = 0; int still = 0;
> 	for (int i = 0; i < secs; i++) {
> 		sleep(1);
> 		printf("t=%d read=%lu mark=%lu err=%lu\n", i, nread, nmark, nerr);
> 		if (nread == lr && nmark == lm) {
> 			if (++still == 5) printf("STUCK: reader and marker made no progress for 5s\n");
> 		} else still = 0;
> 		lr = nread; lm = nmark;
> 	}
> 	printf("END still=%d\n", still);
> 	_exit(0);
> }

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
