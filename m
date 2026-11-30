Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112922;
	b=ynvi7Tbj0lub0fNyVCwK7FQsgSKZ+WFZ7ktwDxIOy+T+4lezJi971tzmLhWPBPrUUVuv
	 cYgt0ZOzqoF3qEVoFNZNf9FUg3ro9v+h/Kj893+qbHs3rJR2pisyLpcbKoXcpRyyBFBlY
	 1hvEd1i6Fnmiz1DJHFNQ0uvW+mg00yQpxoF3C+bbPsecoVLB97lCKwy4ayVpc76pHH87C
	 4FLZK7yaVBIKtILX2pKGdPck4Uc7ZRGNZ5W6Z86nGacPzhzogkwyjU2BUsZRqBgFfKJmB
	 1m8E+0mKyroEyqt8sqf/3FR++5UXj2oyky792eNZQMlMb4rqbW5JEwhf6McBVFRJm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112922;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=Icxoq3ulvYCEMe5Fssni7wPWyxlX6rnPILrbV3R/VTc=;
	b=qf+7wKuMquF++jCcUdONynm3QNIhwseGXWAOiKhElScmXWfV7qwzndchLbGNr6lEo3vm
	 qRadhezTaWVH/o4d0XCWrliFxsX69mZSRtcaedVVYHYoX2Cj8MGfxCBFzYVMAP0XwMoZw
	 T4bpogIpYYYT2hUj1O1Scda5rhq9o41yU+G5dwlpUrKnMWMjK684sOs1TmbxdLB6lht+D
	 fNpY2IIo+fZHx7F4RpxOEx6FGvnaLUQGNb01wMsIeC53RSNeUKRp4aOKHs/EAWpT7lKn1
	 HdndNHOyI1ZaUrcWV2MVo2I0oY03024pv+aI4YGhbXDgFKBx6YFvfRIWsw8IklU4HRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="16Y/DVAI";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=73BIEfOK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="16Y/DVAI";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=73BIEfOK;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D687606A325;
	Tue,  1 Dec 2026 08:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D687606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=16Y/DVAI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=73BIEfOK;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=16Y/DVAI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=73BIEfOK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0CD011FB56;
	Tue,  1 Dec 2026 08:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112919; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Icxoq3ulvYCEMe5Fssni7wPWyxlX6rnPILrbV3R/VTc=;
	b=16Y/DVAIVAoa+UUvrLbqu1Omd9rt1ew6ZFCQsYXarHqvYV8YnPBNIhbQIuKfCfvKOu+3k2
	KXIOq+pDv03rt1+TNsn09iIOp00kHF+Xo3EMq95tBn9MJVDAVBPzdj1WgmyTxi4kk7CTPS
	uBGdVGsvOR3ozBrkIDqWwxbqs/mpMHE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112919;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Icxoq3ulvYCEMe5Fssni7wPWyxlX6rnPILrbV3R/VTc=;
	b=73BIEfOKcT8RmKCJW/dvbny/ZCO/gjUP3d9FPdiKy/n2BB7tENgGOTyCJt2/MVP8Vz8KOd
	pW7zLi5O8SmUHPDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796112919; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Icxoq3ulvYCEMe5Fssni7wPWyxlX6rnPILrbV3R/VTc=;
	b=16Y/DVAIVAoa+UUvrLbqu1Omd9rt1ew6ZFCQsYXarHqvYV8YnPBNIhbQIuKfCfvKOu+3k2
	KXIOq+pDv03rt1+TNsn09iIOp00kHF+Xo3EMq95tBn9MJVDAVBPzdj1WgmyTxi4kk7CTPS
	uBGdVGsvOR3ozBrkIDqWwxbqs/mpMHE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796112919;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Icxoq3ulvYCEMe5Fssni7wPWyxlX6rnPILrbV3R/VTc=;
	b=73BIEfOKcT8RmKCJW/dvbny/ZCO/gjUP3d9FPdiKy/n2BB7tENgGOTyCJt2/MVP8Vz8KOd
	pW7zLi5O8SmUHPDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5BE8013505;
	Tue,  1 Dec 2026 08:15:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3J47BhaCDmtxRAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 08:15:18 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DD818513AE; Mon, 30 Nov 2026 17:22:23 +0100 (CET)
Date: Mon, 30 Nov 2026 17:22:23 +0100
From: Jan Kara <jack@suse.cz>
To: Forest Huang <foresthuang3@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs: report metadata writeback errors on later fsync
Message-ID: <uzqbwui2isvgk5z46nsxa2hwwqtabd4xp44jq5d4jzhmqdg2xa@7egaft6h4e7q>
References: <CA+_=DuRN7a5WjfXn68wqSp7fmjboaXPs+ozo45-jCDrs9fi1wQ@mail.gmail.com>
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
In-Reply-To: <CA+_=DuRN7a5WjfXn68wqSp7fmjboaXPs+ozo45-jCDrs9fi1wQ@mail.gmail.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80

