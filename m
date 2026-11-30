Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045597;
	b=hf4i7UV8Ifvl0bkxxz8QQYZisfprlahKnvGlBJ0niaGySCkN6RILFmgB2pSGkPnbABt6
	 ZfRT19g6PurhhP//1wUi5a/ic4cW9ml26ZhE9D8KySszQz3bo74mdHL54I4hLLCVDvRY1
	 7lEym1oNH2Kh3ZRQHaG0VSwX4v+o1qOx3RhvYw4k7eDhGF3+YSp1HDWeYohVslMDc1FBW
	 Y91mmRS1kMdIsvuBCT94ZAMVq0BckTDSqkyAbzgsxwmuhFgDnYhSZG2ap25ct72GPnqD1
	 jqj9D1EXCzZBJQN73pxaj9W7F6iB7MZRWojT7ATpHVCM3qFAUFIFU1S00sH7fqiPNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045597;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=bT3McUzziOOcAMmijp5wWXy+pKqLRB3jgCJnFtOj2ZrFruGwiBcP34VK3txqJMRLVRea
	 APS/FYvGOdrvRZ4b8FgPn4UKU3XslGrVQCKy39nsp+75RMszLsF1lqheDW25YtXaEeNUC
	 FEqlEGdNXY70O+Y/XajjmewtgE692tWT72ooxfYXlkxOW7gPwbvZRMztfHjU3JnN0exyC
	 mc3Zvy5saK1fP+V1BZRKQYN5Zge15QXlO2csBTmiJsYagvlS/CZBDspNVB+WIPUw88vP8
	 H03hpJwPxFl6HEd9Vxh3mOmCfE/gkkCeU0UjUou0n57htHxU5BsCxOVEE9c1PYcFcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=InTJ82l7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="M2/dEdrc";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDE8606A32E
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 13:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=InTJ82l7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M2/dEdrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796045594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=InTJ82l7Nm0cWi8j6yjYXNrJbQeSvdaJot8swUvkXP+FMMsZVSJYqVzQAYN7bIG3JDvs8O
	d2boTs67bYW0MEU/hNLurmha4kke7QzdrC6jlgYfTSUm5HDkKsj5UOGATof+y9bBWfDzdl
	4eR1IDiYcR/PNKtw7qXkadWLtCEGLeM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-Axniv0PTPUW6000NUelhOQ-1; Mon, 30 Nov 2026 13:33:13 +0000
X-MC-Unique: Axniv0PTPUW6000NUelhOQ-1
X-Mimecast-MFC-AGG-ID: Axniv0PTPUW6000NUelhOQ_1796045592
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so30609925e9.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 05:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796045592; x=1796650392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=M2/dEdrcsDpOE3jCKoBA9zQnz/vvM4rodDIui3YtR326DRCDDglL0CFslId2+ybYWU
         zhVykR27QAbV01gtmUYK77tQwUatbBJeyEO/24FB0KakElTk5R98YBht+I7D/u+m6RKW
         S3eqc/ldQh2dA0Nn30nmB398KVI9UcXrKXgw0/7HsQaJUb93ffHa51QIdlBhM9y6NuZn
         zERwY8QRSmCpHdvQ/Mu8GILPem4rJaCL839c2cN61dLMa/DBMwvudJcl2sevQ4fNAKmI
         E6hWDXXnUZa4eITCzTrFwTwV7rM/EFTTRZD7WuIx1xKj3ukS9KM9TaY1Ajab5/AAsEgo
         yqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045592; x=1796650392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=kTfOcFbRXBSPD8NFvnR9zDPW8TJaGTxRB69r6ROpAqwPsT/g1zh/UlMasMXPljHTVq
         Btsul4Y641QPtxNHsj4GKmJoEexRaho1jUgUg1OijIGXVFaDjRYV461XgYJ1hEEwbS6c
         tDTIdgffvbFIO9LCeHCZMB5U7AwzN99R6JmCPzuWmPO5cW2A+nEdAiyJHXNQCmG/I9ef
         vrsqFpZZTCitEkHw4guyaHrwmG9LdDfzl0WXAy98XbTLLx07srCNMvtRGWEPZNT9/6+s
         P7iz7wz6Gwsu/Zq0xY16ugKE8Ap8g8xfHesj00524cWRZgHv/tMLHBL7Aa7lJ8K8mqTQ
         tNQQ==
X-Forwarded-Encrypted: i=1; AL+hErEZZ2mI6MzlXdBQtkmj4rFRDQaHFGdjyWRe+Idvir8aqKVmSad0fEcOwOfxVOD5H/fk1yNLmT+JJL2jtWXR@vger.kernel.org
X-Gm-Message-State: APuU4Z+4zf7mFfrbpWRyD5ZYwlPHnIQID1iHo1OF3qukG+7lb6fDrxZA
	yjbpB2S2LfizExidhtE43UP7lxuprEotVdUh6kKJ1sBTEalvqU+nGbNT/3hCSbFjqf+EC/Nbqvx
	AKaKdvF5+UaTdgOEI/A81FKfdLuO6JGFkm6JHsOryJVcQDYW7i2VGYN/487sj5LqBZQ==
X-Gm-Gg: AZFdTZcZBHm7vl99967bjsgloZV0qvCoCZ4kH46bpjt1vrqHxC3iYIKU/PWPmD3+s7n
	3tc3X/ZYhBrh/JgUiiNZrgD33Ana4mVdcue7kEm6O1CW0jJLA1BOM3yg0k2C3yjjzzUGXIsJ06D
	jroyf+RSvE7e52MnAb57A4D2UIg3D2QiqnR+AyzmD3+wiPerqF88icXdDhc+L+GVNJ/l69MyX+N
	+n94HHWOKHNDnfiIyfqCiuILdabIgFKjcNJRk4vRc+rLlr54E+v9nSg2KdBCA64TzHbpD1FHICc
	iwA+sf61oJVKxTvHX6t94Yez8X4VpdPA1R0bXMDsW2WxN+yGODCr+oAxQ4f1IOSqZK5CHyiJYxj
	/Kg0Fq54V+KizCt2V5BFZFOqZzZzKvCs08vCmmfKnC8QCHsz/uD1YvZ07SuImzIt/p8w9ZGot3I
	r17tJq//o=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400418045e9.25.1796045591880;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400417325e9.25.1796045591291;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
Received: from aalbersh-thinkpadx1carbongen13.rmtcz.csb ([217.30.74.39])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm562658145e9.0.2026.11.30.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:33:09 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:08 +0100
From: Andrey Albershteyn <aalbersh@redhat.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, 
	Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
Message-ID: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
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
In-Reply-To: <20261129024233.2361718-6-koray.fra@gmail.com>

On 2026-11-29 03:42:33, koraynilay wrote:
> Add documentation for the fileattr API.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  include/uapi/linux/fs.h                |  28 +-
>  4 files changed, 568 insertions(+), 10 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
> 
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/filesystems/fileattr.rst
> new file mode 100644
> index 000000000000..9e3515dc4517
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,530 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +============
> +Fileattr API
> +============
> +
> +Overview
> +========
> +
> +The fileattr API provides a modern way (instead of the older
> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query and modify inode
> +flags (like immutable and append-only).

Note, there're man-pages for file_getattr()/file_setattr() merged
for a next release [1] and [2]. The `struct file_attr` man page is
already merged in 6.20 [3].

I think it worth referencing these and maybe focus this doc more on
internals?

1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=f73700438c6cdbe80a28619dbc3f41708e339247
2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=e5a0a8c70331002298f070920e18ee0ffbcdad32
3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

-- 
- Andrey
