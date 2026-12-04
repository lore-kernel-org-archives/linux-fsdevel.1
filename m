Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413686;
	b=CPyYH1Tx/bK1POxnd20xND41lMW5ZXQ1480ImqiaIC50ON3GVc7vWRtEM93oKl5IaOcP
	 5UvQ86YrKsg/3ZI9i4FuJ/g8FRmiIdOG6b9uLg2giXYJuskbBYwD/0vhKLfmCbmqqZagK
	 6hxapDFZB2U1aRtBL+WpFOCMJfbrzWi170UH971z3hxco8116BCMGsWt7on/C1gOBRZBX
	 Yf5SHlGXAMSb3rksVYLhinyJbljP71NNyBkVgTJE/mCbW36T872+C3PUZ0fjH9GT2kYRi
	 7A475TrKDbaBBUlHbQyTB6C386xSyfKfQsT4XsHzYd0F+dUqBOWUvBnwHuMmaTJ7R5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
	b=eWwoQooJvWMOH2E1tFq/bpOOwJpcAEK2Z8duil+oGwT/N83K+LvJbsBFo7T6N4JL2oNz
	 AilGOL4QdgtkewCM81826F7KX6f0PsobwcigL3jalBEdYsvOlsjCe7SMgRX24MWIv5q6B
	 94KGS4Xa6BZOXGXCyNUn43Vp5/31P0S/SVxls8MH/njt28zcNwSukwEkakHtZcjho1WWE
	 l4LqFpxhElqzFrRtaYB03v+e4ue7gaF4Mc6BB0PFIpTllnt6Sddza/rzSASjHNHDu1QhX
	 ySFZuUI6kMaWw2mAjZKMbc78fUK+R4mkwNtNLpoCkCPw1b6mpP1MhrCKgLubocoD7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81193606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81193606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03f3631b2so9511675ad.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413686; x=1797018486; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=q5IGlpoc2xFLE5ZHS85k5rmm6Z2OfWKYt7Jj4NCPAaIs37SOM8Q8KpZdorpnBBWta5
         SKXGasEbnh1NAbrKoSdpCxIjY99QZNzz9K/R95fXG5MmXBu3ZVd/1l74HlbV7mxDfKUT
         2SlJRnjRnCJ4zwV1ZMAz8lBKbP3/qmN6jXKM/lqFMyCKtHXIBBe5okfIFXSCWH3pi79s
         2VFAXGQlhLcEUtTfHmT8pf1kKn/6Wv5mnFw4nGQL8Re+3pszK7muSMpn8HRlOoDBXkqV
         eox0PT+KUtdqonEHFy4EgR1cVLJ+ZV5xqBIc0wdDvld4hGJ1b7BVutjSMmZeAcX20LHb
         RWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413686; x=1797018486;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=XK0u0mARinnWUUA/Dzun8Xh+tGhfZJKAmamOa6X/5dGXZ9Sk4gv7mSbH5IorDtvttM
         FomGWbscNFKIAzE+L0F7Q0D5AdqiLa0Y7r2r5UKEwYg8Zf6BAyg+K8ebFxI4vkBngw3i
         4kG9DljA/1y67xuWZOWOZIYk4MXtKartd7cY2OkvLYWW8Oul4J2ur+oXFoLQJF4f2Maa
         xnaEnv4z5fF2XELCT9VX4P+AB+rfoOZ2I0/chw1spMNbtEBjkt052Z0A/ErtR8HnErlC
         2aEBgHxCjqts+2C5eQ2uGGiYLJMXhlbWHxodMTd3HtBTwKCl2FS38tjX2fhzXmF2GmFg
         iASA==
X-Forwarded-Encrypted: i=1; AL+hErErEx/C27bQsRnUtoGwlJaE/UMPQGABzVyYx9YdCgthYOVKAjCzDAs5VNB+zRrRfzz0hbHjff89WacCv5Vg@vger.kernel.org
X-Gm-Message-State: AB4q+uExPWIwKF01qHl8ChNf6egpQgIog82lY3Ia0NF+GgUnuW7IPZDf
	gr/IpPsfi/6NIsb7tKL76jMy9oE/M2gQellDt/ULp0oGOkCPLxwM5Fe6
X-Gm-Gg: AZFdTZf8HfvyfwdsKzYiz3qmLhvdYaxrE7VVr53KgW7LK3nm7PUb2EdY6vR0F8MLuBI
	O6VdaltwuX8xkhYY+wXr8KjGsy+S6mhdq7vRdg2MrT8e02pe66zJREMdwUP+EVg/DPio407I+5r
	MvYfKMIfknm4rLvETu7jp1aBB5Q2ddAyQ+BJ27gGE3cMgy3yVMMPlp8GYM6ymmEjnzWd5xI69a1
	IKtwdumYZbJ+K74w1q/RLNkMjnSCx9eUhSdwscOSzNjA27F0b3JswZtJ65jZ8nqC+r7Wk8YR4Tg
	ACHoHezDcEIqCZGE8SrNrgjRmNZjYkAl4UfqV85ZUIVF4zGELLJpPsxaG9tiZKEBF3aDeZUBGsV
	0GW49K6uupK84SSreFazgqpgfE76+RKRcJMFZJexA8uddlFcCWtNflfTUgxxZYSQoqh0fEUGJHq
	IBoxSHJkDL3h03mimzkxYXEyVfvWZdXdqjso4gTg2C/mMHH0LyYSl6Qwu6bvBSbEb4cXhEiaUst
	ruvui2DVQ3Gli4djbsA6o88RAvedFhC6YKy9PLQ4nwMQuzL0Dihdrdm6xpNtt2bBS8TxMZFWKE5
	xOdFIQ+AbA6v9UttD4XmOyIkt6XBQ3zQKEoVjfkav2+MJ7gukLgMLlbPTvfKItFachh9rTXohwQ
	ApFJF8N9g3pHdXL/sxgHsys0E4R2EkBRRHiEJwL9abn1fn8XWVHss35g=
X-Received: by 2002:a17:902:ce08:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f1ba0fe22emr23607945ad.26.1796413685409;
        Fri, 04 Dec 2026 11:48:05 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm17689685ad.9.2026.12.04.11.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:48:04 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:48:04 +0000
Message-Id: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "KP Singh" <kpsingh@kernel.org>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, <bpf@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>

On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
>  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-

Pls do not respin due to bot findings until you get an ok from Christian.

pw-bot: cr
