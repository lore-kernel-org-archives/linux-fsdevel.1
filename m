Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201250;
	b=JLPYEFZ2poYKR42TQFRp7vyoEPl7qTpTWbfwbLTriqG9LP3iXvoxzxU1s8GTE15xvUJs
	 ZzYM0/YGKe2bwKV3a0q7L773i6oilxnYISN7s6yMdQneDEB9xbucd4LhopVefguq7Tvcb
	 ZphBdQkP/64lrmVFLlc5TGp8Bh0FAWWRfWuMuwIW5yffiWfiUk+OBesbI/fxrtEPMibee
	 CABBTKU3uqLhtrYkRF76tRj2ufEu9mEZQvepc5T9l5ycdDlbQCnYJAYFST+K2Dopbav5t
	 4w2Qcyx/xcAlkrkex/g+ZuyvHqAVOGfdWUbWfs4kmwwFXty5FrZsoaqg/tCFSogd6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201250;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=p0T7vL1GhR/PBDNMWTl73PAtB4FwvlGf/Iz+wC0IsWo=;
	b=KczlFKwL2Av0VmNMmzagfQkjufdrzTA/DebbfbnXkzNTvWodWfod7qD2NFd1BoI31qhh
	 q35tNHos4jhg6cL/QN/cOugswpdUmjAE9AJCtcwqQuOe/cJDHayDyIb889GI2VDnGC29O
	 sPOmenIyCXMjqBvtHyGie8hJonvQlplyepjvAolWqdjVxbbGZ0uxbyrdS9GtehQXWoEQj
	 91/5/lg9bjwgDRRXrCN/3kGN2KdQ5W7R/RPbyldmfGjsM30UMcaa+GMvqRhyu7vHRBpUm
	 IwSrtG2tS3s8Ig1gZ2o3qTujncR84bnJpV256e+Qs57t/moWmrdeFQpL5en/sqRYy7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=uQsi7zbY;
	arc=none smtp.remote-ip=195.121.94.186
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00DA606A329
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00DA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=uQsi7zbY
X-KPN-MessageId: 4b2c8ee7-f745-11f1-b88d-00505699b430
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 4b2c8ee7-f745-11f1-b88d-00505699b430;
	Sun, 13 Dec 2026 23:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=p0T7vL1GhR/PBDNMWTl73PAtB4FwvlGf/Iz+wC0IsWo=;
	b=uQsi7zbYc4EP51qJNDiY1Iw1XbJSm963aW4l8ESpj/h3C77zBjnXfHUkQvT/ssaY41Cmdhkbdczus
	 WKpp6Pu5P28Jg9pHMKE+r6KzO5htmM7mNirq39c9J0TUScw1n4HUWGrgxs7rH6PYGsKNGCT4yBrQSm
	 UhdT2Q08LKzjr4wbHQwtCD6uQMvTyvPu7nkS1KmMXwsxhsfCUytjbdMUX6Qvf9PAcZc/I3vyhGj+gX
	 EsEyL1d2VQtSZrj3jubheMZRynUGmTWa5vpafZN56u+ngMiyHVEgnE4zy8byR1sOQN/M+aodraoJ7v
	 qoeFNljebVBuuAyBwfWkLLl7tGGzWBg==
X-KPN-MID: 33|RiRkTpASu0Ou2LNmqHjR9M+D1zQYXAXVUsu5QFDliDUvRP0dNE3M0wj3CUyny0E
 cJ8YWD614r+fLJSIqPv8c5u90ukrk3ChFQ11XuU5SGeY=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|+fY03toMG2mRQeXTqR72KKhocq9q2IpCuWaK/E4DXZyAsM9yMNwYK9XdDHjymZW
 6W7Z/JQrLi5jTP2xpDD9I0g==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 4b0b20f4-f745-11f1-92e1-005056998788;
	Sun, 13 Dec 2026 23:34:01 +0100 (CET)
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
Subject: Re: [PATCH v3 7/9] vfs: don't return -ENODEV from
 vfs_lookup_open()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-8-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-8-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 23:33:51 +0100
Message-Id: <179720123126.1596269.3817303597984520849.b4-review@b4>
X-Mailer: b4 0.17-dev

> -ENODEV is not generally an error meaning "the object is a device"
> and nfsd - the only intended caller of vfs_lookup_open() - does not
> benefit from knowing it was a device file.  So return -EFTYPE in
> that case.
> Also switch to testing the dentry type rather than dereferencing the
> inode to get the type.  This requires d_is_negative_acquire() as no lock
> is held.
> 
> -EISDIR is widely used to mean "the object is a directory which is
>    not what is wanted".
> -ELOOP is sometimes used elsewhere to mean "a symlink was found but
>    cannot be handled".
> 
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  fs/namei.c | 26 ++++++--------------------
>  1 file changed, 6 insertions(+), 20 deletions(-)
>
> diff --git a/fs/namei.c b/fs/namei.c
> index 2b5b275548da..e5f84988bff5 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -4758,9 +4758,7 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
>   * determine the type of file found from the error.
>   * -EISDIR : a directory was found
>   * -ELOOP  : a symlink was found
> - * -ENODEV : a block or character device special file was found
> - * -EFTYPE : any other non-regular file was found, such as FIFO or SOCK.
> - *           or ->atomic_open responded to __O_REGULAR.
> + * -EFTYPE : any other non-regular file was found, device-special, FIFO or SOCK
>   *
>   * Returns: the opened struct file, or an error.
>   */
> @@ -4804,28 +4802,16 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
>  	if (IS_ERR(dentry))
>  		return ERR_CAST(dentry);
>  
> -	if (d_really_is_negative(dentry)) {
> +	if (d_is_negative_acquire(dentry)) {

This may be a nit, and you may ignore it as far as I am concerned, but I
feel this reads slightly less clear when the aquire you need for this
case-distincion hides in a function in an if-statement.

In this specific case I'd prefer an explicit

smp_load_acquire(&dentry->d_flags)
if (d_is_negative(dentry)) {
    ...
} else if (other dentry flag check) {
   ...
} ...

Again, feel free to ignore this if you feel otherwise.

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
