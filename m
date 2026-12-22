Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953769;
	b=DWlNA5SsfYaX9Ibyqo4TAjoPbYtKTfr9NZ3PI9dQWTjEA09sIEsANONCJetCc3BK/Y3u
	 T5qrjFqW0UyXZXbz9QKWDiAP0yDtG8Cq0X7jG0hzZ4pIxBqOnEUyMdn3P4bwoQi0RETmV
	 zrV8GRbuiLHmgnxV5ytj0QH/83+uomwJ6X9iPZQ27f9RY6Ia6osiX+njrdvPOpN3kfV9/
	 FePP0FmhGQuwt56rqyWLMlVNX3YWxDBXctOD10x5ycc8mDfFRdVjaFxU0tqVicZCpokk6
	 akwLUdx+pcWi1ngPPK/20CatWR+69nvb11GYgVyCHdms6uKO/rwf8ZtuDK3Dhs3pnXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
	b=1lgwAIHy8jPBlh0j8ZA4cKsljl826Gti8eNIPQ+gQzlcXbjr9c4bIblz6InaSc4Bznw2
	 HVSIEL7D6/fcC/vWur/8nvj/Gjf73U1KEG9eAdpd7pdxvVTqO+Lfkos8pgfLzU+lq02OV
	 GwQPzU+sA/AZBdQ7Uv4apj0uuSWVrBgMXLOUdsID1eft+/4TSo8/fCKx/5L1/hzMSKCz5
	 aEfrS3x5n41phNkW7dbhMyhCLImI+xG7YFuppntUYp8KhWjVmcKgmZBvAsn4THh29E8u5
	 uynSavLwkJAm5gHk5PENtOy9B+Pf9xrFZaUkX+CC3UOo9/swoDAsIIz/08p91nnwOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="VLHD4Fy/";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607B6606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=VLHD4Fy/
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0803169eso77192985a.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 07:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797953768; x=1798558568; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=VLHD4Fy/20tU4ZagWzUYbR197cCzLRwhWns2hcQ6GJgZsHgD3MVxEm7d/6VhcNYwTk
         gvApURaJeqRAuWoH32qG32wit8bzqpT/Rk12MdeK3xsWi+SFuwAAJAvrn2O4RfCI0+ib
         nP6XO7YM8m0FEAglw41/yAfjs17Fz6bf7HFkcTN3NbjasMtf5gb4IEOxNXWy/HqhnPmp
         6wNYW0cBg5hk0CHHPotf9bGaCJ8Fhme9sdDZpc6BEIQA2n77CAfRQZo75RsSTiN5qTJ7
         H1323ydafoEPLdjNYxAEaYT+X2Ij6SAzfhPShHwGZuUM2m+UkhV0ua8oo2wLLMU799/F
         l28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953768; x=1798558568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=0xvUsEPfd4QLbXDiGUP7WiKdAd107nLhmAfR2AAyxLTMvO9O0O86iUXGJSFWPwxaxm
         Yy5vvHq7rrI6Gz31+//AN9g2mwaHVyfhdv6s2O8v2EkDTrntvntQeLuLBIyNWCFczizG
         Zr8t4Ibzmkz4H95VowlkGzW6Dv4HRk3+b88tUMjc4TWt9QkCkNmE899+5nEhhix76ff7
         FgYXp8II6uUPLLSdhrH+0BMYRY+WwvNkWRaN8kQxBwGbcQLRBftWamwYEu97im2jx69G
         UoQ7mLvM+D3ImgQ37Q6E0fz0IqG+EQbkdfPDDr23rQgV4jJX7YBnfOeMi4er6f3l6Z+n
         SY8g==
