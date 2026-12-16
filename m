Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447947;
	b=yS8a+iObTcXbF92zEtAe8KfWC7oRFV0kXntiWh7EgICYfR8+x4lJoNnD5f5jtfvTUCrU
	 04GgITzizebmdVeALWBdfZ0V6QiiWctNQSxJ9lFcDoRMvAnsqiZNRYJ4vwXpbtQW6XHwV
	 pYPrnYjeheKEON/uPae2Cjfwizm4YxP9uz1iK5QMCeViTDT0+mgGsKEoH1jwMSSrPsIbp
	 QRkkD0GE48J+UOFMtbGEJJedCGsIFBPkzRTl4L3Fupqf+/szpS5hsgqoE7AkP/hkxz5FD
	 bDVVDZRVckAyYcNWpTINzK3bqY0C9wSMxddo1/B5CAmjldAdHSZYCZPTZ5EMYmOCsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
	b=k64nzKvN0ZvcgwpubM6G/ZIYq/X09s3NAn/NkggpwRcHyjYqRBSy6BXRTiFK6LTzkjYZ
	 +ebSIBK+DIbD4zIyQ7Lyiw+O3jirpL5w2nnrc71UuhkBzRgrLQghBmCXYTkbMaoFvpYCK
	 j4tgC8njgIXgukw90STBgJl9IH0W5iN4iVBd8tRFA/TLcLRbwQDjUmm9mFNWvUB4No8ih
	 3YdTrylowA9ghUp25k3bEEqOPpfS8JfUFqIue3MM6QnMF3nKfXnNUrw4sLPpJgB9F29Ap
	 GDqgooHlmwrxAJwc0PJorbeXEtQKDmbGsIQ2fOtmaoyqWb9M4wI5Jy3HxwGlSsjWteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vGz8hYtC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BBA606A321
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BBA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vGz8hYtC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so659575f8f.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 11:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447945; x=1798052745; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=vGz8hYtCL2/nxSXXFB0qKdvV1YjjNDYewK0pKuzNqr/QXPdQ2FDwxCl3eyz8eqT9Xa
         Eb0SC+FJC0PTBI09Z/wfvA7OZUJ3PYUZ6M+dKG5P1+5svlljrItIwMT9UJre5zUnk7iP
         IvBLnZFI8H1pilCRC+d+sZckusoR+x0TYwaoc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447945; x=1798052745;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=QjiaYJtD0lDyIqHXDqTI9WSee/LSEBj72PK19v1CA+ZebFOi5muMe0Rl0nbumL40wT
         reJIMGivckduIDT45yM4ukzNpFFLlWHBzcOMowdISHR/D+lpZ9EsueiIxti+tCcT/cXV
         RbHxhOBmWEvRUtb8Joo7c72/Yk2a0uBHs2kJX2UcF8ErDP0+bi2URkNOqe5JkKzjWeCh
         WKs49XMH76S0emctT6/hhCFvmNxSxtEQdiQTjQnVWVnNMOJgoNFFg7FMzeVDfCUucMA8
         p/0YmvAlxD+sy04nIINmOxZ91EtP1S/JV6qzGMLA+kqyCDtYwsi5D2bOZFLAkMR5gMmW
         5Zuw==
X-Forwarded-Encrypted: i=1; AL+hErH19i/gjfNNIMv4PN9QoGDSUDpies6LXw8jQCOsNG/UsxxF8b19KHByZ0j29tA5Zw9Qk95NSBeUc8h1Y6hI@vger.kernel.org
X-Gm-Message-State: AB4q+uGKH28khf3AwonRKI3RhhR+pamOm+Od1dCF4+zmQqZua4yjsV4y
	wGVXTHN2AONWfYMaTR5UdKY0Ugf4BK3YarWBvEAhicqPVmu7hwIKa2ZXoV3zrR/hhxk=
X-Gm-Gg: AZFdTZeC7CFPd6Bi7BP3B85byBi6K5dkHxROQjlAH/DwZljTWeZofTe4D250qzAXW6W
	QsK/gegZGtmvZYf6tzPTqMg4rHExe17RS0MY14z+5IPcciCEPCsKVgFPbEtB5ZLPIkDtUgNwSto
	r3uCMjnf3kKAIHaoGi4pcLq6jXLZ20roYtcunSnKT28BBIpbtKmdhQIMVrAHZSCYwvErWAJK5SM
	RkLLSTmx+zAFKE88y8yhOVC6MxVlKMOHKGypNf7aE7xbVohvAnaJfXavLSbgu9Fw00tSbltUaR0
	P+O7cCid6AV02twNsMwi0B2d1M1nUu0yBE/M2movzb1WKJUo7HfAoFn90XIp7HqZJruWQa3Wi99
	Af4+oroyPlow66MdYwudcpsUlsynFwAInKb/jx8KK0FuMV0AtD4VtyFCjYM5fcr/ECkev9cmgTY
	QQA5qno+K5fmkBILXFkq/Jdv3pnDS7dPjYfnHjo8sJXQ6muQ3RviwN3N2dZSKPlJCwwIakysxqD
	DSY5YtqBIwzZro2Mwrh6a+jNZZcS0UdrVf4Im/QpccNfM+OI16IIYNt2lZQe0MT0iYgEF2DkWV2
	PDOPtRGca9FypjyHtjFwhpP5rk+oFvSGcWWMjtU96ClUXcYieQcZGfUTLBqemLwrbecgqCx9MWg
	+s+joqmQIU5lo1d0CCG9UZChCMTP+U4DH2wp6do9338WlCJWQGILzXBeB5hknxcMxmPTQ4iXuAC
	jxE6lZIg1KMIhYKLZl/JQQAafvNZ6ogKd4a6YnS3CuUUb//ZkJOHrA/1tJkFSY96p7KDjzntqt7
	ll1eQkHPZzelWYLXC8D04rmWxy8YEG8jppBOZhdY2O3DWWW
X-Received: by 2002:a05:6000:2289:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4ea807b34a5mr7031979f8f.53.1797447945379;
        Wed, 16 Dec 2026 11:05:45 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm8612604f8f.19.2026.12.16.11.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:05:44 -0800 (PST)
Date: Wed, 16 Dec 2026 19:05:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
 stefanha@redhat.com, eperezma@redhat.com, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
In-Reply-To: <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Message-ID: <ayLhBzc-b5uZvNlj@chrisdown.name>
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

Hi Jiaming,

Thanks for the review!

Jiaming Fan writes:
>> Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
>> the link to the hiprio dispatch worker.
>So if there is a worker, why not defer all FORGET requests to the worker instead of maintaining two paths?

Fair enough, I did this in this patch to make it easier for stable. I also
wanted it to leave the case that works today alone rather than poking the
bear, but yes, that may be reasonable :-)

The allocation only fails once memory has really run out, so in practice
FORGETs still go out straight from the caller as they do now. The worker
only sees the ones where the old code would have looped in the allocator.

This also is what virtio_fs_send_req() has done on -ENOMEM since
bf1dd4fbe5b9 ("virtiofs: retry request submission from the worker on
-ENOMEM").

That said, sending every FORGET from the worker would keep the allocation
out of eviction altogether, and there would be no fallback that only runs
once memory is gone (which is hard to test). So if you'd still prefer that,
I'll switch to it for v2, just let me know.

Thanks!

Chris