On Mon 30-11-26 15:59:13, Forest Huang wrote:
> Hello,
> 
> __writeback_single_inode() clears I_METADATA_WRITEBACK before calling
> ->sync_inode_metadata(), and does not restore it when the callback
> fails.  The inode's I_DIRTY bits were already cleared in the same
> writeback pass.  For ext2, the failed inode-table buffer has also lost
> its dirty bit before the write is submitted.  A later fsync() on an
> independently opened file descriptor therefore sees no dirty state, no
> I_METADATA_WRITEBACK and no file-mapping error, and returns success
> even though the metadata change (fchmod) was never persisted.  A
> subsequent clean unmount and remount shows the old mode.

Please no debugging details in the changelog. It should be concise
description of the change, intentions, and real world impact. For a change
like this, one paragraph should be enough.

> The PoC uses QEMU's blkdebug driver to fail the first write_aio to the
> inode-table sector of an ext2 or no-journal ext4 image.  It compares
> the first and second fsync on the same fd, an fsync on an independent
> pre-opened fd, syncfs, and the on-disk mode after dropping the block
> device cache and remounting.  The no-fault control persists the mode.
> This is a durability correctness bug, not memory corruption or
> privilege escalation.
> 
> Restore I_METADATA_WRITEBACK when the callback fails and record the
> error in the file mapping with mapping_set_error().  The restored flag
> makes later data-integrity fsyncs retry and re-report the failure; the
> mapping error makes it visible to independent file descriptors through
> file_check_and_advance_wb_err() and to syncfs() through the superblock
> error.  This does not make the failed metadata write succeed; it turns
> a false success into a reported EIO.

No, we don't want to restore I_METADATA_WRITEBACK. If the buffer write
failed, it failed, we lost the (meta)data and we don't want to retry. 
But I agree we probably want to advance the error counter so that all open
fds for the inode will report the error.

Also whitespace seems to be damaged in your email. Please fix your mailer
so that the patch applies. Thanks!

								Honza

> 
> 
> HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
> source version: Linux 7.4.0-rc4
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           6.2.0, x86-64 TCG
> 
> Console output:
> https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/console-output.txt
> Kernel config:
> https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/kernel-config.txt
> PoC source (save as poc_init.c):
> https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/poc.c
> Fault harness (save as run.sh):
> https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/run.sh
> Fixed-kernel console:
> https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/fixed-console-output.txt
> 
> Build the test kernel from the commit above with the attached config:
> 
>     mkdir -p build
>     cp kernel-config.txt build/.config
>     make O=build olddefconfig
>     make O=build -j"$(nproc)" bzImage
> 
> The harness creates the ext2 and no-journal ext4 images, computes the
> inode-table sector with mke2fs and debugfs, and runs QEMU with a
> blkdebug write_aio fault on that sector.  Put the files in the layout
> the harness expects and run it:
> 
>     mkdir -p repro poc artifacts
>     cp run.sh repro/run.sh
>     cp poc.c poc/poc_init.c
>     CODE_REPAIR_SOURCE="$PWD/build" \
>     CODE_REPAIR_ARTIFACT_DIR="$PWD/artifacts" \
>         sh repro/run.sh
> 
> The harness needs qemu-system-x86_64, mke2fs and debugfs.  It runs
> meta, meta_b, meta4, meta4_b, the no-fault controls, and a data-error
> control.
> 
> On the unmodified ext2 image the first fsync returned EIO, the second
> fsync and an independent fd's fsync returned 0, syncfs returned EIO,
> and the remounted mode was 0644.
> 
> With this patch the second fsync,
> the independent fd's fsync and syncfs all return EIO; the remounted
> mode remains 0644 because the failed write was not retried
> successfully, but the failure is no longer reported as success.  The
> no-fault ext2/ext4 controls persist 0601, and the data-error control
> still reports EIO on the independent fd.
> 
> 
> Fixes: c474bc56b6d1 ("fs: Provide way for filesystem to wait for
> metadata writeback")
> Signed-off-by: ForestHYS <foresthuang3@gmail.com>
> ---
> 
> Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
> or warnings, and git apply --check succeeds.  The patched kernel was
> built and booted; the metadata fault cases report EIO on all later
> fsync/syncfs paths, and the no-fault and data-error controls pass.
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a..6e62c955a 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -1886,6 +1886,10 @@ __writeback_single_inode(struct inode *inode,
> struct writeback_control *wbc)
>   inode_state_clear(inode, I_METADATA_WRITEBACK);
>   spin_unlock(&inode->i_lock);
>   err = inode->i_sb->s_op->sync_inode_metadata(inode, wbc);
> + if (err) {
> + set_inode_metadata_writeback(inode);
> + mapping_set_error(mapping, err);
> + }
>   if (ret == 0)
>   ret = err;
>   }
> 
> Thanks,
> 
> Forest Huang
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
