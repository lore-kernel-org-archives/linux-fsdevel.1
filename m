Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039051;
	b=FSs/dimG4mh70gO+4OuYuW5cWWf/J4XwzotYjJsOGZKU9+ti9+tl+SKG77RLHf4Ef6tw
	 g7KiHylOXYTuod7rA7Atv0uIizpsTmcqOJPFMN2vVha9/23MtqouOR7sBcpcN9wLWR6P3
	 ITpA/GAXKwwiOcZMHKBJkRuJuLFfbnTwXs/KWUp6dmneSvZ3OehtuUXEa6nIx1sR3d3bM
	 K60Bul9wXwFGeVZg2FOS64qt0sNvla76LXLvyNF/zMnw/NYyqPxvCChKdR4mnz4Akf1fn
	 gNL0UnXFAPt6pW4cfyVO1YvthymKgGHpZPNw5yIxm71GwPRg4n9SG29gIW1XmlB6jlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
	b=fV0fNgUWjXdsQDxarqdjMYXNaxdG0tzTt9W4EfcHCUCHxVK20PDLsUDx1W5qwyHeCIsr
	 AUSmHVNOY1iiJloqUbagM8UMCjFxFKmIXnCCghFSgliV/QTeSsIBjsTsNhyqDC+cohjO1
	 u3x5gEhrunH2JQrmv9pBmW1gqUn6Sl/XITxmBA5NzeIhefQ0tTU3Ps3h1nWKYAWaz0Q8t
	 vM7QIsJ16gKhtBPF0X+P7/IoGgD8UcjPXD0q6k2nnMUEJM2NFpK+f5Za8uCmtD3qAomkt
	 BLtwASDXFLn0NDqUor6T+ubZWK63adFQmJYRiGO93dMTNmBGAy/tW/LVM7a3qTHXjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C38F606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C38F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso17741945e9.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 07:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798039049; x=1798643849; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=n2RXlMplIbeg/D+BJnBVAA92eAfthcq0M5b6jc1ap/wR/ia6do21lhW2VzTFeSBwCb
         9MeblKzHO5iIAIVHKesI2GYTLXKyT/8dB/Rzot1X9Pa/MM2cEzcdFgL4Vao6Z6+5JRJd
         7lwd8bBCvfVzY1etDPh4tOFPmiH8TPvNIVrgl0jN9b494G9OeKlYyZ/0lVSBrSuMdWfS
         eq575OtOmPWmW5fSBnsHp6WHP4eBHd2qZL20sS+ke/Y1UlevLYZtRpeIDM4tgPa1tP6b
         /cmKxv0lcQuBDWXR4aAgXhMy9xmN2ZrVRQtnwFpGDf4SAabdD03zfF6Uguw7s4nWDFSE
         FVdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039049; x=1798643849;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfdgQXGIOEL3Gly+FoJxcZKPTgMTLW6f/l8X4e+oEOE=;
        b=vNxkLZ8bj03dq7NPbT0aJ6usQ4rFWinBr/ntzcCsfOQjgbkvN9fvcFqr7AHXKmUicZ
         oQ5walaFe8vu7ZTRy9d9X8Jg30xlZWxQEMMva2Te4QybkRDSSufuzoJ64KoIgoq1nhwK
         mujPbGePmNiAchMyxlVz7P14zLFQJoFoFQ6XdAHjomdS6lfo2QWsSO8Gb9ou6E7oULJM
         iOvoWTA+iyEAugat3xV71ACzt5iOADLfjP1g/9S9fFhTkKV+98yrL145Fx6gsjKMMyGa
         6zIpPt+/NEFpQ4qSMcZh+1hqTRqni3lSjHf17EpTMsfWVpVFdsVASnqCFodKehx+McVQ
         Us0g==
X-Forwarded-Encrypted: i=1; AL+hErG2JWdi7Rvji9ORuCkrCS+J0saog418vsv+jaNZy2yP4PGJ3xR4SOJ5zd1iB3ISdyVg1eh7nelFGD+3e+7D@vger.kernel.org
X-Gm-Message-State: AB4q+uHgPLmR5tHK5VTDvpbkYTAUpCIAte5XsnSSq3TNM0QadPeviapx
	Sm1rVRxupazD2bd7TFem5u3hDy7j07rbLk2vz7JYgE0r5gXU12ywI1x8hmjWsW63HOEd
