Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151165;
	b=RQ3s2id7l7E9A3HJQS3jyJeU1RuyQRQuttxACxcifv5pJs/r4dyudIa6kBxeqwx1G0vT
	 RfJF1yfI2sEeaM6+38DHkkTB7Q6SLeAddeSaWVlJUK+lSWqsH5MAn0Zpl6ewF9QyA24Be
	 LWPkvtx5QZmQMVT/Qr8KicDXUPaRxiuB9+y/Lcx2p8m7ZD627QLKlPBQllkazC0jc6Wq6
	 0IKUL1bGYnY3cE2vxx4mp81XyGitc8uputCvN6IHZcpzICFRvCZzymwAW2q/uGf301EMi
	 RBEaobQzpm8YJ+BG7C8qoCaBsKPHltR5mIdyw99zfJZsbAFrSF5g/m42ZVgx97yyIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DA+6lpOoOhf9H2kRDBueKajy3DXLRUOTAYiqeyVumQU=;
	b=OFMR2GNyup0BQvVSNjhbt8jL7KXZ9ozcjEp+uZsiDZzxXFOZLllfKEZUk6Yq42vUACBG
	 32gj2Tyuh972hsktdj81/rLJQERHUK7NPLS9xiAXx0Z4lsUZx1bHm4l2mqd6IBkk1cIIL
	 m/yoFAAilHmgU2I5G+PzL4HdKUiIzQismc7oCtVbFg3oE0IYMfhkUlZr9pXWfnaTDusc0
	 8WCw36lGMaadVdoiBOGgMvCrILp4+5lC5t5axIK0eFf6L7U8gYlLbTImEH3v7+uI6WP3m
	 zSrQSzkP5G9J3TtkpWxlc1dRKY6uR3QVLPbE/PUFcY0dIbq1An4PSJ3u71RqB6nFmbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFahmMHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5B7606A31A;
	Tue,  1 Dec 2026 18:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFahmMHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6241F00893;
	Tue,  1 Dec 2026 18:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151165;
	bh=DA+6lpOoOhf9H2kRDBueKajy3DXLRUOTAYiqeyVumQU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFahmMHFbx8De5tXbw20NkYCOzRgk6pkxzTAN6cntgzpWDukjvermfKc4FzKzLaxG
	 Su/Zg6NRS2/0kLHQEN4cn/3hjEA9Op8K04j4pHsdca9zcSnqXY+Ww+eYzQj/YEPIQJ
	 IfTABsZkSZclpXuS/yfvhhOwyJfkXmMYmSmTroIVftfW1BELoOouO+R/9uRPH0UEYj
	 AMZB0/9GxHeNwxZrPSjXzlNbTAbJr06u0UK302G551vOukDQ4hgfOqw+18JUhvrDQz
	 PHiI3nTrix5M9/nbaTLRe2Dw2OOsdb0ihYxQWWH77z5Mnru2HYE3ckj9EDV9DQaofQ
	 B2c5KEYEqrHmw==
Date: Tue, 1 Dec 2026 19:52:40 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>, 
	Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <sergeh@kernel.org>, linux-kernel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, stable@vger.kernel.org, 
	Ozan =?utf-8?Q?A=C4=9Fdepe_=28NullSecurityX=29?= <agdepeozan@gmail.com>, Forest Huang <foresthuang3@gmail.com>
Subject: Re: [PATCH 0/4] namespaces: close two ways out of a chroot
Message-ID: <20261201-rauszuholen-weben-rehabilitieren-d5fd5b11fad7@brauner>
References: <20261201-work-mount-empty_mntns_chroot-v1-0-070c96c234bc@kernel.org>
 <aw7mr86BeyAbq64P@hallyn.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <aw7mr86BeyAbq64P@hallyn.com>

On Tue, Dec 01, 2026 at 09:24:31AM -0600, Serge E. Hallyn wrote:
> Only thing I noticed is it might be nice if enter_jail() didn't need to be
> duplicated in both tools/testing/selftests/namespaces/userns_chroot_test.c
> and tools/testing/selftests/filesystems/empty_mntns/empty_mntns.h .

Yeah, that's a good idea. I've folded enter_jail() into
tools/testing/selftests/filesystems/utils.c.

Thanks for the review!
