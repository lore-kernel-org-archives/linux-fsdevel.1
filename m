Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363089;
	b=P3BnDwpispH0MyHnF8Oz82+2kKQGaoaDMdrBSitBqHOerPW+Uaw9gzidoDxdwx5gLA+J
	 mqFS8rdIzCOKNp6qeALPbJKuaEmL6DXEdH2QJGDQ0LETKVGyqJ1kDr+h3M5uSltAoTQB1
	 1cIul+tVaMOFJmEHViu5JRIWYTdI2o9TZUSKrsEqhAC3DNjZZEkc1YrmrMB5sN5R8v+kH
	 /oIBgERHhFJgVnlFI2ycDckorq/CgZf9P/yGo2HH9mp4DcH36ki8Y/CT9dZXrWtA47q05
	 x1hLlJ3MOXTtoM5BAO8aXQEGjDtiuKWsyC1muQ80p2qgLgVhWoQhM/SuAvIBxvPRZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363089;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=J/H2PnJrNSB2EnBb1HYKp3drVY5YEYWDy+jbGUUfv/c=;
	b=IYnBXmfWTu3iqY9WaAqo5LhWJsxKE5oqEIzd7Q3yQrnRZBwkGF6I97j4tYZQoptQ6/YD
	 HsAUTS6orWHuMTRH3ROsUqNsylqNSLYIoOGtgqX+Ebto6NOJOOvyISmBDBiq8F1nfgjr3
	 4THXQiU0ZK0/HTJKUqg+hD3OBycwXECUecNW/JMaq+qnw8xo+oFbbffdr482sB6wMrYFO
	 pwEGJFJeaZpblDLAM10sz0eT5cA58qRI0i2QzMVfoI861Uby6DKd3uS0lnmHVhG+2CEg2
	 3zPIQ2lVZT4Sp5oSKJtyJjAzihXqStwmcWANsD68s7dyiXhsTuuBOzW1Db+HfLcoLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=eeNXfWdG;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gCeLrQXG;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9CF606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 19:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=eeNXfWdG;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gCeLrQXG
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id ED8F113005B0
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 14:31:27 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 14:31:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797363083;
	 x=1797366683; bh=J/H2PnJrNSB2EnBb1HYKp3drVY5YEYWDy+jbGUUfv/c=; b=
	eeNXfWdG0qX/yqb5BbH/5GPqU+gfwU5r7tAMrimMJDheAeuHk68S7EJdlLiDWkdC
	9QQsQ3813RG+AdgcP6xhEzBrvbbbjJRM+Qat4k06iPcMzBFE4GC9LtKeEyjS4eWC
	WIbsDmyDqQfcS8mSjnzqesCDCJL6f+DxQCZxN7sgy2hk5WVqODDF73e5MhEcBdOL
	ahTlp9L9Bx1aWUu2wLt8xpm5aQF947tMIIye+/kSfzmyTCo5C4IADtl5iHy+sUWl
	HNXdo508lF1f31rXO0AVCeAskU3IvBmMvKqOj8kCRPuSri+amFE38FZWec+fchZ6
	TWjkB5P51Q4gCxGy6evgUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797363083; x=
	1797366683; bh=J/H2PnJrNSB2EnBb1HYKp3drVY5YEYWDy+jbGUUfv/c=; b=g
	CeLrQXG8hw2isharOR+UBILxXv2TVqIKNjYAPeNzeIM1IPrT6FgmEzPeSy7E4jCE
	b4WLNMYfOkIAUEha3Gsyv3nq1uY8aocX5PHCNP7Hr32zLV9mbpkhQqMLUAGzlr9X
	dGgQcr5MUUBrrl/Wm/HhZXw1nbmkiicea8/2k1eWiRuw7I7DdYorYd9WZG/+XCvA
	gG1WLOF7T5Q1vOHpXwPz3oW7aB7ms7+hyPdF57fNXbBIO7E2Raj/AsEmpNXlNODg
	BgaI9VzrdXvD5VAgFG8EeVkt/ObtP8negcv6Gj4yWn9DgnIbdsDV3Ryzfdjw2Rcp
	BM2971HgiLD8ft0Jzj+Xw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797363083; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:fhuRwFAjm4o1cbx8cqQM6EKjWjbgusiqAevUyUGT5+RN4dA
	egveLDhqbURxn6ZhuMxZZaTrMHU1WLsVTGEErkaXjeG80wTC+nWqCyhslBVpEe7c
	PyKcoY2ovMyqOT2pThjbkEg8y/St5KGdXq1vD9B1mcnpqfVMIcevFIZIp76DsSCS
	iuLga6xLkZ2pxfZzLYchZ5mCP+ZOUId0yV4oP10vxPEAfhAMytKr0BZ/U65SNi1N
	5qvjUCO/OgvjatxRm9Hy3FYHj2ABHaceeCAwt6shzIIYKi1uB4rfjzsLn7Gc4Oxu
	+vGCGuKssqMLIdJJ1wpjOoc89P6TCz7OFgfh2Og==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CLp/3esfaO6nY9PwkKmw0CHH89GQqsKDydlD8CmLV+U=:jS49cxbhXgUHJZtOzV16bV3PCwkK7xDs9fvbE+Ka9c8=;
