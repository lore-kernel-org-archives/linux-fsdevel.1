Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296356;
	b=5Br9NN4ubLhLEeZpy5BAJFSwEnqj9ZCtuROfiVlNAIrcyteiDYP+dVkMpTM6GetVMMas
	 3Ud48bpsHUYnN6n0P9bw5uMstJ+iwyQ742i9zlZXwRLOhTPguIpRLvtxyRHIETHtj83Xa
	 8avUam+CmWaEjhM7Gjkgc7ZU64vACM40NRUpdpYYurkY9QMlBoGSkUqSq+iDIkGZdXwrn
	 tDR31qJCpddO89VYHJmEP8iBsehxlglxOR/Nu+6xBPv4VZ8+mqvZqIcbh1hwgE9N350Xc
	 gJm5ZREa0iiMJmw209E1HsVQp6yMnygVl8bDZvdV1Rrkl5IDvEbJuwD8iKcWni9uOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
	b=kXhPlw+XGm5DzWNp8Cx12YkRUM1heoQdHnmktNJOyoQb2QbiXi3DhCppQ0eVVExXrJDS
	 Yr2yOkPKP7iIy6DhHpaOZ5zbkHdfa0mda1FmtLp88gBpjv5+ARDAv5XfH3nBC+eeuZHgU
	 33/y2wJQSLt7zhATLDErFH4eXwgqFdRPJab9Xel22XVdyrJUdwUPwXHZlmT9/n1VSHyGr
	 wUQrE4BKLNu6+DUyd5TOdIPDv4QKr+S0HWDtbaPTvR6NYDsP+QqGZ3hLeSHaJ9hSWqsQa
	 mE/8DX7c0QjLJfQxdirOG6Zgi3v23ovh1KlGAODxqg7QFl/FwvsyGwme+7s3FcczPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpEhZ+0E;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F6A606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 14:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpEhZ+0E
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2106631b3a.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 06:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296355; x=1798901155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
        b=lpEhZ+0EuReV+Hb8A7ksIZPaC1+HBCw90tiT/d/ESXxcBzeT19/rSaLaweyM1c/1UK
         4cNWd3xbdld5oiYxg9BYNmEZ0zE1OZOxavQoXT2jpF43DLJPCBJhlggZiDc3m83AvI8d
         i+wn8fhxlajsdZVqmJXDpJlQujhoP5cEdJ4L8as+dirPhOtT66KPX567yBZ4ilgNys32
         J6eu+3AYjRasNnQiphVZq4PihwaNcsz0zp+26XcFAIxoy38BoVF9k87g3XKn/LuHk7Mv
         wxdIz0ogSZeuW0L1FtEisG/Le0OTZXNSMHGaEnLjbNmlAohOMp9gXnBYHJ0pA5RWUpCi
         9Hqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296355; x=1798901155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
        b=IXg8Wb9PW3orApu0hXqMb5RFydblOH/ROpjXbxuEd5Yoaz9lBhh56N0X+F7FU9ALmp
         E/swrEvWxbMfC6QtRLxyITDm7CVoRQCJ/F0uWYPk8eDR+aes7z7DmTJ0GOh8WPyDyVfy
         fxEK0ua8CmBMOmJ+cI+Xm9oYTjWvrstXxO9AAlGUZhqu5F+VjpGJ92TVPRJzhXrq5pvP
         95Y7FxWkOi0It9bE35kqzp6RQmUj49mIQhgHDr1QNQb+mGagTL/fMJ0GzJnEjCNieBdo
         vgtVltcPf0C6TZ90r+wGF//u6wkATq5imoT26/rO5WAjKC9E9h7YB4dQnfC088b/Cyuf
         HJaw==
X-Forwarded-Encrypted: i=1; AL+hErGj7e4IS/CmiloxbtD78IVlyvY79EUwDvzUnVk6q6Y7aBTA4140c3BKZ6P0o/wpIx3F519A8zNqOiMf14K2@vger.kernel.org
X-Gm-Message-State: AB4q+uFaOEA1aIAzpoj76hHEYBtc0Okt3nfvyRJr1swOB/z4yEeBXtvX
	gHUIt5f7IpDq/blYhq6iAxNg5hMdT6bUitJvyBZ5aKoEo3kzpjeojQYb
