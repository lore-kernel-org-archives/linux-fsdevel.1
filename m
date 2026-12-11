Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014060;
	b=aCVH0aAhZp+1YAEMCtHCNT9fFsoryuaSTfliuN9mGzlqpqzbYBreQp61ahCzOUB15Ia9
	 qC85Okpu0IhWO+ibM0eC4CEaN+ZB8DDUVdf2mUR6bvBoTePPrqOKlWh2Uf88FYHg8kO68
	 goBlpBp8w+ZqiB2U6OOgBae8Hdvy6uxKYSlPF/aAmWioW/Y9tRxIncJZxuWv8JkQsFHSe
	 KigvGxgEwVcBmx9qOjU0kCRqvhLoXZPBGokM64KCvCUvSMdY6mj+SmszFtr5+Yw3bssF/
	 6c54AmSXtVpwefhA27RnrVWNxuK01pOmApe6GD863moRFVBSCIiQmoHPZW5slAuPrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
	b=TPxIg8qjEIqe4JjaLsWSEkKH3gymnK5esIKbxOFAABtcBGxBJb1QHmLVgIhy7Wo+YvKc
	 vRM1OPY7pCfaf36vtPSzbX0vaSSyx4CCXWUBadKoKsNBNg2c48SyNlehguUoDgNIhHOWN
	 s333IdyPAxQHBbDfGlXVX0qJ79yvs0D73F6vtHjC9cfVOVHCWwVeYsleCSRmGIhjNn9Ns
	 /wB1szjvFf8hPyx40IS4VFV83LwLQkRyZ8tYBY/v6ugLndzENtOeVIOigb1FmxnCcyk8w
	 TCVQrLKz4J8hzLtL1GpssLgHDzSpxIHmc0inF9tu1j/xxpdH9+YOX/KXK1yPPw0Z0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A098606A692
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A098606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b335eeb340so12577257b3.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014059; x=1797618859; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=uAiRM9dYdmRb8i8sJWqNfvonwncfGMu6S4WfZROBiEEnwpgy5RlDMmjT5GsrS8F6TW
         3wHsnxDkb1Y8pCQwvuDnxaW1B34RUjS0icmBqc6q06y0jhqUvE/DHzZN7OJJ29bn3Ryq
         f+wF15xjIq1g0Lg2pUjmPqbJddLC8rD0i2Hn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014059; x=1797618859;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=FJCXsymlMZZfXpmhXtvi+TD0hKq+mdydRRF6vcPFlSOnA8tBnzy+wbAWdAss8bXS5/
         GOwQ21PrclTzr2gyqSzwZFUDwEXU3P2BH0VpXxlPmMGUG23VWOxWAmeS1sxx68zBfta+
         g5saYynW75UyZf3tYt7UOJUaUKci5bq4euWvQsiydF291Oj7vYkoJYu5HrJZsDF7HH6D
         YDOYr94Jx0OxRU22K5rurhao9jyrcvEK24q4ybN39i0a3ko7d/UlcZB9+xsBYQHXdwCW
         pfiOOrJ5jeNP2vdscfATxt6J3lU5DDI8F6bmu2q5zuxPJlYvHHA8ymZAXIID62K4tx9+
         g9dQ==
X-Forwarded-Encrypted: i=1; AL+hErF+ERH/JjQVSw72I2odvQgbOxE6n7PYBMv3hOZmDdN46CmkVIApZPk3C5WKmNIRNJuWuxM+KmKzWYvWEHOd@vger.kernel.org
X-Gm-Message-State: AB4q+uHF7ecYFsarc56RF11QREjtitb+at0uk4TdC63xy+hi/dVPteFv
	aOfRgf/C+aA3J2J9C38/dNqx9OQOvb8ZWL4IxB5HCzgUN4iqU3yaCH23SPELdlSEuwU=
X-Gm-Gg: AZFdTZe05baJNn4uy14TXBSrCgTmCLFYhzjx5SATWeeTKCTXezJIz2RJ4ZMtAx9qE8P
	VLRm6nkq1xKKu8ZLMHORAvXRz9OmPRQB2ptdT7rbVkxkeXs3GdBVI2jgkaEw+fMlTrinw0eEVGf
	DCMmUmJThYmoxfPBdV3xWvyrs5Do6/D7bjbV+2JWy5IdUhMHbRD/91VVolnw3mlL5J2SKd0v9yc
	AkPCOuAR838tGhf5B+s4Di6bW+eqQh/ljwsAw1axU+p9p9Fwb9n9p42aT/3fx5MhbCQ1HRJ8nkq
	uvdEEiy6zIO8X9/W2ziEYgKAlsXDRJyB/5O3orba/xjFjyUUTrwj2wCC3AWHVF68STzT+pe/M+N
	tMN3T+7RZuudBAy4HzYb4+T7p6CulMTJaGk9M++jcLEfhyxPq0JGyINDD1vl0u/Dx9ZZe4tQJQY
	AKVkuJoSXWK2gK1XoEKFRWGPduGD3Rh60M+FlPnN6shWs+nVsnz4u1tGsBi9Pcnc31jSxIk1n8o
	o2oR9Q6pEhV1HIkN1SRFe/cCYRt50a47USWxqEEnKlQbFlKZtj8EC/ar2pM4hH8B5B9Cfh01E1+
	geWH9thRG+wObKDs30y0lK1Oy1Bk8QA9aZYJx5TikEw9f0S9m1n9UD6liFoPcHsryh6RdWdeOzC
	1olYjBFVoHHgq9bZqDA0fnHJ3Qfss9fkx1l93d2gEfFr1ZA611E149j3xkUSzufE3vU2E1qzORs
	9Mk5D3+TMoeodpxdvcilSl9nILPvOUxdOkJeQxUF6w4y3+JaLB0MLbeitEo2PIrdsYsRWF4NAzm
	KLqDR8P1JULioGtz7o=
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr15737117b3.12.1797014059457;
        Fri, 11 Dec 2026 10:34:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm13872807b3.40.2026.12.11.10.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:17 -0500
Message-ID: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The current description doesn't say what CON_PRINTBUFFER does. The flag
makes a console replay the existing printk backlog when it is
registered, and register_console() clears it on the preferred console if
a boot console was already registered, which is why p can be absent.
Describe the behaviour instead.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 1afa607a2152..fed07ca3263c 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1686,7 +1686,7 @@ The columns are:
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
 |                    | * N = it is an nbcon console                          |
-|                    | * p = it is used for printk buffer                    |
+|                    | * p = it replays printk backlog on registration       |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
 +--------------------+-------------------------------------------------------+
-- 
2.56.1

