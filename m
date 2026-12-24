Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115696;
	b=2IwwtWIN9UZUtNA0ddU2lYYSeVzaJil3X9jUPQKVoYCGb0DzXxTzmHP4SPy50MIDlD41
	 14uWutwi0VcGgI8bexSg/ldW06HMSh2LuguL5Q7xK5gOw1Rf+noawVP2CAjxBCnl/g0GZ
	 ZOKWp11eF9BjKuQNgg3hGkvdtHPK6/kwubs20+i7zX5Ti1ZCYGl+3mYNEOWLnfa+pITJx
	 kaPNK4SSxAXv4INXPVxrFk2eXtDDWPsISl0O7/P3A2KTxCTHT/OQ+VVcH7mpiOYWZlbP8
	 xG+QaPatGOSI8mmM+XM0Yh/f9OjFV/t7rIgaU6kN8eEW/YuQAtXQsxPlLTBW0tN/Q+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
	b=yIAcSh5dRG8zZR0ShSH3PMesftttD8QI52W2RZxaJJkM0OTOZy80Mn37hnLdWXoAyU06
	 r9ilGfVo0W95H+gvBuSM56V+0gdvtquFiFvgLaHygx/xoEYVnTbrPUPE+AgqdPcTIpRTK
	 B0IIIXevGoGZMa+o1tuWjd59jDmx0NL3ORAWEXCoxXTQ8304AmoHrT0IBLc0IUg3jGRIP
	 kv6LvnDYOlsFQpy2sNfn3U0pc7JytWZKmaZ0uRlr5Nh0qJDmOL86yEHQEV5B1Q3BfZOxJ
	 XGFJtWG7QdIBvrxTQQoI0Hn3B3FPy7XzB9ZKiv0iCHEROXbee/FI1C3RXWaSJ3joFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95083606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95083606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5D4WiO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4806441eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115696; x=1798720496; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=vU5D4WiOXsPO/im4in7Cbaf1Ms6gPtmCXWTTwIee0g4s4py6WCeNxKfjB2ow1PHxh6
         dzU3S9hKSwWiP1eFLlAyZNuGDjAJSchTCIumrlc32Rk0dQyYuJUSiGeEyeVWTh71mTzf
         4A+56YNMeB5+7vMWmjJXDwUVMNMzLQItX5oFV63vLeBW1DXP7QEEIL6gYzg8vQWXO9BC
         utYmUE3bnlBBAMha16z7rAerBT84LxJfZJGyhncQOLlbBMSoJqPYAuiakbdeR66tz9i0
         j4Uw+dbtkueNEU9uROT4jHipoT8pj3BQsWtlICQQ5d1+w4XbLLSfiiBDLWlWuVH8KcVo
         hZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115696; x=1798720496;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xeV7NOHRpD3cdX1kaFUbQEWiQV71a67J0u3fMcSkLMw=;
        b=1HYRDWshKJFeBqRmT/DqWYWySMDyve1jVNNg28Fp8DrA81zSEazqcqN2DD5ZCyKLT0
         h+h2oBDTwKLTM/ZM09Od+6/MSMxXX9T63zV7kARkPN10fBbinx7/SSppDffOo6JJDqN+
         oVIK6AdQWcUN+ahaMA7a6nzdyJh/r4WzQtApNX76qywreHe6S3raKP77mQcIkkxbovT0
         hgeYTsNxjMOwVpHul6+Biqdcu5tgYa9Is7VsGJ1ybEm4JzMaLids5fZs+fqPW/lN4c1S
         nyrr8n33IUUVRfJZoecLpKQlJnGl3EwzO03t1/DKiPlnT0bk55VVBaD7p6PZ6hj8tlsP
         aZww==
X-Forwarded-Encrypted: i=1; AL+hErGZdxq0/gB9OjIshw9wytkXHkzjxOHQqiVBrrgeRADjlO2HRcNBc1FaAoLnFDTQP1TZpdoyIQIrl1GEGgaT@vger.kernel.org
X-Gm-Message-State: AB4q+uHk6xBzM0xvo0NU7sMlG9eYHMfjwRTGocrvhhHwjjxfMpRmRIvC
	7jmnwvemHYGeTppgOqdPbsiZgNjTM/yqeuW9SoSpbZm7KAN88J7JfvW8
X-Gm-Gg: AZFdTZf3yepYc0LQVnwbEDuJhXF66k69nXOBAMTdO1r7ythF1lW8xeDqcWwEYI1hg6P
	fwLXwXcn12rGOt8wOqU/b2J6jx8YvDvPCi25jq06OmOLa/WFRJZBwwyH+EvmsVjbWcE8oGwoavk
	My19bz42mBAm2hQTHHVbW2DuAgjkpB3MH0j3E90yAnhJykagY41FBBWXuYGYtkEA9KppubC4TUo
	WfQBbJAuKFUuZZqfUi4FN2bJAkBznAtVNDBIYh5eVleswEl3ZJFYicim/xpYDZ73CFlcyLpvbcb
	j2KPOl/Jiov8OI32JR10kdHtX99Wm0w5AoOt2lQESrSCvk7oSwxCfh5qVqa5o0BUnMgVLNjlIQg
	bPQlnLiyFbV7T5mTSXgQNVmIv5k9cNDQB0wwXZz2UWFEQBiTM1qkOoWry0DEDgrvgELkt+mRaEr
	oJT5NedVUt/kIbFtcDJMkRSPxAcgqRZu8ARxfJDkiQOgCPvvfzboj/6tSP7b05cFpWl/8TPHUcX
	s3SkfKqQOhdfD1/M0FNbh3rN94qIvtUKLAbYBGDRc7FxXKpIUnQ65BO3YaxBALmAP2tI/bUz+GR
	gN8BbJaKGiD6UfQBXAGTspH33/AuYQUOiPh6j2XZmWgklI2rrxxttLwGL6GXx7guKRVbPqtk6se
	X2q88kw==
X-Received: by 2002:a05:7300:cd94:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38b27905a8emr12617785eec.29.1798115695596;
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm6202239eec.20.2026.12.24.04.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:34:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: yangerkun <yangerkun@huawei.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
 linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11] ext4: keep disksize grow blocked on failed zeroed EOF
 writeback
Date: Thu, 24 Dec 2026 20:34:52 +0800
Message-ID: <179811569264.3109.7791015358800507925@gmail.com>
In-Reply-To: <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
References: <20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com>
 <b8f39ca8-f700-4a4d-91ea-8a2e004b8ea9@huawei.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erkun,

You are completely right, and I sincerely apologize to you and everyone
on the mailing lists for the noise.

I was experimenting with an automated bug-finding workflow, found a few
bugs, and asked an agent to help write patches so I could report them
upstream.  I mistakenly let it keep iterating directly on the public
mailing lists based on Sashiko feedback without stepping in to review
and simplify the patches myself, which led to way too many rapid
revisions.

I have stopped all automated patch updates and submissions right away.
Going forward, I will not use the mailing lists as an iteration loop,
and I will review, understand, and verify any changes carefully myself
offline before sending anything further.

Thank you for calling this out, and sorry again for the spam.

Best regards,
Ruofan
