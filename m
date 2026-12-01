Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135737;
	b=uQgm766qF/sF/k9RR3MIwoIEFpcZs7/Um1MoCiPOXmvp05W03oBh1CxllENd7ogwnONy
	 i4Eq7TarKtBEh0yFmwG8FkLRVtOg/8drPYBSAWi7SZqhu9SRbXwO3nFfeL1sj4Xdek8cw
	 LhPxJG2bBdWb6OheCjiMJsKmV+BMkCmoo6JGMexScG5XXyzmmnqOyaNkuvEKz9XvxiLtC
	 ltxdJAUdO00Zh2lhbfLz0fYzmOzHe0AlCPxlwIyITjfdluT10REaat/xod+5UcPkJfvmb
	 jYdyeYVn0N8OtZZrNMhREGVkJFBjMyMMTDqr0nZ/QrWHhxW3c4T9/6AA6KCFM/adV4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135737;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=b25Eh7M/LIJ3If/gorh7MmV08sjJQbw535Pwa5Z0VcYe3BkLlZLXbkH/RnUTOEKXmnsr
	 y2KjVsT4Xt5yMlJ+QfpE0o/dhPPmACRXqYDzoRq43CdRw28bY2EKFigi3XvITQYn3qmMh
	 Ea+wn5287EuMNvDJ6u27M3gmaqSee/+213g/jaZJb6AIvAdMnAJYvekkuBk4xCSuZslFg
	 iyqcgc3xpblR+mMHW7Is6D2aQV9BoZDOT264lUqlW2TqTo2u5J/Lp0kVM/uMBkwIuP8qz
	 s4OzgaXSHJ6n6+egr0BaAHdMAJ87RXURuCayz7yG+Sl68C2lTY3GvRH6uAy1x0dPX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE32C606A33B
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE32C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 27A1D222AD;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=cprQy9So2A3Iqf1oFRCBwLHgmQlvAyhttW9Ds0pAWSGFMDPyHXtdgXRBd4TnHqLlkKg87u
	Ldb2cftPawOMHpS7cuTp4TSTY8lVnV9ChnpbsL3jk6eJLtBVcUAhj1zSpM4melx595yq7f
	rs2VxKYTJVGQWVGZgjI0SaMvjs4ricQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=G3WNp2oHKL9lrkzp4fJqKdPDXIW2NNT8vIFT6fKv7vT/Fqm3lFgF9V44DglTGDuhPBpcjD
	/TaYVGLpkSRpE6Aw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=cprQy9So2A3Iqf1oFRCBwLHgmQlvAyhttW9Ds0pAWSGFMDPyHXtdgXRBd4TnHqLlkKg87u
	Ldb2cftPawOMHpS7cuTp4TSTY8lVnV9ChnpbsL3jk6eJLtBVcUAhj1zSpM4melx595yq7f
	rs2VxKYTJVGQWVGZgjI0SaMvjs4ricQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=G3WNp2oHKL9lrkzp4fJqKdPDXIW2NNT8vIFT6fKv7vT/Fqm3lFgF9V44DglTGDuhPBpcjD
	/TaYVGLpkSRpE6Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5F6A136E7;
	Tue,  1 Dec 2026 14:35:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2hiNLTXbDmv9VAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1D6CC51545; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 5/8] fs: Defer reclaim of unlinked inodes
Date: Tue,  1 Dec 2026 15:35:07 +0100
Message-ID: <20261201143522.483168-13-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1687; i=jack@suse.cz; h=from:subject; bh=M1QJmdQ2z5tKLcy8gX51kXMe7jJRwVOjaKMqP43STeg=; b=kA0DAAgBnJ2qBz9kQNkByyZiAGsO2y6h+BMmMOqLgP2kyr7dUNgeoAPEDzg7bXeKLHbCLQSeY IkBMwQAAQgAHRYhBKtZ0SvWnjKKtVUoHJydqgc/ZEDZBQJrDtsuAAoJEJydqgc/ZEDZ12UH/3AL AJDksdNSWLODXEtTRFLMQy9CrweAtq/yz0O7VeFDXGnvGOQebYDiildPEl1FkSMDsGzTXB3IkKI WeDYPB2NeM7PjSzkWhQKC2VMW+SshRTkcB3um11Ty29O2ADubFCR24PJRk/sKzSceJmiAfwICur MDtVu/a99v0X9OAoW/Megnv9iQRQyAqAYb1aasEHL7IidT05qHSTmHJ4SkAvA+c85TvIO09b15y 9vgDlLC4itxVnrVGlgqCbRK72blKwnXDMw01+77bgc05GMyIWpHcM0fPvONUnYPdg9vfIrxvHJN AlyFQxDqXItT30PBT0+S68SaYnyqHjw6v146WwM=
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.983];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Score: -15.80
X-Spam-Level: 
X-Spam-Flag: NO

Sometimes it can happen that reclaim of some slab object drops the last
reference of an inode that is already unlinked. The frequently reported
case of this is a reclaim of overlayfs inode dropping the last reference
of an inode on upper filesystem. Because the inode is unlinked, evict()
will delete it which generally requires writing to the filesystem and
memory allocations - not good from kswapd or even direct reclaim. Defer
inode reclaim of unlinked inodes to a workqueue when the last inode
reference is dropped from a reclaim path.

Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/inode.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/inode.c b/fs/inode.c
index 5713e18229e0..e6af38faa964 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -2240,6 +2240,23 @@ static void iput_final(struct inode *inode)
 	inode_lru_list_del(inode);
 	spin_unlock(&inode->i_lock);
 
+	/*
+	 * Are we going to delete this inode while in reclaim path? Likely
+	 * reclaim of some object (e.g. overlayfs inode) ended up dropping the
+	 * last reference to an already deleted inode. Offload the eviction as
+	 * it's likely to require memory allocations and block on IO. Since
+	 * this eviction was triggered by a reclaim of unrelated object, the
+	 * inode is already outliving the operation that originally deleted it
+	 * (unlink, file close...). A slightly longer delay thus should not be
+	 * observable by userspace.
+	 */
+	if (current->flags & PF_MEMALLOC && !inode->i_nlink) {
+		LIST_HEAD(defer);
+
+		list_add(&inode->i_lru, &defer);
+		queue_deferred_reclaim(sb, 1, &defer);
+		return;
+	}
 	evict(inode);
 }
 
-- 
2.53.0

