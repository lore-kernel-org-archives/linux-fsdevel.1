Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868392;
	b=k+q92q3prHppRwD+2Uvt3o49iy5pc+TX2Txe7J25sJTnOMURiVE1XGQIUhiigvfH3Q5H
	 LVBzCs6OU87WFqdoc7SU7xvj1uxH0zcfdcSoI7KEqdFSSaIze00s9yIj8kEa3UwbXKgLI
	 Gdl1Ca44s0OYF++8km/y5MR2egqcM/EjWxGC6d5PLQAM5pz/QWYenskV7yMe0EghL1Vi4
	 IqckuYzLTGxd8QlVKZw941TZmm81isRJB6SApzNMBHVT73isl1cRer5dd02gWhpwadXZJ
	 9DhrPVwgEH0dYYXVl0OVBHptbNUpm8yR7ylbOId0Jsj9eCdV1oaFA09GAVnDIaPluMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868392;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=FDF0vpHmAAT3wZsTJomyWJU9nOUdkC+CW7Eoz0mbjcI=;
	b=CSTWOdRV+kJZ6kCtt6uBqyZhdrZ4hNDX96GAwM3tQZfp6hoc205tMPLpySnEbI9aeCp8
	 Rs2yraWQIqi39yvkVCidoisDNqOoxMlhZg6uXNbh9g14dzMb/NJE/hkWy7giHvBv7bdDk
	 XhGi7REMtrLyzJ8nFSFy/Je23krqgJ0MIxIJSat94CvuEVkwZ8zCxDfoG/qX6PvKTp1it
	 rQfAUaDNmT9tOhqBeqenugcFusIafdOzkYq3ZfGiR0AX2esaVu81t/7Z4tzxd8dRyKSo6
	 PFOkdWB3nBgNlevV1Nz1S653Wt/qYZxSBibBh/LrYH5UAhDNY7+fs+88qsk/xc9U7fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zmyfYfDl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sbYCfvdR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zmyfYfDl;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sbYCfvdR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29433606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29433606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zmyfYfDl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sbYCfvdR;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zmyfYfDl;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sbYCfvdR
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6A57222142;
	Mon, 21 Dec 2026 15:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797868386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=FDF0vpHmAAT3wZsTJomyWJU9nOUdkC+CW7Eoz0mbjcI=;
	b=zmyfYfDl++3HwBZEsYyy+TNrxZP0BpWyOKsz16FByp2EnlvgM1JpelzIQZr3+OCOVuexCI
	Mb7UosxsMXYjQB9BPxq5thcrNPKkfMmPvwhejmTTc5w7fK9B32TjDQUK2/L8GbRTWe44Sf
	oWlIerO8i37o04c4g0Prwa1iYmPPCcU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797868386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=FDF0vpHmAAT3wZsTJomyWJU9nOUdkC+CW7Eoz0mbjcI=;
	b=sbYCfvdRUtFK8iNrI2M+G82F16/az3efj1kyHbJH0ikUgW5iq17OzLA8FPWlEw60nWl4bE
	Mrh6F2bBugA5E7Dg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797868386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=FDF0vpHmAAT3wZsTJomyWJU9nOUdkC+CW7Eoz0mbjcI=;
	b=zmyfYfDl++3HwBZEsYyy+TNrxZP0BpWyOKsz16FByp2EnlvgM1JpelzIQZr3+OCOVuexCI
	Mb7UosxsMXYjQB9BPxq5thcrNPKkfMmPvwhejmTTc5w7fK9B32TjDQUK2/L8GbRTWe44Sf
	oWlIerO8i37o04c4g0Prwa1iYmPPCcU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797868386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=FDF0vpHmAAT3wZsTJomyWJU9nOUdkC+CW7Eoz0mbjcI=;
	b=sbYCfvdRUtFK8iNrI2M+G82F16/az3efj1kyHbJH0ikUgW5iq17OzLA8FPWlEw60nWl4bE
	Mrh6F2bBugA5E7Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E24D134B1;
	Mon, 21 Dec 2026 15:53:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GM95HV9LKWs+YQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:53:03 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 13BF219265B; Mon, 21 Dec 2026 16:52:55 +0100 (CET)
Date: Mon, 21 Dec 2026 16:52:55 +0100
From: Jan Kara <jack@suse.cz>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org
Subject: [GIT PULL] fsnotify fixes and improvements for 7.5-rc1
Message-ID: <lbghfisc23qz7kkjqg54kwcn3xlv662ewqx3agyicwmswghert@s52qryinbhkz>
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
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

  Hello Linus,

  could you please pull from

git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fsnotify_for_v7.5-rc1

to get:
  * Conversion if inotify & fanotify fd reading to .read_iter + .write_iter
    to improve io_uring compatibility
  * Fix races with lockless reads of fsnotify masks
  * Other minor fsnotify fixes

Top of the tree is c65a8555cad0. The full shortlog is:

Jens Axboe (2):
      inotify: convert read to read_iter
      fanotify: convert read and write to iter based ops

Jiayi Zhang (1):
      fsnotify: use rcu_access_pointer() to test the mark connector pointers

Junyoung Jang (2):
      inotify: copy full qstr length for event names
      fanotify: copy full qstr length for copied event names

Seiji Nishikawa (3):
      inotify: do not expose a zero mask while replacing a watch
      fsnotify: clear the ignore mask under mark->lock
      fsnotify: annotate lockless accesses to mark masks and flags

The diffstat is

 fs/mount.h                           |   9 +-
 fs/namespace.c                       |  10 ++
 fs/notify/dnotify/dnotify.c          |   2 +-
 fs/notify/fanotify/fanotify.c        |  12 ++-
 fs/notify/fanotify/fanotify.h        |  19 +++-
 fs/notify/fanotify/fanotify_user.c   | 173 ++++++++++++++++-------------------
 fs/notify/fdinfo.c                   |  10 +-
 fs/notify/fsnotify.c                 |  36 +++++---
 fs/notify/inotify/inotify.h          |   7 +-
 fs/notify/inotify/inotify_fsnotify.c |   8 +-
 fs/notify/inotify/inotify_user.c     |  68 ++++++++------
 fs/notify/mark.c                     |  32 ++++---
 include/linux/fsnotify_backend.h     |  17 ++--
 13 files changed, 220 insertions(+), 183 deletions(-)

							Thanks
								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
