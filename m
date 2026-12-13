Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122952;
	b=1iQF6kDp3rzSwDTDzqNsXUAj+TUphoJvwlt0/W/OhaUwMMNjlMmTeosTFziQZuPJ2IEj
	 +Uv18Y7Lgym6AFj5P/fttSAzSJj/n4VRQGHXviBAhaJAL2bmBKJ7Cq+fDDYZVWWRZSP/g
	 xRilGrMlJbS+GJArRYM9HND7PIPBH91JpikY6hQvT/FqvtZ/CennzdZ56PPdXUs5ZOQdf
	 mb5TeyUlCkYTXGMbx1R8yngcU7qAeyYPMmqO23UCt0vmcw+QQz4Y+dHxgIlF4OHlphpqM
	 mdJniSQwCH/4CS0CGWl7isds4c3aiaSg2nW2GR/MO49qgrkwHI07S1okNQdPJH6EuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122952;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=63aB+UJKvfZigtuxCbyJrSwUL5gIx8Qqc0DeowoO0XU=;
	b=pDb5aWC2SWNDZ/8HuHC7xh0qIJDLanLDqdJYyfw1b7ksBLsLXRPHcb8hxbNKvXvmYN9g
	 UwpmXqnCRuRFjOoYRxBE9vo1Gn9jSAvZyD6ep5rvkVGEhNtOgg5WUJs5cM1BTN1g63W2v
	 nNGz4Z3cZhP714whVNSQ+Ma1QgIvw71OJOXbs+3g/8n2BbOJEfhekUFgTMjZ2mC2iyazI
	 XzzYmeK0YnRNfMsUOBDXaex2JP4ZXFklsFde9J0jZ5GqH2ZN2/bBEdOq2/Y2zR9f4rFpW
	 Viz+PB/325QeFR1v2QtM0fl6Ygnl40XdInbGyQgikIx1KxsA5/gD8Ka+xFRwe+2qcCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=tWTxCloX;
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBFF606A69C
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 00:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBFF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=tWTxCloX
X-KPN-MessageId: 017d2b7c-f68f-11f1-964f-005056999439
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 017d2b7c-f68f-11f1-964f-005056999439;
	Sun, 13 Dec 2026 01:49:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=63aB+UJKvfZigtuxCbyJrSwUL5gIx8Qqc0DeowoO0XU=;
	b=tWTxCloXteq/8j6kw56+7rSdlFz7OX46+Tppi4DQaFRzu88R5Jk41S5elKUk1JM0l7Gb+G1oxHuVq
	 LKZr9i14uOGPS+i95zKz7UoXykwUYiRyFP6x/8ug78LQbmZhyEbVsapS4L9TY4OpPb3gT7rm9Y+mHK
	 QRzyhKyPhHDm3dWt580PZ+yUmgcesvxqguTWnGiHX4Nt837vEmAZq9m8k1B0A1momp21iBURD0/L8h
	 C5X3clVMzK0AoQluTlcnBOrYnL9nOgWJOIikAtVf+s5VxofgrSVtSi6+dlkwe2zLkkfcsMiTqVo5Lj
	 rJli+Qfof7dem4zlU9ET6QBZ1wySzWA==
X-KPN-MID: 33|VaLQqYoIg22S1Tvyu9ZVCPl3l1m4Y3TDKhszN1d9z+WVQeA+8y1IkRH8EJY2sjD
 VwYuGkfbOH2HxLXyXYVh8BCNETA6nc3MktzEsy1ft35o=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|Vqe+wRUkt6MP6dXYheS3d3vh9OB7Whej+6ev56jlS+TutqdmCpuhGgvcItU4nab
 s8aR+d9YAcYNoKFn6JYDN1w==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 015a3d3d-f68f-11f1-a96a-00505699b758;
	Sun, 13 Dec 2026 01:49:09 +0100 (CET)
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
Subject: Re: [PATCH v3 4/9] vfs: don't call ->atomic_open with hashed
 negative in non-O_CREAT case.
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-5-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-5-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 01:48:54 +0100
Message-Id: <179712293435.1594668.10788704297978211658.b4-review@b4>
X-Mailer: b4 0.17-dev

On Thu, 03 Dec 2026 14:43:06 +1100, NeilBrown <neilb@ownmail.net> wrote:
> If lookup_fast_for_open() finds a hashed-negative dentry and O_CREAT
> wasn't requested, it will be returned to open_last_lookups() which will
> bypass lookup_open() and no call to nfs_atomic_open() will be attempted.
> 
> However if it doesn't find a hashed dentry, but lookup_open() does find
> a hashed-negative, then that dentry *will* be passed to ->atomic_open.
> This is inconsistent and somewhat problematic.
> 
> [...]

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
