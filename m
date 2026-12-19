Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675878;
	b=UoSPYJQ03dXVQuUf+DnzblREydpPP5XduaK75INWWiI2jb6l0wsaPkbqjKfTtjjKGHp4
	 gse+1pnfK//O7xcybtTZik/91afgy7iore/kDEzzzA3/NLJmnEwQLICmzlVuVPCrgZ6fO
	 AFLwNc6Ju/r4WUyFb+DU6Nh3rgNfTTHjLQ6ryVu7ViFhpBvOlWz3xOZl6kt9VkISpSa9o
	 lLfBv3vyzZezr7uArqSrKjH9GKjeVdeLwGlDeP1T3kgxtvATXTYnKql5iASxuioa0FDhv
	 HyA57dMHQAO0XoZRYEN+cS1/SFV48FWlrQphsCEl/bFv/sF08QB/h/aY41ZKamOvw1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
	b=EF6IDnxAWxvt2gnSuXz355ehXd8fcJQJKQHgZcMmZsURTa8lc9afQYA9CdPmTFeslp6z
	 5GoZbHtw3bOHyNVPannqQgzkHY3ahdhkqLET3BkTsmbZeKy8n1Hx7Yfebj0vxR1w22Pda
	 AjMznpfemB8+S7CjcoYOdseqMW3ZBCj+Lj+0ROhtY16RHvAXKKLPr9mXeXT9XdUFgFDXa
	 NfiC641xFR0IV/pQYBdXbRHBqqT+E7QMcW60VtUMMj9QHFxjvxIFNvHZXeTIasG5lWe2k
	 9OfiUeCYE3PW+rSMkgPe2IUnvPB6SK46RL9zndr3ja3VUBFYCpDzB3rOYBux0AriVxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C117606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 10:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C117606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681df432936so49001d50.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 02:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675877; cv=none;
        d=google.com; s=arc-20260327;
        b=NDlwf9pK1IQ415KfLYPRIrGGZAt2DkgkQq74hM5kb5YQaNJhHgy9sqvsUfcqIvE8lp
         HIf6+t353UOZKO8YD5jqlk2uxU++MA4HKUROZOQbHWpTHvUJZlM2yx3X46juomJ/lB+0
         4NdYEE0d0pWSzNrEed0QvgBc/koyWdDRjTeVVagtu4lFE6iWtQSn2FO944UdaWAWPF3a
         SrzJm8vGR6slB3ee9NAIWxq8t3IBl5A1g56xVug6XczK4n3HfDiCVkVKGM4j4Py3WlkV
         QKCh+sgbc0G61qVsJgoeAD+FSVMKKLywTbs76pB1K7sgb1j0YfmHPOs2x9ofaQ+5V+wZ
         RHCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        fh=vrG25QHw8d4mKQFuwfN2UpZzqzr+Pjzf8qrsscsP3qk=;
        b=Qk2TwhJpdZUU0KTrveUDNMypYQQ9UMRESQqXM3aFvHbuYG3bLUG1PzoSXwiV9qekOu
         0xbdkCfStdV05M6h2Um2pyPDEVHHDAmreR5fXVAiUZvarojxfeRkx2gak2UBlIADGAIW
         Rn41txlu+ZBg0GqBMxR2OhypZU+iK6naCcpTGLfqusiW5KGNXylcIUfOg9nOXrpG51UR
         jukG/6s71pLWZdU3M57BKEo29PTnGQ6+xr+685Z07SCLDouZScn4D8m4s8sZG0QCCELl
         lv7O8xk3HiYHar5QJQqWRepXGOk7Jos0um5Y9bN+ggNnOyfD+jJ9w1Iz6KBPOfzcwVPe
         Fseg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675877; x=1798280677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=efLNfrvLhTt7/2GAWMEwLVOVeq7FbSsw5zGDSHXQv9C2l6j4rYupiaowV733fn/a9z
         OXrtdnbugJAtXJelmlspQbLA3AvXtBtR/FQF1pjiTAATLicYl+KGJPIRTMg1IeaVIB5A
         V+h5cHt2ai+JZxMr6FkhQCzEvPH8qtEE3fVWbX0ca4LKPTQjn+7DMTMyH/UBjjf0h7Ol
         Z5nmaA4YZsJUcRh2/vSgwDEiN029kTSxw99s7NPjEYID6UXupArlXX4dQNnMH78J8Wpj
         DCvTFrbRvY8v4v7t7cVez/5nqAe+UfK9OUnaE7dnOz9RBA+y804RgTMgIxIRcLisgj0S
         FnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675877; x=1798280677;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=XX7/sDnQUURqdX9cLxQl9PFu+4IbtqAtOCjKjAyOSMR9VrqJigWKs+8KxIyLmFxfat
         zvq4j+MOBy31SaabodmO4OsOz7Cx76iCPYNRISJGCgSNSomD5tSAM9WpO8mBoj7ykHK0
         wDpl1Fqa0r5tC4UtcJ9OR69MjNcb8NJdA+3glAywVjUOBheS7cqCzksU6FCijP7wVbLJ
         R3WbT5JCsiKDRN1HXlwd31GEsWuaHV7ruaQjvsRsWnfHxscO1EJr3X6jALiT5B0Mmw8X
         SGp/103JiWmCOoyiKL5Voj5ZbwSt+KzFPzEd6xLmPHshkxSUrXaeVWR8QAPYHfeYpcpm
         b3Pw==
