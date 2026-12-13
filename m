Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=GIqPtsCZ1eP9OlceyIMnYQEfqN+YBf9asp8PQ9mXVrJxccXUsahXWpsdn/M3K8zH1JbJ
	 dHCKz95DMkK4EJ+D6Z8Nn5SEqBf02r/ApfJSvZcFQNBXNE7MkJ+kZJ256hNw/HQ06lA6O
	 Bw/MGVhnAxsnktnkuasMvnEcXGBieQ3CdM8hszQoHksiYNPMGGPAz9FwuSoFPe2ptL7RU
	 Ta74ydU01PAV0L0xdBfl7jPWQ+dL6BUEP4aXq+KzeXLQuirb1hv8Z+d/Zeeywe1CT0GgE
	 h3Z4mq8bUrrXdwnZqSXFJq83IMZIP/3swhwrAmxEYEjxn9i4olF+auElKI/uHpFOG5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=gLa2wVdu0YLCqUYLcMB24sEwcRvnFdiw6s0bPl942fa71emVX8EDDOL18JOeVK8TWzLX
	 VteLaBOiWzdhbajPbiJicV1iDes4z7oUdbkIN55/balG2EXO+uNX9wIYKdeavaRCV9iaV
	 9/kJVrs8zHHw8e5VX4rUTBu7S3NNv1NqgsUxamXjTkzxVF3rRyuqe56kNZR586ZmJ1hp+
	 27MaM6G5uTjq3aZRkq8G+zD8pqjOfwejmlUUFN07VacVKOHYOs4Pk4ehDoQwKWItTZAmc
	 z7Ib7v7KtoPXdgpU8OEbcI9DiO+Ubh+krDamNeY0UYSlFAXNr8EMCxmj2zahBpt2bCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9F3606A32F
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57f7c499fd7so230859b6e.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=TOFtf5tT4dPsCLelaGPoL/givweQFZHw3Hv2cGKeaTRxqRq5/bDGe4qY3mzt3svTA1
         pB5E9ug+O+mJgvSNhyMiRsK/xH8+t/PuZFwwtLnFbtTrBLdx/YIPIfplgeNyKuG/dPnm
         RVmRN5TV7H/wH74feHw87XvTXM5udgtwH5e9QVeoGcMt8fhsbaiVcUef5/5FAAIHe3L/
         wZsWjjS+Pfp26kF/iZCOYmPhk1WxPuVQThjqys5kSO4c8juBcQdpCPXLqYmF7EcOJoWY
         pr7lQduOzwwu6A2AUzJGDsqdwh3+yic0Egy9E/ADJSJeG4uGPCXP5XtGj39FVLsOHaVj
         EFaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=2lneYfekACU1KAwlO/tfkou26fdpd/T+ITctiZyJDok=;
        b=di7uIIR4nZDUPlvPcqnORGYbnuEOYSEkCDiOiHURHijPb7JKKPg8Ikm50Xbap2/q4g
         KSbGhwRk67ecq+cJqYWoa9Ic88UzAQjxXmKFVpjQAI6mCj0KrxsyMQyiAYbbiNPyW12K
         sfp3c53DiKPOO+Mfq0tL6J+CGzsYQi+br3JEMmtEkzMI/Fl8vWceBcS4noBfNu1ss4jt
         MxfQ2853+wmnUPNHV/jgsE9/VSB2YVBqF00kq9GlZw1+pXmSruVbVFoC7gnmi8cHr2na
         s96mTCwALmmse7uiRGe0MktIFRaU4qjuMExE+svwQMzEKQSUTmfuDI6sQ0RHD/WmQwsE
         4/yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=oXiJybqn/eZ7DynEzuUDVobdQpXEI5/RjxyRdvw5VnBStOIpmBFs24kYF2mwUXKf52
         o8b/g0nZs9Ls9fDby8dtjfVJ0i9JtKjxFZxB+ie/U1OJ/1wlPSbh8GsowF7kcMi73Cfo
         uqzEj0JXc1xTynor9M5E/JdH0VcHCoLau8vTsWJembHM+28W+oE5gNQa34VCFn0Zkua1
         e7CLWvYDbO5t+TvPtr+VlURdMRlqp5PNhDgaf6fYMIM0IVzS3o9LeXE7xqmJzE1W97vR
         BQcqxRs2US90PnChVB9RCQk6fStQDqo4HzD/e+/7Ze0T/ESBtOxzQiXL5RWapHrv9Nd2
         8l0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=xHR1qrT4UJk5oshHS5ig0t/1eDR00iHmUQxfRF7oWGfmknH4N2shlvOy118ou6ION7
         OZr9QFlXmLNmY1Ju2rsUCox0cAFkzS26lXHHDvIMzvccQSiUEQqc46kYphmgCYX7ZxS/
         5KRj94BXxFR5Vjg3D7GCARuxe+q8Ie1bebdR5PT4DvNnJeDrs59QfOEF7g+WjqlOZlxB
         06mUfH96I4Eleppqno9QnBQCLuYfjcxaBP2mSu6bquCSmD2fMLacYPYL47O1KeqnmMtk
         GQFIIfVrIS2/NfNj11RUU7x1cmwM89U7XedzKkDjI7wfIbYfj+N8FsNrZ0IkxckXfH1E
         HNbA==
X-Forwarded-Encrypted: i=1; AL+hErFmGKkC1IrxgNAnQUg4bwsMcy6yoW6rraz0GX67FnUCGt5g96q0Ds+2c3Wnbzqcc1kE+9zULmx/agklqFbB@vger.kernel.org
X-Gm-Message-State: APuU4Z9uXRICG0Z+Q8AnvbsFffr49xHek7f0EZNEbNQDtGwbiRgi+0UA
	6JsOs2uLahLszxriGAlhJTemJEQ8mLvp8Wynaw/q10geC+mBBbwjYOcSoX2F0zJeThqZ0CKsKeW
	QOYm4SFTtkxk+3vvhdQ9q7Kia3GM2oTroL6Th3ajdwe4=
X-Gm-Gg: AZFdTZdRZO1Fh495zVsT+/ByYLNmNciH0Zg2ES86ocuNIAkQYeoVG0gMIhVRhqJRUa5
	5ZP+nQhkitEoGfK4Qx05Fv2xmInas6a82C+ut8XzRRuYx484psuPrYua/rW4RrOW5skyAouj/EH
	MhsRJs1GR12QlU6aC6+5WBRcREtfLCFy/5FuqXnLQRVScV9+2cOmtPZ6UDslDGnBsUaAaxXYo1j
	ViM8ZToFtHp3RbLOHXD81r8UeGV8cR7bllobyQjDBpbRFYDoe4XLXHje5mo83230FjKW3ZrbG43
	qG9hcdzhWBTU+NdgVjLaA65XEQWsM5uj+GnuzjqMr6pttjcRHLRkCO4DcU3q+KG7kcrqIhNQdGW
	ojJa3fHw+zzuXpwsqz2na+VhPZd+3rmHWnRatDClVNJvHFmUWcDilFjte
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