X-Gm-Gg: AZFdTZcW65ihEhWVYWYOffJjqiR/6mXzgLkrdx3+xTrR/KezwnVlcnnsVdefW+qflRy
	XybgflNVtqFJJ+y7jr5RTxSOvzMxCxwmyYh9U11t9HHaWaR4KySYZDpoj4XkkQCsd7VM6rrHnTt
	oQLsJfzWfMkLzvpHzItiJfOqxfsYqK764as2wVc/cWXm5v7krjEghtLuYlP+Bobu0B8WwCOhmWK
	DJN6HaNAas2KKOKgrZtaTtSSGKJ2owThBbPXukK3TYRF3hKsNRGiLoAQMlIBAlf7G0YSv5MxPbB
	ZQmtAYJoBSbzmCxKEJQIkgoGOLw+RvBvK7rUBT/k9NgPp39MsYFfW/PLN8RZX7p9qvZ4FOlnBM8
	5yqnQq7FMZIILcjSZJGWxZazSXwvZc/dOCXE4k8akHNrR2EnVS1ID/xh+wbjp4P5SgqtN4i+zjc
	/TdOF0DKxYNJWaxPHaPzgufvPhTcEN//80+Ate+BriqpvWrEf2/wpPYwgok+HZc1A28CQlxasyT
	uX3Vwqa2ToHzJQwlEulwTf8ImoEUXhB2+Ea08+H+ZLPlhYTSpoTMezn36UkMYpt5bJV325Slo/r
	ZSZ4Mrf5FtmtkCOeV2UbPTSPeS257wJ3rvumhuE8OI5Gia++J5V03EGYCo0fdHV/2SsOww/pT2M
	xkjFsIsqjEzUjv85OR5k8eypT9kPE8wQx+a4/FTLgqFhwotaBXSIEiQu0J2keFCj5Xg==
X-Received: by 2002:a05:6a00:a903:b0:8e0:d480:80a with SMTP id d2e1a72fcca58-8f274e33cdfmr8483511b3a.28.1798296355364;
        Sat, 26 Dec 2026 06:45:55 -0800 (PST)
Received: from gmail.com ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm16624765b3a.16.2026.12.26.06.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:45:55 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
Date: Sat, 26 Dec 2026 22:45:42 +0800
Message-ID: <20261226144544.1453999-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
References: 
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

On Mon, 14 Dec 2026 07:40:43 -0500 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> rcu_sync_enter() forces readers onto their slow path and waits for a
> grace period with synchronize_rcu(), so that every reader has observed
> the change by the time it returns. freeze_super() enters the rcu_sync of
> each of the three sb_writers levels this way, one after another.
> 
> These grace periods are independent, but there is no way to start one
> without waiting for it, so a caller that needs several rcu_sync
> structures entered waits for their grace periods back to back.
> 
> Add rcu_sync_enter_nowait(), which makes the same state transition as
> rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
> returns. A later rcu_sync_enter() on the same structure waits for that
> grace period, or returns at once if it has already elapsed. The caller
> drops the extra reference with rcu_sync_exit().
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  include/linux/rcu_sync.h |  1 +
>  kernel/rcu/sync.c        | 20 ++++++++++++++++++++
>  2 files changed, 21 insertions(+)
> 
> diff --git a/include/linux/rcu_sync.h b/include/linux/rcu_sync.h
> index 3860dbb9107a2..110442a03b561 100644
> --- a/include/linux/rcu_sync.h
> +++ b/include/linux/rcu_sync.h
> @@ -38,6 +38,7 @@ static inline bool rcu_sync_is_idle(struct rcu_sync *rsp)
>  
>  extern void rcu_sync_init(struct rcu_sync *);
>  extern void rcu_sync_enter(struct rcu_sync *);
> +void rcu_sync_enter_nowait(struct rcu_sync *rsp);
>  extern void rcu_sync_exit(struct rcu_sync *);
>  extern void rcu_sync_dtor(struct rcu_sync *);
>  
> diff --git a/kernel/rcu/sync.c b/kernel/rcu/sync.c
> index da60a9947c005..7bae8e40af3cf 100644
> --- a/kernel/rcu/sync.c
> +++ b/kernel/rcu/sync.c
> @@ -87,6 +87,26 @@ static void rcu_sync_func(struct rcu_head *rhp)
>  	spin_unlock_irqrestore(&rsp->rss_lock, flags);
>  }
>  
> +/**
> + * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
> + * @rsp: Pointer to rcu_sync structure to use for synchronization
> + *
> + * Like rcu_sync_enter(), but start the grace period in the background
> + * instead of waiting for it, so that a later rcu_sync_enter() finds it
> + * already elapsed or in flight. Pair with rcu_sync_exit().

So this is where state J in Paul's table [1] comes in.  ;-)

If sync_filesystem() fails in 2/2, we can drop the last reference
for SB_FREEZE_FS while still in GP_ENTER.

Going straight back to GP_IDLE is fine since we never called
percpu_down_write() for that level. But the callback was queued
on entry, so its GP might already be over by the time we call
rcu_sync_exit().

Maybe worth updating the "at least a GP after the last
rcu_sync_exit()" comment in rcu_sync_func() to cover this case?

[1] https://lore.kernel.org/lkml/20160720213144.GM7094@linux.vnet.ibm.com/

Either way,

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>


> + */
> +void rcu_sync_enter_nowait(struct rcu_sync *rsp)
> +{
> +	spin_lock_irq(&rsp->rss_lock);
> +	if (rsp->gp_state == GP_IDLE) {
> +		WRITE_ONCE(rsp->gp_state, GP_ENTER);
> +		WARN_ON_ONCE(rsp->gp_count);
> +		rcu_sync_call(rsp);
> +	}
> +	rsp->gp_count++;
> +	spin_unlock_irq(&rsp->rss_lock);
> +}
> +
>  /**
>   * rcu_sync_enter() - Force readers onto slowpath
>   * @rsp: Pointer to rcu_sync structure to use for synchronization
> 
> -- 
> 2.43.0
> 
> 

