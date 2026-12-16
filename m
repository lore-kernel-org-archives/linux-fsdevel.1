Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458827;
	b=ObUGuzzxytglPo3ut5l3gQhDSJTHTJrbFyJ3qv1NFluXkm6ajHBedDOxrYSKCav/O6jJ
	 Hh1fU+5cpKptkF4kGGvapTWfkRi/BpLIkjJ1cXkupNYbXDBdiWtNIgfABc9Y+aKAtfKS0
	 52xg8hQvGtfUZVIiv5edlf7nr4W+dXjGAsRY9UWeozBVweqzfvmt/W1HcAefBs04sV59O
	 5krKT4YeffPj6CtnAemTCp0GrfbRgk5BMrkNagNztFEvQekooKaMo8GLpX3S0B9G1In+a
	 umPsG3I/354tdVotq/U2tjBiJiATabniSseEPYr9bp/cqg72WTx5+moQ4ntzOIU0+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458827;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=aStpeYV4xtOFDb/GqGrRckEvumfu6zITwe3wsHODOzg=;
	b=DmK45/8VozVqtavdICZICRR7gqhFro53u7pzMU1H4oGmAo1IGQk7Tz1MSWic3AjV4S1M
	 jFsYdYbg8SVptNyabpwwQ82lJF2Tlnr9jRxnFwwCFdJpQwX41P+WXkacsEeObDx6w3/8K
	 o3gappxg+Zp9rfApaHpa/ePsHPiInJt08321eRtIYiFzShGbsKHbsY4Zd4cpaL34qCtDE
	 mA4p4mgyt+bgeEFpIar9APuWVviDf5o+RQmav117w2+N71m/tc6S/ppobDo/EqPlso/+y
	 BUabV6uiELK4TOwyBbUnuYZxOET5S+WVs/u8lWoIdEjyUJZ+4UbmYxX6/ajUna9ysCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="mWzk8Q/o";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wVrvn5vS;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC713606A68B
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC713606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=mWzk8Q/o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wVrvn5vS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id F041C13802C6
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 17:07:03 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 17:07:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797458822;
	 x=1797462422; bh=aStpeYV4xtOFDb/GqGrRckEvumfu6zITwe3wsHODOzg=; b=
	mWzk8Q/oR9dNM/T2Iu0dvdNd6auO06BlHCYh0UGlY3zPgMiPFUwLWG085DNix3bX
	hSuPbPOQC7l0vY+RGlFPU7cujkX5izS4ZrY8r72lBzOLYb2dVAJKMTFJdIDV4ZlB
	FwROgjJkZrm3PDlGEPUVEEJ/RqNGK9OwsoyJkUb3xb/CDZnAJiKKONYaIjcE2Ua0
	TR0+3bwdRMTquuUZwfUUUk9fQRFkNddVhqFrxS6HGAUClbxM6/if66CZDvSuum0S
	ef0mnoWEfcHqEKQLbppdf8MmVTpr3F8gG5WRUxAQtp/mzoN2te8VyQT7HEjnqa9t
	a0fiTOcuhccCxWbazU74CA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797458822; x=
	1797462422; bh=aStpeYV4xtOFDb/GqGrRckEvumfu6zITwe3wsHODOzg=; b=w
	Vrvn5vS/p3Ne+r9wFBY2BWqywTDN+nobtgjoz1hy8yZrtWdkc+5K8Y5YGhxx8QSb
	eQNwNb5wjuDvLYlDwK2exlQLSaeFBSET6/ZAkvKYvFcPJP//NxwYJ4kCzjw3FnhJ
	MfkYlzl+NBJ05XkriWo1vwLANj7+UUUSrdygG0MBkKnTba+poloewqCfOQ2/95fO
	wMEgnBQV64XwlcsBb4BGjAJVGRWHdGSNhdIZ+afpNhi2ShMPhSSf/1V062S/ySAa
	qAtnlrDI5HCNNcvgpw/rfIQrLohcbgr77kLwoeDBQTtRlPeMXM68TWcuu/OHjSLf
	9kn+E/WNvqxTwaddCz7zw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797458822; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Q/Q1prh+eTDD/J/XFpOaZwZ7SBvBKwvbZPjFDil/hLUlL4t
	wshRITQvfclOm9GXdRuWVM2BugDolEjPSpOeUfw2ViJubUJArcadulHrhRvQG3Zh
	fXQ/fy1s5CYpN1bU9zexXsO2D+2q7cIqXN+sybMjb5YMI0lHj10GOLGG50Yvfc0p
	zFyVl7a6Mo0Y3kINPaEuI2lUCwqPRiPTnS3PvIplyE8B2Nj79iK/9n5sDX95zV4y
	RwYQUoyfOglruM0ESmqci8eJe0I7rjmFgGzzumK4ekaiYWBOoDU/Nr542PJvg4hV
	N0lfpD861VRvYpi556ThfmROHy7MSIB6SH/wWOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:j/PGjGj4JP6AKe9VsxYw4NyGZnEGxOxSW/auGrk+h0k=:qczib2RKh5LAwDofr4y6NYbcFSaFPK8GUKTo/iNKG+Y=;
