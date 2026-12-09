Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834188;
	b=K9n4CuSvXfycR6RBUR4QbVSPJMqGTuXhJ81QA1IZMfG+/lUD1B7e6PfXa6gelhsMhS9w
	 XYzPEPKiWsIRWbTPWvJEuhJ5Tavk93RoWL3E038Z2kZa12EXsJGPxQ30aucyIUvYIOzd6
	 fVrXEqb14iKtjhRH/GKvlXcgfWNeqMH35IyzMVjTNh2MsuQVgkidiFs9IAaHZRV76YJQ1
	 lUnvbpj9Int+Yqm83PqSX16gr1tBeOJumaZxNwpQkDPVqyC6Kgf/2QVoG4f9fcfZxX/vR
	 BnqQsNAPUrKiBmnQnzbsGx/CMHlLCKdBoMzyudYBN9S8hQuTz1WRp258zHKxVNX+jKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7x3adtKxg+ceEIfA0W+cfcJtkvzxSK7ziyOoDgbkvec=;
	b=IssY7C3DDiyjDvbNa58KuzngZRTAsdZVA19bMcX0eh3UOLXa3CHaKDuAfGLWXXjt3XKm
	 qUFxgNSDdMiVPpDrT1E5eHfO10NqtkFYW5NHIw+oazNW263Yghm6QrrOaAIQTMTVzItdv
	 LJgEns92RzcnsdECFMNFKNouCQKHCvw2sNTKOOXQHgToyGO+Y/dZhyHOr2yCmAxOnw8KW
	 8ncvVXU+CseRfaZPSW5p5Ww7vnrn01zpNfpxtY9jVc/khvU6xt7mtljCPjHfQt+22C8NS
	 AvK3u2xBUwjXq4ojv4/rz/EuzAOS664cbwaXWm1q75UETsa2fa7X5JjhyG3+ZPmcF/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="HPlgXG/0";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18697606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18697606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HPlgXG/0
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1324084a12.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796834185; x=1797438985; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7x3adtKxg+ceEIfA0W+cfcJtkvzxSK7ziyOoDgbkvec=;
        b=HPlgXG/0omA6+DEoylLYMBGxn9EA/QYM24dtHABOQknp46c6D0zsy5oGjHItJvd8vW
         MjPbKiRIruBAcxZUyEejSx4lIKDsdMdljejHiSS1PKfdGdCtN4AMI/Plbiw/UlmRLa8j
         nJR6dGM9eaQ8M+dZo273dZgtngEJRXQprIotg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834185; x=1797438985;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x3adtKxg+ceEIfA0W+cfcJtkvzxSK7ziyOoDgbkvec=;
        b=BxiyscfTFw5uGzyGwUBUcRDr8n8mKOE+0iogeqSTlGFcH0Sl1bXfWBLWXml6dqVsNn
         kB2SgrasEQCkl3qjyAk3vaWK1ITNjuMsECPp99CuaSOVMreD4TVXQfwPqCHaSymoENpW
         QCq7OfIw3JhNvqkxiG1U7dy6XhTzKPceDtPPzLKp4Np90cicnz033u1dHfjgNxv+EEPT
         beOiW++Vs/pNakN0Lbj5dFTQldSDvVIBo7mweZpoUH+KAdyZeFyaJoWLPK58MkbfzHWU
         MCDzgNmDlhbK6YrE4l5uVMrKKa00bZtTNci2gqz1UhaxYytFszlrwBBNAukpgranb6hN
         xKgQ==
X-Forwarded-Encrypted: i=1; AL+hErG5vGzrWBYgCX5qp3GgJQl25fdMilHf6jkkBuDmyOlowZLcxMJbJtgdEya0WMWvOcwFr7JYpoJj9vnAWZW8@vger.kernel.org
X-Gm-Message-State: AB4q+uHdOkyWvc5S71k1O5/KDCFJuOaw2xseVZO3ZdAySHl79yNAoLS8
	bBzYXC+OkcILyVwTj7j2chrK93pcr1wMxUJjuvRBFp62EIhgX2AHJZ1NbGaQ4PzdgFQCj0u8kN7
	vAs6tjBk=
