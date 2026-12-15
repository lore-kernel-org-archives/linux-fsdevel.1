Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352333;
	b=H7Tdg8L1HOFfqcf0MFG9/EwhVP36iZFU4z6dws5GAmSJmA806qhY+tyR3v1WaZ8xn13h
	 BaNrP4S3/7yLwDBbd3iy2wzJ8Ja+1rPbXjZNN5uN0BRz9s/RrkPtNNiyIqsU0Evnrdaav
	 Rd8jJ8lkqFWYOsOWeCQKMxzgTEfszXu/YQEWhZ8PkvV4kjkh9zy2HqJysajh5fF8dwfuD
	 5/jK+ZXXo43KkA8YXz5SAwemhqSxOickZ2C4iQ1iXn+GGgRri5XGkseG1KfzNbFG710Le
	 nzvohbmRAk0CmPngdDGAJ8UGeqdSktxuEl0uGarc3yLYeCW0pUChM2jqKa0y3uX6WDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352333;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=uFRs/Ubtk3RXIKMvMMeImsnzeYyuoGCJZ3RfTMV4O4s=;
	b=Gu3y/qlsiuEYTg8Q+5kRQauo4VGQBhJ7/dlTLGxvVJWiNUgVkGxMyEfYJSXRx5QXvDBs
	 P3VXNXMYDoU9DS0529Sxaerz9Tkh+RAeUX1apoAL5E6NLRz9vftj1VOi7RInMzg653kDJ
	 r0dSE10+p3hXCEVl0/1SL9dD0rC0MhU/s4XU0Nhbs5ykn/oNpLtp05nTR6+1hHaoI/63y
	 vIJ2kiJGku+ouaR5Cs50veM9deeoxclS8EXJLdQuhva8AU1vFHyJxdluatnMkcoDZYJwq
	 TQj5iVE202X08lbPYSsJLXq5aVJzeHWZLSRKXaL2WCMS9yXIFfZ/JpSZeHPGEcTuj9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PZg4Y7PR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YP5NliY;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PZg4Y7PR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YP5NliY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0E9606A31D;
	Tue, 15 Dec 2026 16:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PZg4Y7PR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YP5NliY;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PZg4Y7PR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YP5NliY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A2EA7226FB;
	Tue, 15 Dec 2026 16:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797352329; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFRs/Ubtk3RXIKMvMMeImsnzeYyuoGCJZ3RfTMV4O4s=;
	b=PZg4Y7PRsnrbCVDSthDaRM4bN20Vb2PDYNM2J2gM0bHFKeoG7FJ3AOsvPQw2yKSXu+iek/
	HWIx8eSnG62vLG1iSVLXop2Jt0nQHxRlEN7WSrWxmysUiSTNQs7/rpW6mvhV60qYPTD3N0
	ef++pvdgCIuFfDBYM+e44mLOjxJYLGI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797352329;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFRs/Ubtk3RXIKMvMMeImsnzeYyuoGCJZ3RfTMV4O4s=;
	b=6YP5NliYjyR51qE5XRSyiUAmBb8VlZGvOe71756cgqr1pW+EMb5/uowSMEeA3BBsWTUPrI
	XXu66lp2InqFKMBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797352329; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFRs/Ubtk3RXIKMvMMeImsnzeYyuoGCJZ3RfTMV4O4s=;
	b=PZg4Y7PRsnrbCVDSthDaRM4bN20Vb2PDYNM2J2gM0bHFKeoG7FJ3AOsvPQw2yKSXu+iek/
	HWIx8eSnG62vLG1iSVLXop2Jt0nQHxRlEN7WSrWxmysUiSTNQs7/rpW6mvhV60qYPTD3N0
	ef++pvdgCIuFfDBYM+e44mLOjxJYLGI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797352329;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uFRs/Ubtk3RXIKMvMMeImsnzeYyuoGCJZ3RfTMV4O4s=;
	b=6YP5NliYjyR51qE5XRSyiUAmBb8VlZGvOe71756cgqr1pW+EMb5/uowSMEeA3BBsWTUPrI
	XXu66lp2InqFKMBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3585713408;
	Tue, 15 Dec 2026 16:32:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gS5hCodrIWuoDgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 16:32:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C93E611EA6E; Tue, 15 Dec 2026 17:32:06 +0100 (CET)
Date: Tue, 15 Dec 2026 17:32:06 +0100
From: Jan Kara <jack@suse.cz>
To: Seiji Nishikawa <snishika@redhat.com>
Cc: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fsnotify: fix races on mark mask, flags and
 ignore mask
Message-ID: <b5g3nervh4mdymf5vbxda5xsmgruyaui4erz2hf7mwkqyhxcps@k3rkbohjeov3>
References: <20261206080650.1945355-1-snishika@redhat.com>
 <20261215035200.4040678-1-snishika@redhat.com>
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
In-Reply-To: <20261215035200.4040678-1-snishika@redhat.com>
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
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,gmail.com,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

Hello,

On Tue 15-12-26 12:52:00, Seiji Nishikawa wrote:
> This is a gentle reminder for this patch series.
> 
> Besides the inotify replace case, it covers the ignore mask clear in
> send_to_group() and the lockless accesses to mark->mask, mark->flags and
> mark->ignore_mask in fsnotify, dnotify, inotify and fanotify.

Thanks. The patches look good to me, I've just trimmed changelog of the
first one a bit to me more manageable. They are now in my tree.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