X-ME-Sender: <xms:hQsja6ulX-sxYNpmhslj-tsHHJajbUOvY6iM1l4Qvi-4fKEF5P6G6g>
    <xme:hQsja6T_wwUTH09tAoQhlzsl1hCSX6bgUMbF-Efc9zsdZvYby4D_bW7ykzxZhNQ_k
    17VIZY5Xp2_72RAq0xUjfWy8AGCrab6TDIswJrjHelf686uCxtTDSQ>
X-ME-Proxy-Cause: dmFkZTEsM9ls3IU4FLdN7jX8iLuH82HcBaj73raMNALWGiCfbsBTpkOcEZGpWSxS6W37mS
    7l6ZP2FIk/dREWMGoVbQIup0rahAHYXCSxW+qhSDTCXpLOtXP38Gp6olwxrk4gWOGo/19h
    yOUFLsNUL5aVcfnjY6pb4Fx3qHUshzYXnZNiwwg7SiI6uLeCz11lfUpt5HBYpIpoMrL2b9
    d0WeIL5z6bGwWmo8xroF00+WNP6BQ1SwdOZIfN6M5/6VlXn/l/0V2FPcKjnMzAmIsZqy8O
    sKoZVGisrrIX++xDZC7SJNX3bjjlOAsUiXyTGesRrKhv7g1heyWWViI15YheP6NN0z0epN
    UasQ4JEpOZN7m2hqfJqvM699ie/n2DS6Uh6QfwinUOzMzgzjMhUPovY617MpFa7vkUNtQy
    4pudHo8PBJoKfOMsZCqogsJH7a7yDgsEIbFJqVIaOLt7FD/9qFX0I3VnvEfc0rBhjumYzz
    UfzopAVud0J+tFy6sOEypMaAPgx59WyJQKsGl3aW2VuTWHr5UeUVSYGw4CHUVXm9lX13Z3
    Gdrjxk2/8xCF3p6QpeczNECmU7NmxGSMPgPpDjfj3F3fgeVY8Gd7Ixcoh2oouY0CMJeBOy
    BisXZt6Wp84cy4dJUkbANk6g2nMWR3f/0DFrU1riCQBOXUnztIjKO7/+kQYg
X-ME-Proxy: <xmx:hQsja57sk-dWnxMNwtg18_IZkTz9ahwAwPdscldaLPsAf-tQoVNybA>
    <xmx:hQsjayTSeMSyeOyfMyDrPgwiRsj0CGTWeALupQf3QbbFlQoQ_OXtxQ>
    <xmx:hQsja53XHlIqPQomtgYkK49VcytI8In6BhRyiPNwRP5OCAt5r9aEkQ>
    <xmx:hQsja54jAAtV-IuuTO0dhhAoUOU8e7lI6UcX8jJf46KYWRt83c_s-w>
    <xmx:hgsjazU3uff1s2RwUPNof5eujG0M0gVyIiYgm7jIWYvFMgbQywLH4RZC>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 80368B6006F; Wed, 16 Dec 2026 17:07:01 -0500 (EST)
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
X-ThreadId: AaL02cyoLW3g
Date: Wed, 16 Dec 2026 17:06:41 -0500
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
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797454996.4f95cbce3746e521@bacik.io>
In-Reply-To: 
 <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
 <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026 at 12:32:30PM -0800, Andy Lutomirski wrote:
> Doesn't the fact that execve doesn't change it (and setuid doesn't
> change it, etc) seem like a further indication that this design is
> problematic?

You're right about execve().  The new program didn't open the file, it
inherited it, just like a child does.  It already gets a new process keyring
there, so in v3 it'll get a new cookie too.

setuid() should keep it.  That's still the same program, and it did open the
file.

Thanks,

Josef
