Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602878;
	b=2TgxIpoQ+m0izr6/SyQbiwIyaHmTryKjvc6eQ3ZsiOx78kNAqiA2zTu3ucSk5LFWlpgq
	 jb0mDaqHVXmX3f7cBWt/78MX4NKsL6hFJrxb6bGxnSFMhyvxd2XgDG4YhcCfe3ZtqWV/9
	 CliNOoWQqbcdPgF5Iuu2SMapv7BO5uyZRMXZ0qz1yt2UhHaUFtgPEw4bUQkkFABQfedtz
	 3tzSk3DM0xJv3DTOwN2Tj+qb93emKnrSSNLXgMNRsz95WIrvKYAeh/0eBW26AhKPBcpKc
	 9yF/xxjp/5Mqmrc2seRAC6XPNeP6nHgNG3nMzz+lzElM2oBDIvFZx0H48jPdE7ZNPKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
	b=BU/38S92VnxyAt4X4gNPuCYgJSH1aA40bARNr4LTyXP+JdOAx7ZeWNrzqTCIYJHIcsrd
	 g67A0RTbfbqh7HCbQucYzY1p+TlZnHiwARku22tZYn4UG4brZAxe2uw93Dvv/JocfKXXa
	 LIkYFmtdKqr8RalF4h4E/Hqj7zPF8DyXL6xzzti1U9ooT2GfzzRGNtL2nWluwWAfJIHKw
	 2GzdLtgsODF1hjLbjt6RWQeGrYRpK6HO1ejk19zwoPyhKSFfl3sqsbrH2Z4IuiDMD7bVj
	 LoZAN67X8gB2r35a+l6f5aDAqx/vs9kuPl3YBgDbqamB8q6n2kFDeAcFxVOexxtAWmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385B8606A339
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385B8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2861847a12.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 06:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602876; cv=none;
        d=google.com; s=arc-20260327;
        b=lirUCWZverC5iSrT4K1Q+3RPJ/41TLxXQPb2odmG1U5nuIRlQjvAmfslC03XZUCWJY
         XXASD9fO/mCoCrSp+SKnE5dISJFwIzB3eSBfo/38UEyZxoHZLWRexwwOTZRSrmKLJSUR
         URMnBmOs3UPP1Ueh77FJz361k5KwKVrcfCA5uoR/VUpjoRrBxV6Ki+q2v8URNotx70pw
         DfhvXjeOK9PpYMAnMQ59B5qccEKpZ+0tM9pRRur3o0l2ZfuMDXAmzSkizpWKOXp67J66
         EO/zxrQSESqHnhU51ahRDG6Fv4yWS+XIurew7xKJSFpXjg+IWiayWUa5YWIHx6nxfQbH
         yfjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        fh=9HCArEdNcL/aZ3uQAnTHy7KwdbjIyyPrIhQoiTjxhxM=;
        b=Gqa8f1lmgb+l/yxhm1aFREpYd6/QdemDfe4ZH4Txin1d48BWm4cteOi266KkEhovMe
         kjsISFcUSo+FzvBlmtfjdE1hcM+nZe5jiuBH1HZjCtMFpBcj8sAE1aBhkJIhhPEeP+ch
         9P9AFQsYuJgs77O6S2MG8YI/aJkY2jE43YJuNph/6QPplO/ED88jlyJ+Alsag+N6AqAy
         GH9xFqraMWZMP+61i9vSeaUOjFabHcLjOSQ3FNQsupZhR38ykXyvU5dlwKF3DKwn5cwG
         zVhcCk0ACAyZX4lWe7yWzwvCz0lnHpMAW/1Dev/u9rn9xrcq3TDK7UDA0etWxpRp4qhW
         ZCnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602876; x=1798207676; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=nATZc92EnocClD/XwAOiM+wGll9dk78+VE7dJTPx2C8e8Jy0KTkbU+eOfV4WdcfOiP
         B1rMv/Oae8XMBpzP+Ricw0UFDATZau4ZI6yQABwUbpZoggCjGq8yCRBLJIX5PB0aumj8
         4xJmyV9YrP2sba1d/GMNOWR3OtKjbx24lMHPyKWr/44XI1Xmm4WVewb7pLdY07NkL0DL
         vBWp5v7LNwiglwjEodv6VPCYJTqS5WdVAIRTdO+6qKi61h2yP8MTLodmMs4rgDPLvD1M
         qg46ZkH3rzPydLbtpusD+sBxrgjxvYGQ8kxvy3sv/eYq5mMveCxjQIzY5BIMXhPRgHlv
         rMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602876; x=1798207676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=pGWcfp2pg0AiJpBquDu9iWP+nFjw1KRKlUPFCatXCMLPsHwL1LuHKIe7/RkkqvIiRK
         3Bj7Hu5w5xZ5COASGXo9qsu8e7vc4w3SCeJlci5QWERCz3o13N8RdXVG1UStncWcYGuu
         Zz3HRMw7a4qM3c1HQNK6X5tNxX5pXpvg91U0rO1qJbstyKtusQ9/80Uwnmh3Am4yyq8K
         YBCWeTUTW1AT5OXc0ADZskm8sCgHxIx5fBkM2qAcW6q5u6Ldxc8zlbt/tiDsmX7hkdyl
         RIYyVYm/1zaw2GOpW+Tfn5gZITj4GVN9mfUW4KjJ+lA7G+TG3/ZJ0PuN3f2AhRhdrSrl
         Acvw==
