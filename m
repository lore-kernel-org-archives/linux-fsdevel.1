Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210578;
	b=rXUSBZkvkahBvksq5StG4RIy2bD0KiZ05kESB2ozNWvwLPbAHlrb7em/+6kZ/r0vwyzp
	 mglGJQ5LLoj9+AMnGkFvZN+gFuY1X+v5Pp69wky2SH45cRJP0yMriTn2xG5RpzBw6ppqV
	 Xzeb/J09ar5nNkdMf2j+2UY53YzwZcuC9bM93aJ2EmAuCsQV89MWjF9nkfUAwj+mrPlEc
	 Ll09UEbEGFxAQYTpWstmnVcWPsKSOsvl49bS7D9khqxTWTnaF6BCadT8ywO6a5gUO62gN
	 0qW7uL5YFlqZWf8kAbDBw4ANAsqjCEw4/D9F/ivZenohOeAXEX+rOUZE4DhiRxzzmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210578;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=f0dr9aRyXtS+50+JxYIbg7AlLHwGtOVurrESIfnKIDE=;
	b=gyrxRZ1lpCu7kdoIuv+zVAGAblTdvk1VvLNvMtKRAfDOelFp2k+XOh2z5fLQ5E8yry6+
	 r+KqPIv7Pz/p+iNrF/dNtg4RZqURQsJD+/4s9a+MxdMRxjzWCAv7xtpt2fLJdOGAkalQB
	 2Hg1lO4ph/yorTWLxIPABx09nEFvNa4JcSTvwx16Mtm6Y7B1tNAxALZKIMh+FcYc7kiK+
	 fPK33n1cq/aGfG0lYMozw1XBnS9MX4sFyd1QkAkUyhWFdqsiR4MygpWYjsLTMLNYl1kuW
	 b6MzrwL/ngt5wzJMIHE92eCaMH4ZvaDUVjNDWscgNMU8Lj2vL4lOj4O0RiU6ww22o9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=LLgz8Go+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Md+SMLTn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FFbsE77C;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6EmWjvPg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAD9606A31A;
	Wed,  2 Dec 2026 11:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=LLgz8Go+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Md+SMLTn;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FFbsE77C;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6EmWjvPg
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0D0181F7A5;
	Wed,  2 Dec 2026 11:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796210576; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f0dr9aRyXtS+50+JxYIbg7AlLHwGtOVurrESIfnKIDE=;
	b=LLgz8Go+NvOUAksY1BPvVN4tU2HcZFiiBNkZefWnLiCo7QinUtk5/uh8u8j9jnZd/Fipn+
	TXv6Sho2ssoIgQ+9iRqbto3Of4dByJAszbC/+fmWwQ/ZG7Mfo327pfLttuYqQb/PUhLNBw
	rniQaj8e5Dd/EZBEasVkHnvw90bOZDw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796210576;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f0dr9aRyXtS+50+JxYIbg7AlLHwGtOVurrESIfnKIDE=;
	b=Md+SMLTntkmPSNjaP2OhIJgHto2KuT7CCe5uUcCMF9+YYY1XmncIPPssRO/N9fKZtNf3Hv
	7MCjTH4SotYSM3Bg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796210575; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f0dr9aRyXtS+50+JxYIbg7AlLHwGtOVurrESIfnKIDE=;
	b=FFbsE77CQjWHrUKrzPSijv7xTGBKp0MKkFYfUM80p3znRCEy5F7NnN2QYyglxdR8uTSCBp
	3A+ilOZ7RwOjtyniIJqOm34UxdTSvy4apUVw0iQb55JQ2Hp7qig6aZ+8ooJJqmJdDqeWPW
	o3NwGD8aZWR3O6FfHzfQ/TlAJjl4lGs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796210575;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f0dr9aRyXtS+50+JxYIbg7AlLHwGtOVurrESIfnKIDE=;
	b=6EmWjvPgCz20LEgWNeMPe4u/0W7aRaxJwcjMwzxTkFlpIImIIuQG/a7zu9p5kX+AGaDXzf
	RFrgNbknBa+1MMAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A87B11352B;
	Wed,  2 Dec 2026 11:22:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id u9UXG47/D2vcIgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 11:22:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 08E318D356; Wed, 02 Dec 2026 12:22:54 +0100 (CET)
