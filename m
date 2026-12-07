Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796641339;
	b=RsKahstvUBq60v+gSuPTixoHdXaYWTLw8NhEDteBgy6q7zzcSb4pcKpBBfGjuB2qLlvP
	 cWzedQp/Z1pf2/nTn3KGCIMHftYQXpmwHay+79U/e4lkUxnwOgdumaUhKaa27m6a66RYr
	 WNfofwigASx5QKhkjcLRSvnL3n7kuLi6jKNpMVZsI6a4tucviPgnxke6fY8CjH/ofNWE6
	 GgJ5tsCf5MpAnsAtFU4NAP4PD3X5nXty7XJWUollJ1m1a/s0vMsXZ9cQRFP+bQLm6f264
	 1mFIkFCStZmnJdvtyp+u9i+v0oKubQh9VOvsKGKGP/JjJaJmaOb0JQZhfp9wrtIMMMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
	b=xnr7sPllrLVpuoeSQ4R+jgSoS6aVXB91ofimTR91Tc3JbnghpjiI3lIDj30/FhSMN8Rm
	 5x2+X7+EMAlYHSQmJEapUQRo4Hab1Ai7LBQonVgdDy6rHAqZhEgL3X+3ANW5RAS6ITPpN
	 yynP7+3G8aW6NVsoL6yWGw10z+dY7nCw8F1e26TH8gasiFARkZs4dyw+RoQuE+Qr4oiBB
	 DnTIMm3ROyqN3Pz7IB4s1LIaVfA0JnJWUvf9KdWu2k13/LAqJOSetHacSOdYgD1f7aPiP
	 e2kxmBDvr73XwGn7KJgtjyH1afQ7CfHmutYInJdib2Tx8zYN857NKnA3nFJ6iO/rO3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YgyzbiT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C07606A321
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 11:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YgyzbiT5
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921e822b7f1so35844696d6.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 03:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641337; cv=none;
        d=google.com; s=arc-20260327;
        b=QNoQ9JTg+fyl/rzg2+1uM9wqEDHH+R24PjZf2mApi2NwQsXXsnSFdGFZ4OX89zw+dl
         aC2TbPw/teethCFSRVgeZr2AbsdtTczAKV0eAu0i3UNBMlezalhOWu0BcF5Pa5qKP/WJ
         Ad/xwA31nwTkGHPoOc7MqZY9qPq5vYALyHHHryEIfvanDqUOkMP++bLdmoXn2obxTmwG
         tyXDtf+CssZQ91FYehxTQhSJx7SGTT0AT3n1NUGCbsCRYLXo27cqO4anS0wcccyF6nHi
         FtWjXSgVvkWwpH/gGypt3TKLnbOMwYtS4MKtCPN1CxcQwC3sIZHbdn5JpvDF1Gzrx4sq
         OXeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        fh=toEyALI2G88nYjUwdh9ySMF+nqevRZxuTl2nYd0n0Do=;
        b=dKOryCl44RrVAUzPK99p1As5RevxryFUkETATLoM9UBuSo/hhCJgMfhZS6IFlsZTmi
         Yla0JMJL2FX6pFdjh9ZmSMPiMhk9MeAYvveAGQF535yxNQNx6IGhvYdtCYbVHC6Vvi9n
         pJcsS12qM6/Lk00yogkLuh9S9p6kOm3+vFKtXRs0ddfru1cDitt60eLwwHtEPqb1WtWe
         imXgUeCOm90hK8r1ie01YvtPLtrJUhDpO1ttwJhzhBhMx24j1ZhoFxvwPwQQX7ucUC30
         9oXCnc7KdFsTmeuQuCENgA6lVYrQ+Vu3ln16ou+MgngHt0S9FdZLQXvqpARDIWDPsj+2
         NzeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796641337; x=1797246137; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=YgyzbiT5diz/JNxYz75XTuoHlSZqnkybzcoJuW4N4N7jM5Vj8NJSQCLGM+7aWEByNK
         A05NJiXESDhs+sjz0xljeUJ+XsTgunfOho+5SU+VRRzyVUDhMRSiwhozQIoZ2FCXpIVr
         B6rzRLarNOn8HVjG1zpdVhwXnQVJEPtgfdmdo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641337; x=1797246137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=YOX1MfKOh5S9e3CoupEcJYqOhcjAqon0/GrCFG1k4N+KcRMtY+DEhi4F2ed9qYAGRS
         NmAOXWXo9M0Ick0tQF5DIAaLGPp7dGSTpGrZEMTThOtIEhkzFmn+aKOvUNsKsDhzg8+3
         Av4db7vnISroFVhUrkZEEq4YRE4koG01v9b4vbrWi4y/W5BWp0Z6Ah72D3OI54UgjJYS
         rT9r+VFf8cYUoAQ4SnArrVv1wrtx0vnGKrnRz9YR/tMUEsy5lOoXW0CBJsldvmUXlSKG
         gIfKJdIYxxAQlYzYWdueLcm/hriSQs7T6fUE7EWO6EBXJQtaVkHF6V7nKCIZ600mZTc9
         /q7A==
X-Gm-Message-State: APuU4Z/rxj4gfiFkgXmHs2if0cwVajQu+lDod5Ev7r8BA1aEtz3orgcC
	4XOTuzlY4uxtbgN14olesK90PV30P8Dzf3rNncULn84pPvqkgy0qm64Lq1F9oeccK+iSYHLB1tY
	QhMyNEWc60dI38vQibKsFQG3lWTIWHAeHpFiyHlJWiw==
X-Gm-Gg: AZFdTZf1pxcj0EcUpMCjCqvvjKmPxu9qbmzF8NR+qr1TDFLXXX9Chy1pqNeW4dGr/2k
	10bwS0J+GWBp3H9Ruea4GsPpSmyeuhoCYKMfSepswOH2jIG5bKvoGXLhXN/FmtfpRmSTltuGilj
	GLqq7WtLM7tIIXOxchKwvR6CZd7uxfuOs36t5ykCsK3SwLEXcoW3ZMIbXyEsO5T8XtenDV52Unx
	uBh0HH1KnO7osnfF7mxenm7Lzlh7jFZC4Ytnk92SDzr1jmzuLt9B9h0zsxH/VT+FY2cZzw1R4O0
	CY/jG354v2wVsIePxfxWNHSOVD/GcNz07QV4i34k7fJq3syrf8hPL+JAriKlABZ6StSpf0b0nwY
	zvrjHB/NTWL12C7y8qc5d+hiSP7zvcm1eWDezvQYkuGqLRvh6pKyGcZ0s9Vq/Z1msQZMoMHpiKh
	i83eiuDH0pNg5ewQ==
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-94a82f4365cmr1441886185a.71.1796641337104; Mon, 07 Dec 2026
 03:02:17 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 12:02:05 +0100
X-Gm-Features: Aa3M54riGJxpDaxYuwbkDmxj8VFlyfxPu9jcs__MVDvZcCw2X2_-UaIBbLMkRsQ
Message-ID: <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 11:17, Christian Brauner <brauner@kernel.org> wrote:

> So this adds fs.fuse.userns_mounts_disabled:
>
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    today's behavior and stays the default.
>
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.

Can't this be done today by "chmod o-rw /dev/fuse"?

Then it's possible to selectively allow approved fuse fs marking them
sgid-fuse.

> 2: Same as 1 but locked. Every write that would change the value fails
>    until reboot.

Not quite convinced this needs a separate kernel mechanism.

Thanks,
Miklos
