Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529864;
	b=YaKP+ywqIY9GCgNY8iNQ5jjQcVcikasS7OeZ2z3osYNyeqDg1j5UnFFkqdTE2xOyrBnt
	 bASbHrlnupwMi/8Mmpak4ASwvqmEt2JTi97Kjx9YANWxrJtRpJeIECwhZvCMiEOXyfquS
	 3Tp68MGFCtzEBpqU50pncigbT2+swXiMDA6xUSlSLL2DGxF7hu3/2j7QnvN/N46sIm/uw
	 wSODC2UdZr5DujMOlysNAffbYoJbCBHWxnY9r2HJY4lUzaqUossk51ND5Sqxw8FXMatr8
	 Rust2moOBv1cKlbZLcVnA76xCHF0bfBPNhFHji8j1glTvx/NSRw86u7DU2I3QQecvCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
	b=PKeYWSGHll/+S34ZHIo04LJ8dihWtV7doiRWzi+fe5zUEJ3rhJjPYDfJ6cSfI4Ha/S/l
	 tgw+hPVcVVtFiJh8VCMjDVJK6lKsZqaUtWNgo3esDpW0r2RFsJe2dMMf496qr3tX0ooLu
	 udlMJv7Zr1WvoSJNJfnSeJmixSotazAL/HF6V3nKCjqhQd4LLdZMGGzj0IKckjBHaZkm+
	 mACiZ3yj03ltjI/FBNK3aZTYi6RPCjvPYjYBlnDFKix4+fjV4UUjgacXH4MnnVjo/l10W
	 s4jc1NgIO1seJMiZkZvAhaqLjvYc48l9knJ1IkIwYQeV0bGxDrpFeFrLclLIboz90+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="amQ6z/3u";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5DA606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amQ6z/3u
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so641763f8f.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529863; x=1798134663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=amQ6z/3uwO90dnQc3N+Us8KaAdWOgQm3UWfKBV2wXKMH5+LAk4i/N4GGvJwHRaxXqW
         Db/fHt8bQvDq848AoIHbAhUhAURdaiaCqCdTiS19rpE+BzTNFQchdWHORtJZSJqvENfN
         zuwLyzTxSEXf2aaVMnPVsVO95ojHTbAtcnl/xj9KfBCRkiXe3q7wEFWQn1G3SbNAe4xB
         q6zVd0Oc1rizoe1HlaaugvSn4H67exxalVjaCsXvJKljBucHe3xYJGjb1hnYtPDXeP0o
         KmFG2ekt5Ww/DtZaEgxJCzEA7ijEaftCRWJmopWwuqbUlSZ3vsgDqR5s4jNzF3QoNgE7
         mX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529863; x=1798134663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=meSPTXc8XTTa/Tzp2VMpgwv7my4y34GqzdN+fpfnENURxnJaF9wBNwlYIUV6maym33
         UKBpiiyrwr0NdMXHZWPLWWHYNVIOmnkADFri2jMx5awZKQxamVfjpPmLQh++A0K+L8Bb
         UogsX+fW7JhMQynhmn+LnU6HfblqcpzNM083H82oSwc1Yt/my9g3yHLAMC2zXo+/FMeU
         X2WwNF6ov5YweXmivhxKzQRJMA6HwX9Gv/e5ek8KfDWbzZqSm3MjWlra/f1zlFBH6Y4a
         PBI3pGoaQSX++JpdulajNr9Hm1MeP/trqW/cMztvyRshOsPRpgrkh7wji3CllUXpko6A
         oosA==
X-Forwarded-Encrypted: i=1; AL+hErEHFcHmJbdHgohExz8TobvgRxKKzZCe59g/ExeCnGgwfmHXAMpNqh5azc4Pcf1Xx9n86PJTYqIdz4AP6dQC@vger.kernel.org
X-Gm-Message-State: AB4q+uGV1XxdMjDSYWdq0o5hmJxgspdZJ3FoMjh7gFJoq0YbODsCvEjF
	kMcKb+aHBVheYtx2P+MZad3OLLAey4E2c1NNkk/ZisK5lFQTB/j9CExI