X-ME-Sender: <xms:ipUhaxKXChYmuotD2xcEb7RGuq15UJMJpG59po6fRvviaPJ5XUwCRw>
    <xme:ipUha39SY6JUGvGH2XtNHPZK4xcfAFgVGi86wFDBrk3ygNxAzRz8_qnV8lWxUw6gv
    f4PuANFwilo7739_4M6891MD2CMzKSfTlHZLabWl4AsmX7e2B_naDm9>
X-ME-Proxy-Cause: dmFkZTF0/F4iSr/A/vBP5aPxZk+AVJpLG3+1KPkvLTuA6YkLHG5e9+5Z7uAD2+fewp9fvF
    YuDhob4HZA0XG+/Yd6sxVs9hSiwZJyW5HC4PrE94dUrF71kFE/PzOTwi7hausk/wGGnMd2
    JFOyd3Si/xyknLV46j1C6kMLM8SY4Wn7X832HCZCTkBU2yod6FmRJTOSQWDFNh774CK8Uz
    f9V40JNnQMp4EdAlHH9cQJyA6qdl5h6vvFuMOV9YzG4BcFp3Uvzx6GRQQAsaap9NETBp2C
    nCtdyQL509RaJB9DBSGIWWiju78urrSrGqrReehClDfddWgPvreUjSYYR9qjldG9VvD5A0
    2dPYyi/BBYQ3+4dyu2KLLgTA4hLFwyLIfKlpzz3Jb/XqytvXevHdUE97c+ht7fgyovrtsm
    T7rrmY1ekfx9XHABmGhKRLKUjtVLFZA5n/jbV+agJrTdOjG9x5o/H4h6CHPW7eO78Hit/M
    NL0FbHQGQczAt2+luO4q5kBuWtrw4jE48KAJFGZFqvk1sTC8mFiwBbkSBnD9uyGk7SBnD8
    rF1SF7bufttONcsUtbfN26esPwo5H05tSuO5UobbNeUcpwliHq/tbSc+8ALI027HTCLU0G
    HIcS8wY7S0F3CzS0tzQWW5W9Zb9kCpXW9M1eABTK8L3ckTBTvKFWgN3eaPEQ
X-ME-Proxy: <xmx:ipUhayt0vPALHQyiA0KTjcYU7OQ3YU5N8rjssAYFATW2n33eW2j0SQ>
    <xmx:ipUha8xNs_ynYSgS1INlwgPHPgBEYSXWmD69WbVaGYaw7Mf1ZGt49Q>
    <xmx:ipUha51fG63ddUzkPl4D_oSD8YLl8S1lqvX3et_JSMbps2uLeoDpnw>
    <xmx:ipUha5ym13R0VIMz8xmXP49fcG1Ayqp8w3zFF9v1U9IaBrgR8qFmPQ>
    <xmx:i5Uha1X2TyFA_hHtYfzRFF-e5KAdxNUWkPW5qQSHyJJ9Cpyx4jPLCEzX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1BB55B6006E; Tue, 15 Dec 2026 14:31:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AB-iJVyrODcZ
Date: Tue, 15 Dec 2026 14:31:01 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Andy Lutomirski" <luto@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>,
 "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797361735.6fd2c7099299f54a@bacik.io>
In-Reply-To: 
 <CALCETrV_-TC3tnuFLWKmZbBJU_9JuTj-h87-mB5qNrTVkw6Xeg@mail.gmail.com>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com>
 <1797358464.571a96e4613e0f53@bacik.io>
 <CALCETrV_-TC3tnuFLWKmZbBJU_9JuTj-h87-mB5qNrTVkw6Xeg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026 at 10:23:15AM -0800, Andy Lutomirski wrote:
> Oh, so "BENEATH" doesn't mean that openat is restricted to only
> operating beneath?  It means that you can't use it for resolution at
> all?

No, it does mean that.  openat() and all the other *at() calls still work,
they just can't leave the directory, like with RESOLVE_BENEATH.  If you open a
directory like that, it gets the seals too.  It's only things like fchdir()
that fail, because then you'd have a path without the seals.

> How would this interact with my brain dump if someone were to
> implement the latter?  I think my brain dump is both prettier and more
> generally useful :)

It is, but it's also a lot more work :).  I think this could be the first
step.  It's pretty much the OFD that you wanted right before the brain dump,
which forces RESOLVE_BENEATH and passes that on to what you open with it.  And
for the other half, there's fchroot(FD_FAILFS_ROOT) now.

What you call a capability would be a seal that the directory doesn't have.
If we put the seals into fs_struct too, fchdir() and fchroot() can keep them,
and a lookup that starts there does what it does for a sealed dirfd now.
Write, execute and so on can be more seals.  None of that changes anything
that works with this series.

The only thing that doesn't fit is delegating your own permissions, because
seals only take things away.

Thanks,

Josef
