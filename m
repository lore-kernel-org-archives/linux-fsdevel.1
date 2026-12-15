Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358821;
	b=fh903Wj0P+VhIpwZunDEWJrbGPzqoifGwfItYCQ55x3UoyHDyFiHpNwxO2QHgFpVx4T3
	 avWC0jN6bgaVt0RRZE1Ag8rlCQpQzw7AigpcGdoCG8DDYbrIM2qIteTyxljAzjI+b3v8T
	 IyCAaPs7xCc/tIAKLjmR+do+hzaKpp0ycBuYQm/jCGpal244CJMlD3RJF2NOt9CX9ZU1n
	 FjjvIE6sKzBK8KjKODl/2Crv2nF3dbVwZ/+xBZrrbY7+OrpjuXPx+1d+nEgmbnZ6MHx0l
	 qbSLeO5lhXvVqIO95BzHUxvFdOZEpHD7vXf+VMTDmmm+HqlndFHVbLQfivOsNzsZO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358821;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=M+T93s4NtJ5QoRhl2AM4e31b/4DOeMDa5DledfsvhJE=;
	b=BQSPitryXXtiBRzOFjTTv27EiwJllD932prc6I2i1A46C+2a5jwgijJv0MEC53e4Ocxh
	 zFUsNOthgA2gly+Kyu/SuBkiamlBIq9KrsiZktlXHeYuj4J2TyOOwgLA2p71W+iUBtRTZ
	 91Cc/tMFeifrsIDBpsIQI8QOCBVcyuO/qb7OagKaCfozk/sttEAQlxHeU7M9WUTvgQ4sX
	 KfyufIePxcWjSyhH21f9yXSKeA7qmPCD0NiR6FR+8v8xrjEa0trctDuD/suEo5EWz8/yu
	 59M9CSL/h78/oavgNXu4St3ZOKrl6OKbEod/SwZUfHcxDOcBzS3t7+c2w0Wh4LiulxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=A+q82yO0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ii+f5MBe;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B64606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 18:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=A+q82yO0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ii+f5MBe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id E653A13005B0
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:20:19 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 13:20:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797358815;
	 x=1797362415; bh=M+T93s4NtJ5QoRhl2AM4e31b/4DOeMDa5DledfsvhJE=; b=
	A+q82yO0waEL/ujI4ip5o2BIm3pJM4JfUXyiXoCl5RPH3OyxLb4n8bmeBTtx1vnI
	Hym1lG9U4QvJUrtroUzIhhFzz/Je39R2f+TySu7so9xy9/t3ZyniQQN7JDAwu+WS
	5JsNr9NrNBd8eholb2DIpFCFUAFekTLy+XfgRH1dQDQ2Hz+DiuMFvJmcSPfk9ssv
	yOOFbReDYJoVbxuVPu2c4jvL4eWSZl2dNTu6ONtNZtdN+0eDZAFL5c+R0VIAx9T/
	BGjRzrl0tZm0FVGauAgnRYM0i8dUjHEbOb/zZGWzQlfQSY8EMrSLKxJlcOAFhqf7
	+OhQn07FdLx3ASkTLPQLIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797358815; x=
	1797362415; bh=M+T93s4NtJ5QoRhl2AM4e31b/4DOeMDa5DledfsvhJE=; b=i
	i+f5MBeeFlwC9my7cvrg64ZWx4td+F+Ti71I+IVXjYNX21wkL1+HNYS8TewFo0W2
	m5gEuqBi4fM8wb/dP71Ge6uJq8Da/za/+niRTjPPg/4O3WblojRbzc7NgSTGJyxG
	w+QrrCYoEQ/Ei8OxYcD0KOVfP4fuz2ulb1tcVkt9VOCaHPKqIziP5hBQUpZbmXA2
	c4jZhTV38nMg/4wvXrs8BAMciSFenzgG68ZMJ1+6feBmhApRg6zbFd5S9AG9JbX+
	xAEwn4+RpRSZVhFFyMDUn+Ngn+Gg6uSvN1mVpwPyEIUQIaaJvjCcwNGJaJyckvee
	gCWkbl31dnyVAm/L1RLFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797358815; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:GeolIYoxJsyouZJEntkZq/P2SjUM1Yb8F2KbV4wvve+WcDg
	Ozjvl5AdlDqkr1e+6BrWPolxeS/zFBr6oIRw2jsxBkJMDx+g7h/95fYkyulxZjzu
	DBtyIAscghOc4Xrxp4oK1X2W7vw+43wbj4vJt6g3QGUwjceFpuk9emKC8MzLqGgl
	E97sOrQ2mCzISRympyKH0p7zdZsbINFELYTjpMyJ52pFyUZqr6/EXniO4532i28D
	ndqpSnMopAa+Pw2ccRQ5UlG7uFGkCRNMVLUgsSXVP02FcO9SGqYbqXvohP1I+1Qd
	fxW1/ipEZWVv5qzmE2mLBI8cHigg8tJeVzHfILg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FM1agTp23Vdwyil6a/pFNpWHnUIitDFlKTuURmUCxCc=:HM7FfS6BxH7q5rzn+9noSCTE5G00BeXLDedXOfjrerQ=;
