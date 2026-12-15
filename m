Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362126;
	b=Wwdj43aQ3WEvM6+3BdTeR7doFnbIkRMeMMycaNstez6je0skqNN3roZet5S7fY5wmW/3
	 HmLXUFCL41Wb90Ned2mDC79h+mvHzbOipbs2FykD3XG/Yxr2q6Mfl6Kgu7mLGcBUj9vuA
	 rLZ71j9efYfTcMVbQDuS0RGUYZCeSXeCrhao3xysVstI5JarYBbDI2I/+6QFx9PAaEXOt
	 FB6sDd3kig7rHMvjtlg0H1VPVQCfnwFCuMiQtPuUF8cBmWkJMn7dSkF2Uaa5Wmi1bXcO7
	 4DhRpjh+XFEpmoVuSc1HwT2Lomn3pH50M0wX7sposd1SuLcihTA+EvExwbf4/6KKlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
	b=GyW20UATC5o9y7A6fIumDWHBJXoKYYWCt7ixuPPkIs+ZkKKeStWIg50iQCX0GT4eCkDm
	 wBDdbFwoCtYfO/n5MCuJq0AK5kiXNSuVmX07dEOB5Q3AjGHOnAcSO6WBNYeDqG7YJn4kE
	 p/LoIqJbGIQJprySf+3/QsSquxhUo8Ns4oOQ8kYPT51yHg6UvgRvu697U7lMCCj2yANyq
	 WIJUpaIEfWu17hrS3PcfCKPa3crqi6cD3De+kqQpMuRmWNQ7pqt8RA62p3a3ZBDBmNBtT
	 /YviTYwYw68wkx1Vk+0vv7Jd6EGvGHscR12F+i7KKJEtk8LQZ80vyFvfmMWFk25J/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBP7DZAG;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76345606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 19:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76345606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBP7DZAG
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91c1f548f87so12611166d6.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362125; x=1797966925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=sBP7DZAGx6jZFcaxdNKRYdjvZu0D0hfq3qVO/0FjPRw2yQTU2fZVCHzCmTT6jMkA9m
         kceTNRT/+u4ovm/liRDvYll37JIgcaPmGRBRYzuBE/lWRfsMWFa/5ZwLIY49j0rtoYcs
         dFhkXubDb3Ga7yaw9H2LnvCpayRPEKTLao4lrv4db/YYPI8AxIJQQVhIn0/ehN6CXX0Y
         ZmmALx9GaEAdh7dT5nDDKwWdTwZOk03DZIgXHnMRNydcK/L5FahvQISOCmZSeiAH9S+d
         qsWhlK2liLHvcemI9ytUoNNkGpC8NM+5jNpNb3lXZ+j837V8pUNk4lsD8fPjWwhzYiaw
         IPyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362125; x=1797966925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=rNLtaI7rVMqQNWM3uXE96lO2DUPtoCCKo8uiccjHfhWj3FN2SVEHKvqVhLtzsXrrGX
         ZPvKVTzrc01Ah0hrvMzMZFkuLbMqIS78xVhAa8+l9vT0J4Qa64fcDihoxRXGwnF+0V94
         HHod/yJhHAxdGEg0RfXmcQheP7Qqn4M10tn+suYJ0y94pNbsZGspFccsbxsACZi96sld
         6z2Q0WIkQufn0WnWqC3rxkicTZKNpRxbmZM2xVhoAxlV5zsUxs8Pg9cZhxV/DPKP1XW/
         OsfdlvcoNWI2h0680Yx4ZWhp+rcqBlLWuvOgxdacepXPnD/ffinBhW6V9yzLI39xtvPN
         4PsA==
X-Forwarded-Encrypted: i=1; AL+hErGAlFon+Ge5JHW2yobdC/nktmgnA0mfR+k12593xbgXG8vBK3+yxwW68ljYdX7jn1vwvyzrM1opKysmWHSM@vger.kernel.org
X-Gm-Message-State: AB4q+uHP9xVJhbsWdWQb0leCDIGDHNXXc8ASLWsGycuVo7kBqLBWGTio
	RFUcV1yy4oiodo9WyPWJGgHUklKeuzqnmKpS0h1ZPgk5QZTE4gZ0kRu3
X-Gm-Gg: AZFdTZczwQ6174lYUg3xsoAErEHxL16VzoAmalSYlQqW7i+vqi2rfL6vgFvU+ivC2NE
	ayjS2GlGYoqGfvRdEEUlujdpwqwp2BxbseQ+QzrOYwRqUBoYaop1kAIKnOs9A+Iu+cWo33ryD/u
	YsgBGQE/nmRMdvPfCTgZ0mFS26pYD3+AqLxGqf/5bnlJgcKewOa2P29W5M6CAWbGe2C7bqZGM5X
	gMtfvfJFt8moZaXXf7P7hT5hBzn0Mm6y4v4EXVf0TUNq+0/SN57fj9ccbh4vuztic41x3MO7Nom
	liGscd9qrdYmj29QAVUohclzHC5//C2U308gLfVpOR5ccwMmDkAAlN8XNcr0cxNKnHPHcVNuvrT
	jrrQiO286gRhJnzJkE8ZH5iHsaa6zfiRJSUbOiuVK2taxS28B/FSYhLIHFSMGIXsePPYlW0RuN8
	ZLOp0n8lOcu7yRx8wxiR5UQyl/LbGx0Y/EVvbHy0r6NtDnys3Ybdt9TlE6xfQIVruEyHgOuMgoK
	rgNn00gqK4GolqH77LrHoS4I4ZivVTNr8kmVFXTAVNmDc16svQXTMMuW8FvnU9idZiezKHur8oW
	eUvKjWeNdJioCCkznC8JxSwPdu1m8rzjIqQEUXEzShCj9vZwNFHmtBYb+G62MF9c9QH+VHi7iyu
	TtPJrzzy60myGvO95B6eS2XyNQkZD+KJhaDI7wg==
X-Received: by 2002:a05:6214:4303:b0:921:d3ac:379e with SMTP id 6a1803df08f44-9243590f5c6mr3416496d6.58.1797362125173;
        Tue, 15 Dec 2026 11:15:25 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm1658486d6.2.2026.12.15.11.15.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 11:15:24 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: CharSyam <charsyam@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
Date: Tue, 15 Dec 2026 11:15:19 -0800
Message-Id: <20261215191519.97545-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
References: <20261214223409.44282-1-evanfengff@gmail.com> <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Daemyung,

On Tue, 15 Dec 2026 10:25:49 +0900, CharSyam wrote:
> I created a context with fspick(), remounted with uid=1000, then set
> gid=1001 in the saved context and applied it with fsconfig().
[...]
>     BUG: uid=1000 lost after stale context applied

Thanks for testing this. You are right: the context takes the options
of the volume when fspick() creates it, and ntfs_reconfigure() installs
the whole set, so a remount that is done in between is undone.

> Could the patch reject a context whose option snapshot has become
> stale?

I would rather not make a remount fail for that. I will send a v2 that
records which options the remount names and applies only those, as
ext4 does. A context then changes only what it names, and the uid=1000
of your example stays. Options that mount(8) read earlier and passes
again are still applied as given, as you say.

Thanks,
Yifan