X-Gm-Gg: AZFdTZdhwV8aQlGtrs80b6m4aGS37psbQtZ+bwzBRUKFMk0iJqDect8Bz+FzqOjOKHd
	V9VKwtOzCwdceMS+8Pq6kjjSE+lHjgl5Fjpx7JRFANFmzd+FcXFlnVO178dpUyNNd+EJ9nOq0eV
	hmQx0Wo/ifIPp8ug5kgUeVDOJ/kSOecr8XEASKwqzk3MA5OWd7j4l2w5Idbez3ezTZeVI9WafZQ
	jO+iuEU5/sIUZdtzJ1GOxTFCyNEwxfhCimcj4lPXuFqyT6NtQXT5Kf6U01SVthoXwK8cBNMKtsS
	OTyvFoNv0f8iW2RvbXWSPdyY4I1J9pPrkf0ZTZ+slkmA7zaWA1DOaevF/Ff5elwO5fLQUyOqcwF
	aia0iqEDknqvnOF6ROU7qA2FL7Q1VozUBbSzbtA5XKw+RqCvDOuisVuQvhVj/Jttg6tDQKerkbb
	v7dNA4cjPZgPtxntVplQR/nH3CE6YM/n3pYxjiTDmE+YZ3vMuwgT0d+WWYexx0axFcJ5XygZQMy
	Pu0LHTPpto3Yde0T6UYV5I6/i5t97W/1VbrgXIzI8fafTTI0GiUVykJYcpda1D47dAR2sUfAarO
	Nu7uidDnKt3n95MXgtqygg1ySkYOmEhqsY5bCBkxkL6oC1kiXDe3Itspu8VEW5zGLxo7/jc/bOj
	IoOZfOaLnuHn4bsDiSC6/k+qrlljL/GgRos/V0WTba7cDhgjf0RnlfudY1krN8Wn645bXD/n1jP
	yXFB1hYCO+Yk+Kql795ziZ6uA=
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr111107715e9.14.1798039049274;
        Wed, 23 Dec 2026 07:17:29 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:93eb:9a9e:51c8:7407? (p200300cf57139e0093eb9a9e51c87407.dip0.t-ipconnect.de. [2003:cf:5713:9e00:93eb:9a9e:51c8:7407])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm293814865e9.2.2026.12.23.07.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:17:28 -0800 (PST)
Message-ID: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
From: Alexander Mikhalitsyn <alex@amutable.com>
To: soovwv <soovwv@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov	
 <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn
 <alexander@mihalicyn.com>, 	linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, 	stable@vger.kernel.org
Date: Wed, 23 Dec 2026 16:17:27 +0100
In-Reply-To: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
	 <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
	 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 23:40 +0900, soovwv wrote:
> Hi Alex,
>=20
> Thank you for looking at the patch and for explaining the problem
> with
> it. You are right about the capabilities: the owner of a user
> namespace
> has them there, and that is how it is meant to work.
>=20
> > Imagine somebody privileged but sitting in non-initial pid
> > namespace and
> > holding nsfd fd. With your change it is now blocked.
>=20
> I see your concern, and I should have mentioned it in the changelog.
> As
> far as I can tell, an nsfs fd would still work, because it does not
> go
> through validate_nsset(). But a privileged caller holding a pidfd for
> a
> target that is not visible in its pid namespace would be blocked, as
> you
> say. I do not know of a program that relies on that, but I have not
> surveyed userspace.
>=20
> May I ask one thing, to understand the design better? ee8323fdc827
> and
> 0a5864ad213c return -EREMOTE to such a caller for the namespace
> ioctls
> and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
> because it requires CAP_SYS_ADMIN over the namespaces being joined.
> Are
> the existing checks considered enough for setns(), or should the same
> rule apply there in some form? I would be glad to hear any views on
> this.

yeah, and I've even replied on the pidfd_getfd() one here:
https://lore.kernel.org/all/3e4103cbcf7b76535e2f957762174515ef00f08d.camel@=
amutable.com/

And my philosophy remains the same - pid namespace is not a security
boundary and adding checks like this just limits ways how people can
make use of pidfds. For us it's cheaper just to forbid everything, but
we need to remember about userspace consumers of all this APIs. ;-)

If you have a *real* security argument why we should forbid this -
please give it. But I feel like you just trying to follow an existing
precedent and I'm not even sure if that pidfd_getfd() check won't be
lifted back at some point (if a good use case appears).

Kind regards,
Alex

>=20
> Best regards,
> GeunSoo Son