X-Forwarded-Encrypted: i=1; AL+hErESWCfDk2hn5sVKlTvMsvXXlbedfhey14vPFFTshwFNiLpDhxLS9Ci+MJnwehpNUmAuadE8oyomtjXzqZ6W@vger.kernel.org
X-Gm-Message-State: AB4q+uExiH9W3xG+QruOv7O+uPGMYWkPYQ9h8MTgGZA9M9MSQKrjziPk
	HN7wDuL7o+hv9uS0emf81GY0QnRa4xXzWMyigoXdYSVLWdsSbV9FL144hllzOhi3VxuKuDzIybN
	FW7J2Sust0B1TSOz1wa3RQsGJyOfWCmA=
X-Gm-Gg: AZFdTZfqkgVSwgEHdAQf/ecMjtY0dcS0pDK5mc4WkYzVRuX0sZ0xA0/u55rQw8W8n8o
	CyHAG0lN5I98VpHlpF2bl8OjV+g0Ul0reA0yVQZLNazC2TH1K2AvcDUImnnFEGOOzAIY8BKqXuC
	HsWAQ7cP8y+48PjgE6E/0aKjzcdLYYNS9RE0ceYo+XmJ1Of/zE4Tus/Hwcf1wjjRX35abzNFaJ4
	VjLrnNtwVcDBVEz2IzeG31Wg5NMR3GhDZVN4gJrCvpzFBTIGmBYntdxUsmFU7VmbI49xrSJTOCX
	4fP62qaTR3RYRQIY08R57HqmsMAn3AvuV2Qbj8QuVfZWsiHWV4Rpzlk1ZyDNzdebY5kelIpHlNV
	Er1ZKrJ8o1J10ItiB++bqn6H+Gf5JTIAgnVeeSsZ8RgtqPUy/bwzlGsTuVIo=
X-Received: by 2002:a05:690c:6893:b0:8b8:dda7:98e4 with SMTP id
 00721157ae682-8b8e4e91dd2mr4125707b3.64.1797675877304; Sat, 19 Dec 2026
 02:24:37 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
In-Reply-To: <20261219061005.GC989762@ZenIV>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 18:24:23 +0800
X-Gm-Features: Aa3M54pf4ofRvKRW75XZRsXjv2O8DEI6Am67js3Cb65fXoz39zJ1XvLupOS05ak
Message-ID: <CAAwbnpefqAf0irumN9VbZEitGeNv4-p+1x3i9pg-XbTdhLKTqw@mail.gmail.com>
Subject: Re: [PATCH] fs: defer filesystem inode freeing after initialization failure
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:10=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
> Nice catch - normal use of RCU-delayed freeing is for access from VFS dat=
a
> structures, but filesystem might, indeed, use it for its private stuff as=
 well.
>
> Said that, I'm not sure that making that thing conditional is worth the
> trouble - we are, by definition on a slow path; securite_inode_alloc()
> has just failed on us, so avoiding call_rcu() in that case is of dubious
> use.   And I'd rather avoid breeding slightly differing variants of the
> same logics, especially with ->free_inode checks in the mix.  With uncond=
itional
> call_rcu() it becomes identical to the tail of destroy_inode(); I'm not s=
aying
> that we should factor those into a common helper, but...

Thanks for the review.

Agreed. Unconditionally using call_rcu() is simpler and keeps the
error path consistent with destroy_inode(). I'll update the patch
accordingly.

Thanks,
Haocheng
