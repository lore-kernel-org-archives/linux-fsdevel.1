Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201250;
	b=JLFPyf/HRyWbqI7hUESY39uuhPBgzwBHKeI69uC18uPAZH3oGrTD6IVzgVPYzumccrAH
	 ts2Q+CKqEGwTeCqh32gkdqxtaPr7kzlcxxvOCqJtlpG2oozDE4i2oFpzyBk6Emy3ZDTgD
	 jbKDkez0v+LhSKyxsXruw+akEOpGe71jx1IJdGRYhoZ1FnViYlW0JWFyt1JdWzV4HE6oS
	 QP6hL2QXc4rWvzjBXZsQmznV5oin46WcxCIfxI7DV5Wx5wf2BO6eB5HP4afTuf5Eash6q
	 8N4Ym0zNXzTc/+SizGWz2y4H/4lOCJTKCBErCl+GNInopQD/cb3fBJw5UUQdeC5Z1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201250;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=5P7P+6yfjdLDIXi4GHWFRAaiUyTpQMqTsTQQ9HGTUi0=;
	b=fRHOz8UAZRPL54IpkMnyyxWqU4BahM3m8EWut41sbw2BiFE22Bf9umpZL2pblZT7NWiA
	 6KBMq6auvIF6anYe39tKbWUb/x4WN/abynyf0IP5GpYesTRdFpDBX18WkFGEzD6pPBInR
	 TFmte6kZ414/I27sx3qhkloijH28bUfddpV53VsL3xupuo1OwKRRyytGMoh1ApuTaAt0T
	 fC49hTMNvhhjrvVE2iZczT6tUaOUBy/FvYh3uBrt6xGWCg6XpR4wyXo0gjEohM+4CUHiy
	 B6HcwabItaUi/amfYxuDBML6ivXn4yPWsJSx7TPTvGdTZURNuaL2dIueGeWl7XozSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=IANN0DuL;
	arc=none smtp.remote-ip=195.121.94.184
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C065E606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C065E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=IANN0DuL
X-KPN-MessageId: 49f1f8dd-f745-11f1-98aa-005056994fde
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 49f1f8dd-f745-11f1-98aa-005056994fde;
	Sun, 13 Dec 2026 23:33:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=5P7P+6yfjdLDIXi4GHWFRAaiUyTpQMqTsTQQ9HGTUi0=;
	b=IANN0DuLejH8FQSgwGr57BukW05o24zzLrShysRJ+pKEbkSAI3iLBb86ac4x+wtnR2NY1N/g4O05e
	 cyDohqsNumLbB45a6YK9r/68J9miOzwoZAaUGLOlhlcOEizroqr3KzMFse7+WgytVdN9YlbbhJnMGT
	 C8FySEWVcTcCZbMVSRP81rUt72eCTApRMTHNDyTx0ZtfFH9preLapSY7lp/E6pYgpIvlrNhpV2ZyVm
	 SgV4JMTCVRq53j2SzVlkLMDUWkjfJuZBpHV09UG7S2xBAPZQUG9jFot06xFaxQ4WkgjD3KV2gvsRCi
	 4SpW75XsAgtE07gYwReZnkYLTaQ/JzA==
X-KPN-MID: 33|Fu1QUuIRTQNU+46mA78IXk1TP9afvX6cagOFdXzFLKEDcSY+ymQbataehOo0ooU
 sqO+NHmKo9oA/FaaAZ61wX8S1oY7zBJt+Ei19+sYhX10=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|4iNq73in0fjWoe2wpJVIlrIQWcmJNc6VYjHX8v71FxOGBlnuOX804p/RRMY5mLb
 +GTmsQrKadWgnPhtcUoSBLA==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 46f79378-f745-11f1-92e1-005056998788;
	Sun, 13 Dec 2026 23:33:59 +0100 (CET)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for
 directory delegation
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-7-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-7-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 23:33:51 +0100
Message-Id: <179720123126.1596269.15446757584652205632.b4-review@b4>
X-Mailer: b4 0.17-dev

> An open() of a regular file can block if there is an active lease on that
> file, but this can be prevented by opening with O_NONBLOCK.
> An open(O_CREAT) of a non-existent file can block if there is an active
> delegation on the parent directory but this CANNOT be prevented with
> O_NONBLOCK.
> 
> If nfsd is to use common VFS code for open/create it needs to be able to
> prevent this blocking.  It is conceivable that a user-space application
> might need this too.
> 
> So extend O_NONBLOCK protection to not block on a directory delegation
> when creating a file.
> 
> Fixes: 134796f43a5e ("vfs: break parent dir delegations in open(..., O_CREAT) codepath")
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  fs/namei.c | 20 ++++++++++++++++----
>  1 file changed, 16 insertions(+), 4 deletions(-)
>
> diff --git a/fs/namei.c b/fs/namei.c
> index 685875353772..2b5b275548da 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -4683,8 +4683,14 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
>  	}
>  
>  	if (create_dir) {
> -		struct dentry *res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
> -						       &delegated_inode);
> +		struct dentry *res;
> +
> +		if (op->open_flag & O_NONBLOCK)

Maybe open_flag instead of op->open_flag?

> +			res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
> +						NULL);
> +		else
> +			res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
> +						&delegated_inode);
>  		error = PTR_ERR_OR_ZERO(res);
>  		if (!error) {
>  			dentry = res;
> @@ -4696,8 +4702,14 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
>  				error = -EIO;
>  		}
>  	} else {
> -		error = vfs_create_no_perm(idmap, dir_inode, dentry, mode,
> -					   &delegated_inode);
> +		if (op->open_flag & O_NONBLOCK)

Idem.

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