X-Forwarded-Encrypted: i=1; AL+hErHq3dxbG3c2Tflb3Yjh8DIyoMN2pQfog18GpERSh7szF1Fuw19FxOIg3I6FyNBB891+xmqDAYc0rq20/DKa@vger.kernel.org
X-Gm-Message-State: AB4q+uFSC4YXPqRCGtUNEvmLZcxOj2TaFUa5OctYp6FlCEARrj4fLG8u
	EZ09ZlwipPcAHM0eULBKZPnhCuf8/OYKAUgXCn5iKyFR/RLFtf0ts2kCue+BNvTikA==
X-Gm-Gg: AZFdTZeAQloRRUIc9dpLb/Ecrc2p0eRQ2MWczC5Hyi3pA30PCeM0nieJgg8J6Myrnv0
	5R4ikW6FXGKPk1k7JtDlZYbkBu4bpI+yUeBb0mBLIa1ryH1KdWouE5LxjDTSafDc/Kt/wzIucxn
	LCVRoMiFAGlfKRW/YVPT5Xh1ojm/oCBXn9sRfcVkNRg+V0FmyvBbgLvvue9jUM6gavXs+gXeWzP
	J/TWwEKmONRnlu514ZQ4Qw4VagbdCNAekYsWejNUFx4Jyx93FwlQXCwcjkyk/dSo/zE9Lr9LlXC
	y5ZbaPQSU3xtbpyOO+vozeDRCkstIW0nxb4Th1Hrq+7utIrBSpALsSuXKOuk7qd3uX6YzfAyKeP
	ndUuaKwyBfww7jMlmyf2dYN12GvZqpNQPhRkbKzys70V3b3poo41/Q9WYIg7wiYj6Etj/CQd/SI
	hYO4VbQ2weYDPfoU9Kbch2Lm5bkU0ZhzzpTY/EyOLhT1vA2rxJUww9JFGbZ+MH8xZr3kwgfdnwG
	Ov6cn2DaN35Qh3elzWy5yHExbx0qdyjG7UoTyx4e8np7gEAUyQsHOi47FS8cwQmtoiR/rbBtR8s
	XsWBCyNwPvSK4shZb+CBHwl0U0g0o3/jsdaNXXkA+c1XVFFdlEQ=
X-Received: by 2002:a05:620a:410c:b0:947:9410:f076 with SMTP id af79cd13be357-9562be1223cmr436522885a.55.1797953768270;
        Tue, 22 Dec 2026 07:36:08 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm732919885a.33.2026.12.22.07.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:36:07 -0800 (PST)
Date: Tue, 22 Dec 2026 10:36:05 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
 <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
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
In-Reply-To: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>

On Tue, Dec 22, 2026 at 01:47:07PM +0100, Krystian Kaniewski wrote:
> On 12/21/26 17:26, Alan Stern wrote:
> > Why doesn't the new code also require the sb_writers lock, given that 
> > it's doing basically the same thing as the old code?
> The extra sb_writers lock comes from looking up the last component of
> the path, not from opening the file itself. When filp_open() opens a
> file with O_RDWR and the last component is not cached, the slow lookup
> calls mnt_want_write(). This is the recursive lock in the report.
> 
> kern_path() resolves the path without taking that write lock. Then
> file_open_root(&path, "", ...) opens the path returned by kern_path().
> The empty name means there is no last component to look up, so the
> mnt_want_write() call is skipped.

I have to wonder why the lookups in filp_open() and kern_path() behave 
so differently, even though they do pretty much the same thing.  This 
seems like something that should be fixed in the VFS subsystem (although 
I don't know anything about how it works so my feeling doesn't count for 
much).

> The same empty-name file_open_root() pattern is already used by the
> open_by_handle_at() code in fs/fhandle.c and by namespacefs in
> fs/nsfs.c.
> 
> The permission checks and the actual file open still happen. Only the
> lookup step that caused the recursive sb_writers lock is avoided.

Okay, that's fine.  Please resubmit the patch, including this 
explanation of how it works in the patch description.  Also, add a very 
brief comment in the code, explaining why the two-step lookup and open 
is needed (i.e., to avoid locking problems if the file being opened is 
in the same configfs filesystem as the parameter file).

Alan Stern