X-Gm-Gg: AZFdTZdgyVF3XTq2N1bqjUbx50vTACpbLH8ehUARP32zJCKIh37o3nvPgn5lYYGLqV3
	rDqt68a0X0dgP4EgRiLiHNjRsZV0Rg/KTmrLuE1K4L8qW990tfA8H1YZU+uPVNVrGOdPQhGRaBy
	4Pg9SJ+euUNYuHwpyExAON+pJ0EAMw7vjAXjEymPbp/0cSGkIWz9Xx8lJMUR6sgv4T9TqNXpbGU
	HmuHucKuCVqYxeaDnpzDgO4rg8mwIDZiKvw+Z+z4zSKtsIUOd7Z3yJLHiiAFCnt+Ec8pYtnHS1f
	JO1bdpt26lhN7YRF7IlxzrNT+fDlTt99BJie9iU8IMXNSmFgD2cQ8Skqtw4mSsad0bDTajzXniA
	l4TUqhyKQ5R+tn9BctcMTM0lVAkeyXbqYpK8LYQV75uCP4S5lhKxZTN9SOa6rhNLBAyAI6OLGbT
	Yx19fqPyfs5NOQLBLnL8h7AYlFMbINg9FekPlgvsh/DDSX8vzbELq+wEJ+oKOyG75zpoeaj2/8a
	L7z1T5KcMXic0GSfUu0PFmmCRra/wdDxEL7Cyj4r4bqwiBJW6dpHzlvi5n1kCk1I2AW+Gg7VOwU
	YuNvTvRhTxiIrDzuaSsFcX9lmcJYRuXqGeZ475y+dPBHS9Rm+iVEHgUsUa/wD2toeBMBwnTCRXv
	CPg==
X-Received: by 2002:a17:906:fb93:b0:c55:8652:d132 with SMTP id a640c23a62f3a-c55961b2f6bmr203786666b.28.1796834185337;
        Wed, 09 Dec 2026 08:36:25 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d997sm93300766b.70.2026.12.09.08.36.24
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:36:24 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52748f6330so174411866b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:36:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlm665RNd5qLuxTTs+PYl3gkgIJeZP4vVz+eIiGeb3rI3u3+KDHkODMqMB4dpFlN7WNEzXghgLGd4IV1MD@vger.kernel.org
X-Received: by 2002:a17:907:96a1:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c559616d188mr267270866b.25.1796834184468; Wed, 09 Dec 2026
 08:36:24 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=wjxbxwWhrnkZhQSuuj4e=+Po1dA7ae5mM4VLuJiMqcQ_A@mail.gmail.com> <20261209-frisch-bleifrei-bepflanzen-3855bdb797e9@brauner>
In-Reply-To: <20261209-frisch-bleifrei-bepflanzen-3855bdb797e9@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 08:36:07 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg+_bCfOzGG2jVjXYi33FjzzaPKbPgM5fqqCtSH6daGpw@mail.gmail.com>
X-Gm-Features: Aa3M54pJl7cJphYl-N6FJcMDsR9std2cfmS9e-I6WXH74IrDy9qnsX2jw0o_1ew
Message-ID: <CAHk-=wg+_bCfOzGG2jVjXYi33FjzzaPKbPgM5fqqCtSH6daGpw@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 08:20, Christian Brauner <brauner@kernel.org> wrote:
>
> Did you see the part where I added an _insane_ 32k per-cpu buffer cache
> to not regress the empty directory case by ~1-3%?

Heh. This is actually code where I don't mind crazy optimizations per se.

... because when I was doing my conversion, I was reminded of all the
nasty things I had done there myself in this area.

Like that whole disgusting unsafe_copy_dirent_name(), which finally
got removed in that series because it became stale now that it just
copies to a regular kernel buffer.

But yes, I do think my series is a bit prettier than yours.

But that's partly because I was happy once it was basically already
outperforming the old code in my rather limited tests.

In really core vfs code like this, I don't actually hate micro-optimizations.

             Linus