X-ME-Sender: <xms:3YQha9TXuMn3TFMI8fG_SufWnGVn5OQxDQerYofv6IwARIX09_WVNQ>
    <xme:3YQhaxkxm6CuKz-eYvG_0s1Jbk15HRXJlbtPq9cEqc3SL_zV87thw82Be0x5vExLA
    F4UPiWTSdYx8W-xZVHNBfWAe8ofX6ULrcAAoJFsKQSl-O2_Pry-m9UG>
X-ME-Proxy-Cause: dmFkZTFAEp0g+4lsRz3BLgalw/rabbzI6G160LYkRB54BFHwds7deHDYcX70Kops4K6JQg
    TYqBXSSs8fHS9gqL8VBnz70Vevnf2moEAy/cnppYrm/b2GWqET7hshrogFoZbyA8ebxFei
    35kVn2TvbA6JH6x8I/b1C1w/8uWlrA5o2Fn7BYyx/sHqPlhdFp+OS4ERXk4syFVh4VlJVb
    YrVrC2TiYPLZ5PQqAmmpBsvnzrYUgOUe8QvF+FdcPAzDc/Qr1kOIubi0tscp3Wmz39FeGy
    etunrBDjkSERm/eHL66SERf7OeRS/qoPeliWgjT8nOrnAMM4EfJr7jhIsDsCfhgUswhrfe
    GO/rIvD6if+t2eDz1eB/E9+wKQ0UUqW3nxU1LFqOVWTQAD45B15zksIsmNlPIgXHfWzWJC
    VEy/ztkdRSWvw/7ULWlYNGhp/xdSKhZ73eFg/XwYg7vW88I59HK5L7CTAcmX1eychXJPZF
    YgmWJzaszL2QXagymh/cJFe3U2kKgi9ndOwzVJ4t4Gm2z/GAWiOEDY0XKOjmHp9TC+8Lsx
    MXjNQpv1BeRN6HDMN7kpOd339deuwZ6YanWXz1exJ1uMmXK5avynnELdpb6eEbMbNQ+H1j
    b9VEsdOmz/h5GhyzsEwjpU2pjUBVxbAasULKtehpWedEa/7ByZPBi3Dr2Eag
X-ME-Proxy: <xmx:3YQha5bVCO_jkMTVmAWphoguR3Le4erWg7Z5DfDBX1hFjQ-q_4G9sw>
    <xmx:3YQha5-svQ1WMHBv0fH95biL1TjArtuQuqIgagzGXKahrIF8_Me1Mw>
    <xmx:3YQha3Y8-iQUJuyyVZVtVa6PTmazefsYAz9G0tA009NzZMd-UQlLwA>
    <xmx:3YQha2UDB6FZRM-1rN9DNqK83l1m4tLkn03NFeJQhoal22a55DbVsg>
    <xmx:34QhawyQd-droyCmk_y5S9mYz_fwUTCgvSlGOgB_GAq1KQaCdI6mePJg>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C4A77B6006E; Tue, 15 Dec 2026 13:20:13 -0500 (EST)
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
Date: Tue, 15 Dec 2026 13:19:53 -0500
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
Message-Id: <1797358464.571a96e4613e0f53@bacik.io>
In-Reply-To: 
 <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026 at 09:26:46AM -0800, Andy Lutomirski wrote:
> I've actually thought about this quite a lot, and I like the concept.
> Sadly I think the formulation you gave has a big hole in it that will
> either make it have quite limited utility with normal software or will
> make it unsound: non-OFD paths.  The big obvious ones are cwd and
> root.  If you have an F_OFD_SEAL_WRITE OFD to a directory (did you
> really mean to omit that from the list?) and you fchdir to it, then
> you have just exposed the struct path without the associated struct
> file.

It's the first one.  A sealed directory always has F_OFD_SEAL_BENEATH, and
then fchdir(), fchroot(), open_tree() and everything else that turns the file
into a path fails.  That's in patch 7, I should've put it in the cover letter
too.

So you can use it as a dirfd, but not as the cwd or root of normal software.
That's enough for what I want it for, and FreeBSD doesn't allow fchdir() with
FD_RESOLVE_BENEATH either.  If somebody needs more than that, we can put the
seals into fs_struct like you say, and then fchdir() can keep them instead of
failing.

> Less insurmountably, there are whole lot of code paths that use
> struct path and forget the association with the struct file
> internally.  And there is even code that never has a struct file to
> begin with, including basically every *at API that doesn't actually
> open the result.

That's why I left out F_OFD_SEAL_WRITE.  For a directory you'd have to check
it in all of those places, and for a file you can just open it read-only and
add F_OFD_SEAL_REOPEN.  F_OFD_SEAL_BENEATH doesn't have that problem, because
it's only about the lookup, and that has the file.

If you want to pass a read-only directory, you can clone the mount with
open_tree(), make that read-only and seal it.  In v2, mount_setattr() is going
to fail for a sealed directory too.  But you need CAP_SYS_ADMIN to clone it,
so it's not as nice as what you describe in your brain dump.

Thanks,

Josef