X-Forwarded-Encrypted: i=1; AL+hErHxnBZA9e4yy2UW1wC2gUJ6k8rZE3IUPlraCKRPXR+rhzoJ8Ly8w3fu0nqkeKg6IFEyp3rD+UkJtu1IrkxR@vger.kernel.org
X-Gm-Message-State: AB4q+uFcxRxyZSxVvP3OrU8MNhDjyNYUaf1ugkhfbmUiaB6l9LAsD6i4
	Q97Pfjypkwbsqv6Qd/34LmgzRTLWr533RO3VmksdaSA/UgMzGoH5FhvUgW5ilMr+LoEhZhG1Ks6
	RbeGMLOEDAi7Ah50kkiDa27DK7GbsPuPN7IZ3wXggaIG9
X-Gm-Gg: AZFdTZdaXf8ampsXCfG/+Sy9KQD3oKxfik8uWrLQXGI/n8fk92sngz1OBt179ngv7eh
	/jfcDQNx0JwT1o/EdjNXaJ8LPxxUu+NKUvNj4VIVi0UFevkqjtyD2gFUlNkXSyEUQezQqM+4dz2
	t9mdG+pzH62Mg8/iBy0Fr2rEqli0guHOEZAvX0Ojy+rKbt3xHIV1llPyv5KhIV+mG7wmV+ouyMO
	FGqZNCrX1X83qgWrFZGwB+1ILwyQY6q76MipJA4SBrwgnOnOLpTFDwG5rjQPKKjQUsJm3s8/JYG
	o9tzzHYBQomzlUfNNQmNDmllVyMQQU1wh0yKeb9dUavkBt6p6oEjXRXgeDT0JYwvMRpx/qnJPPw
	I8CG0ao5VXObXrHS/nxM7zAGgekYpdDuKcJoBvdHQ3H/NZGvX75bX+h5ptg==
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6cb3576d1a2mr3478745a12.28.1797602875951; Fri, 18 Dec 2026
 06:07:55 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk> <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
 <20261218131037.241c32b9@pumpkin>
In-Reply-To: <20261218131037.241c32b9@pumpkin>
From: Matteo Croce <technoboy85@gmail.com>
Date: Fri, 18 Dec 2026 15:07:19 +0100
X-Gm-Features: Aa3M54oURwoZR1sXTyqu1YY3szTrryov_C3PHEOo5v2qE400s5eCLn9mKB3V1Dc
Message-ID: <CAFnufp2BCnVdH6szJgNbP2r62wg9OPFwi6+D8s5tPw7EgWeovg@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: David Laight <david.laight.linux@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno ven 18 dic 2026 alle ore 14:10 David Laight
<david.laight.linux@gmail.com> ha scritto:
>
> On Thu, 17 Dec 2026 20:23:40 +0100
> Matteo Croce <technoboy85@gmail.com> wrote:
>
> > Indeed it doesn't, aio and io_uring hit it the same limit, just I
> > don't have a real program doing that.
>
> If aio and io_uring don't enforce MAX_RW_COUNT there are a
> lot of other lurking bugs.
>

Hi David,

sorry, I didn't explain well, aio and io_uring do enforce
MAX_RW_COUNT: import_ubuf() and import_iovec() cap the length, and the
io_uring registered and provided buffers are limited to it as well.

What I meant is that they go through the same rw_verify_area() check,
so they get EINVAL too, but only when the position is within
MAX_RW_COUNT of LLONG_MAX, because the count is already capped when the
check runs.

The 1 GiB case is specific to splice() and sendfile(), where the count
reaches rw_verify_area() before it is capped to MAX_RW_COUNT.

> You don't have to look far to find driver loops that use 'int'
> for partial transfer length when breaking up a long transfer.
>

The patch only ever shortens the count, never makes it larger, and the
MAX_RW_COUNT caps stay where they are, after the check. So no driver
sees a longer transfer than it does today.

I'll fix the wording in the v4 commit message.

Thanks,
Matteo
-- 
per aspera ad upstream