X-Gm-Gg: AZFdTZfBSukyR3qrdUXB8GNgscIRo86hlsctjK+BIeFjPkTXHgRz4Lg6JHxgTA195r3
	zlxBTaVGAjhtd3v+SGKjeA1iQe67Nh35XTPBUXw5DMfdKpRct70tMelSWycEt6vhJDcexzJKEeB
	pzBYwI0fcKfSzXBgU43fZ5u4hTcPgOadh1Hn0roMQGuQztFmGhp4ihJnOyeXcRnFu2ea7diIewF
	LXEOOf+Nzgrk54We0Yk9tuQLJiEJsnPnrUZauRnqB40RN9yTVl6BFYRGpiefISZL2rgj/54fpCR
	c8tQtC9tzxoDvNDwMkLlPsFzbpJu03POTGrX1ZgPV5YjgEGXJKCP96WO9VzKAReO9CZwT0yB1A9
	m6Ewl4ML+8+rbDsPA5T8VxkYHHh9NaQiTIfpg5T/aQGP3rZ1RVPSctR/+q5fg9B2+dlBqzHI7rT
	+/HIOx8NSJmzaB45DEa6sCNVzElo57siaj4co9NbDlMFT2fj2WJ6LqQwG2iGcWUYZS37biPjXfw
	F0dwrvWnawi6aaC1la5zYyGbJBK0aF5rIw/HIV4xP7XrSOCJOT9G22nTEuthvutEOUrRNRN3hvW
	9QgMbDhBuXIHQa38GwWgaelqRvhr1JwLeAh0Sb7/JG1mak1emtd3XKsPJwjCI0zLIEo95JngvVW
	rB6f3Ymz2xRaf9308GCEB68WLYtrPC7P6+A==
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr4479069f8f.34.1797529862751;
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm9621199f8f.3.2026.12.17.09.51.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Date: Thu, 17 Dec 2026 18:51:00 +0100
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@infradead.org>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/9] ovl: fail syncfs() if an error made upper fs
 read-only
Message-ID: <ayQhBOP-jIU_fgCz@gmail.com>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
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
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>

On Thu, Dec 17, 2026 at 11:13:15AM -0500, Josef Bacik wrote:
> syncfs() on an overlay returns 0 without writing anything once an error has
> made the upper filesystem read-only.  With an ext4 upper, dirty data and a
> write to trigger_fs_error, syncfs() returns:
> 
>                     on ext4    on the overlay
>     v7.4-rc1        EROFS      EROFS
>     now             EROFS      0
> 
> In the generic emergency read-only state, which ext4 uses since commit
> 0f366307f44b ("ext4: use the generic emergency read-only state"),
> sync_filesystem() returns 0 instead of calling ->sync_fs().  syncfs() turns
> that into EROFS, but only checks the superblock that it was called on.
> 
> Fix by making the same check on the upper superblock in ovl_sync_fs(),
> which still lets a read-only remount of the overlay succeed.
> 
> Fixes: 0f366307f44b ("ext4: use the generic emergency read-only state")
> Signed-off-by: Josef Bacik <josef@bacik.io>

This is not specific to ext4.
Both the early return in sync_filesystem() and the EROFS check in
syncfs(2) come from commit 1e05d7077d1e ("fs: add a generic emergency
read-only state"), and the overlay misses that EROFS with any upper fs
that calls sb_set_emergency_ro() (btrfs, ext2, ubifs, ...).
ext4 is just the one whose own ->sync_fs() used to return EROFS before.

So I think it should be:

Fixes: 1e05d7077d1e ("fs: add a generic emergency read-only state")

Christian,

both commits are only in vfs-7.5.super, so maybe take this as a fix
for that branch, independent of the rest of the series?

Thanks,
Amir.

> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 7268391894c29..1a5efb2d07800 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -286,6 +286,10 @@ static int ovl_sync_fs(struct super_block *sb, int wait)
>  	ret = sync_filesystem(upper_sb);
>  	up_read(&upper_sb->s_umount);
>  
> +	/* syncfs(2) only checks the superblock of the overlay for this */
> +	if (!ret && sb_emergency_ro(upper_sb))
> +		ret = -EROFS;
> +

Style wise, it would be nice to keep this before up_read()
for line by line parity with the syncfs() syscall code
which ovl_sync_fs() mimics.

Otherwise:

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