Date: Wed, 2 Dec 2026 12:22:53 +0100
From: Jan Kara <jack@suse.cz>
To: Jan Harkes <jaharkes@cs.cmu.edu>
Cc: Konstantin Adzer <info@massivetech.ru>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Eric Van Hensbergen <ericvh@kernel.org>, 
	Latchesar Ionkov <lucho@ionkov.net>, Dominique Martinet <asmadeus@codewreck.org>, 
	Christian Schoenebeck <linux_oss@crudebyte.com>, David Sterba <dsterba@suse.com>, 
	David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	Luis de Bethencourt <luisbg@kernel.org>, Salah Triki <salah.triki@gmail.com>, 
	Chris Mason <mason@kernel.org>, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Nicolas Pitre <nico@fluxnic.net>, Tyler Hicks <code@tyhicks.com>, 
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>, 
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>, 
	Hongbo Li <hongbohbli@tencent.com>, Chunhai Guo <guochunhai@vivo.com>, Jan Kara <jack@suse.cz>, 
	Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, 
	Baokun Li <libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Andreas Gruenbacher <agruenba@redhat.com>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>, 
	David Woodhouse <dwmw2@infradead.org>, Dave Kleikamp <shaggy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, 
	Mike Marshall <hubcap@omnibond.com>, Martin Brandenburg <martin@omnibond.com>, 
	Amir Goldstein <amir73il@gmail.com>, Anders Larsen <al@alarsen.net>, 
	Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Phillip Lougher <phillip@squashfs.org.uk>, 
	Zhihao Cheng <chengzhihao1@huawei.com>, Jori Koolstra <jkoolstra@xs4all.nl>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, 
	Johannes Thumshirn <jth@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs: return ERR_PTR() from iget_locked() and friends
Message-ID: <iftwbif5e7amo7b5cse6itn5nehy5wgll5hyhegtks3gvysqg2@it2thueomx4i>
References: <cover.1796132090.git.info@massivetech.ru>
 <20261201160025.lhxmopbtoo25pjil@cs.cmu.edu>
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
In-Reply-To: <20261201160025.lhxmopbtoo25pjil@cs.cmu.edu>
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
	FREEMAIL_ENVRCPT(0.00)[xs4all.nl];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[massivetech.ru,zeniv.linux.org.uk,kernel.org,lwn.net,linuxfoundation.org,infradead.org,intel.com,ionkov.net,codewreck.org,crudebyte.com,suse.com,redhat.com,auristor.com,gmail.com,clyso.com,dubeyko.com,fluxnic.net,tyhicks.com,163.com,google.com,tencent.com,vivo.com,suse.cz,mit.edu,dilger.ca,linux.alibaba.com,linux.ibm.com,huawei.com,szeredi.hu,physik.fu-berlin.de,nod.at,cambridgegreys.com,sipsolutions.net,artax.karlin.mff.cuni.cz,paragon-software.com,fasheh.com,evilplan.org,omnibond.com,alarsen.net,manguebit.org,microsoft.com,talpey.com,squashfs.org.uk,xs4all.nl,wdc.com,cmpxchg.org,vger.kernel.org];
	R_RATELIMIT(0.00)[to_ip_from(RLzt4hq9gcka5b6gad13h5baos)];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[83];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30

On Tue 01-12-26 11:09:17, Jan Harkes wrote:
> On Tue, Dec 01, 2026 at 04:34:50PM +0300, Konstantin Adzer wrote:
> > iget_locked(), iget5_locked(), iget5_locked_rcu() and inode_insert5()
> > return NULL for a failed allocation and also for an inode under
> > creation, which find_inode() and find_inode_fast() report as -ESTALE.
> > Callers read NULL as -ENOMEM. As reported in [1], open_by_handle_at() on
> > ext4 then fails with ENOMEM, and nfsd returns a jukebox/DELAY error, for
> > the handle of a deleted inode whose number is being reused. Following
> > the discussion in [2], this series makes the helpers return ERR_PTR().
> > 
> > Patches 1 and 2 make fuse_iget() and hfs_iget() return ERR_PTR(), so
> > that patch 3 can convert the four helpers and all their callers at once.
> 
> (I had to remove a bunch of addresses from the CC list because Google
> was not allowing me to send my response to 'too many recipients'. sorry
> to anyone who got excluded)
> 
> I don't like this change because this is an API used by external file
> system modules and they are expecting a NULL instead of an ERR_PTR.

If you mean out-of-tree kernel modules, yes, they'd be broken by this
change but they can update their code and this is the standard burden of
keeping some kernel module code out-of-tree and we aren't going to tolerate
problems in the kernel just to make life easier for out-of-tree modules...

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
