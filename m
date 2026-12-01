Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135738;
	b=gWxHtuQtVKh0PPk9a4B4t5o49fRUJPWqOpkgMu9IPGGmvLG9nMpJmm02dgXutALYZiFd
	 GP4eQRbVh7yBTUGXGwrHgHqcD5H4+xD3kzt5FZvRi9tx4UXOXpM1OKHnpEiTzXCrOoBln
	 SCYEAcUgl1/pSelRfdPR4sEnWab8O/W4/4Qy6PijdzvqSrT3HT7qWaSmN7xuIRBdeMua4
	 IYHxNClHB8E72OD3uHtGZCMfRS2WndkYN2O1ZbdrYRjpd4b8058rZEChHLeYCqPqI3YjV
	 f4Ob48tP+C7cfesnx0nLXzzYD2hZnpVkmsZqDku6uy37xM9j5RjPUBxvIdn+8cVHXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135738;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=4kdcG0LyWYSWGgvx+xxHZshOhQSB4h+i3VucqSjEq6KAsM7YH3RZlJJcPFEFG7LiCtXX
	 XA0Z71DomrHLy6mX03UstyNmKjshGp3BEFUlDD5v1PDi6ZFdJao3HYDscGcLcO3BhMrhe
	 2G6zBr/oEO79Ti6v85N4r2NvbZ++EVYBNWlPQ9+PeXy93ZbsdVSN32Yd+ehE/gpkYdBgg
	 DMb6v+vJpm/CHZ3vrwH7LHkP2XBzJRjhgbXzrHu32zd0MO7Ge0gKhBAD8oZXzEXah2q/l
	 45h2XHlpOyIw/u/YlOyxashyxr3md4sFfmSYx1i95h54s0Hsv9RZBVSb2cAmOrgHkOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FD3606A329
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FD3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3A3E6222AE;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=spNxMleXQIF01RG3zwJxFsvqPrFC/E/1XmZWSBFGqdebdSpVNeH3zHjIBZI7nrCs16tkEf
	Bce3IolkdeG/Dkv8XnIfR7giFgsYMqrrkZFLbIB9TakCtf9iRl7GW5vij3uRubuacMQVWy
	1CHi8NwINO4MVF7YSlVtARPGGDwn2c0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=OOHZR6wRjuzvcrRtJyXJajmngl6RG1dhojCJfX9/1oj2TBzb7m1TqW71WQ05ZwXc7ZQ69R
	YJC+3S7uo5iF67AQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=spNxMleXQIF01RG3zwJxFsvqPrFC/E/1XmZWSBFGqdebdSpVNeH3zHjIBZI7nrCs16tkEf
	Bce3IolkdeG/Dkv8XnIfR7giFgsYMqrrkZFLbIB9TakCtf9iRl7GW5vij3uRubuacMQVWy
	1CHi8NwINO4MVF7YSlVtARPGGDwn2c0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=OOHZR6wRjuzvcrRtJyXJajmngl6RG1dhojCJfX9/1oj2TBzb7m1TqW71WQ05ZwXc7ZQ69R
	YJC+3S7uo5iF67AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0325113735;
	Tue,  1 Dec 2026 14:35:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ePaYNDXbDmsBVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2382F51547; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 6/8] fs: Defer reclaim of inodes requiring metadata writeback
Date: Tue,  1 Dec 2026 15:35:08 +0100
Message-ID: <20261201143522.483168-14-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1029; i=jack@suse.cz; h=from:subject; bh=rOSCBsMqusrhBKYmKGVg06c5EaRWnHXFUFTPpcBcs38=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtsvi6jGmZ0+SDnSmv4mCJMsCwPzLiKR3x/Jv 9fY7rnxvn+JATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bLwAKCRCcnaoHP2RA 2V78CACfOw+0XPrQnAGBvlgBplS8eZHTWujfjxKyKSyERP62cw+Afx3h5kXn+ceeUIx4qSr5rG/ B9Iucz3z0wSnICuKRfBEZSuFRFjB9hkePylEZ7fY0buMPwraDR5WjhAgeQ9ECv621qgFlNnxYA8 SBkZbVOoT0gTR9xeGt6AH4YJ5OZt1+fQ6pjzZesosW1LrOga7tUh04RGUj1IcLeMkNO3qKgQjCT lKhqUTT1U3HdEV/odcyppTOMtTxg644exe7T967BXM+LWFOUG7SBRgFUd9E5r2Br7gcMUj8uUM7 jxXdE9QOC3bWlXxNaiY76kEQwGwCXT0V9exYKat+7pL9dB9k
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -15.80

When we are reclaiming inodes which have I_METADATA_WRITEBACK set, we
have to callback into the filesystem to write out any dirty metadata
associated with the inode since we are going to loose track of it. This
will require IO and is problematic from memory reclaim paths. Defer
reclaim of inodes with I_METADATA_WRITEBACK set.

Reported-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index e6af38faa964..5cc36e3df2e8 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -1084,7 +1084,8 @@ long prune_icache_sb(struct super_block *sb, struct shrink_control *sc)
 				     inode_lru_isolate, &freeable);
 
 	list_for_each_entry_safe(inode, tmp, &freeable, i_lru) {
-		if (inode_state_read_once(inode) & I_DEFER_RECLAIM) {
+		if (inode_state_read_once(inode) &
+				(I_DEFER_RECLAIM | I_METADATA_WRITEBACK)) {
 			deferred++;
 			continue;
 		}
-- 
2.53.0

